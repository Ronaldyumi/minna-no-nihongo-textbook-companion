from pathlib import Path
import hashlib, json, os, re, shutil, subprocess, sys, tempfile, wave, zipfile
import numpy as np

app=Path(__file__).resolve().parents[1]
out=app/'web/mnn_audio'
base=Path(r'D:\projects')
wheel=next((base/'minna-no-nihongo-learning-app-offline-audio/.render').glob('pyopenjtalk_plus-*.whl'))
nitech=base/'minna-no-nihongo-learning-app-voice-choice/.render/nitech_jp_atr503_m001.htsvoice'
assert hashlib.sha256(wheel.read_bytes()).hexdigest()=='f824404c6bf8cf703265b9f57ba9cf1b37ffa0260bfc430842fbbe6a738d00f7'
assert hashlib.sha256(nitech.read_bytes()).hexdigest()=='1329c5e4c0176dc037eef50a73712c60bede2b26ff4a1cba5008223608ca942f'
target_file=sys.argv[1] if len(sys.argv)>1 else 'companion_lesson_one_audio.json'
assert target_file in ('companion_lesson_one_audio.json','companion_pdf_lesson_one_audio.json','companion_pdf_lesson_one_vocab_audio.json')
targets=json.loads(Path(__file__).with_name(target_file).read_text(encoding='utf-8'))
index=app/'web/mnn_audio_index.js'
src=index.read_text(encoding='utf-8')
prefix='globalThis.mnnAudioIndex = Object.freeze('
mapping=json.JSONDecoder().raw_decode(src.split(prefix,1)[1])[0]
new={}
evidence=[]
probe=Path(r'C:\ffmpeg\bin\ffprobe.exe')
with tempfile.TemporaryDirectory(prefix='companion-l1-',ignore_cleanup_errors=True) as tmp:
    scratch=Path(tmp)
    with zipfile.ZipFile(wheel) as z:
        for n in z.namelist():
            if n.startswith('pyopenjtalk_plus.libs/') or (n.startswith('pyopenjtalk/') and n!='pyopenjtalk/__init__.py'):
                z.extract(n,scratch)
    pkg=scratch/'pyopenjtalk'
    (pkg/'__init__.py').write_text('',encoding='utf-8')
    sys.path.insert(0,tmp)
    dll=os.add_dll_directory(str(scratch/'pyopenjtalk_plus.libs'))
    from pyopenjtalk.openjtalk import OpenJTalk
    from pyopenjtalk.htsengine import HTSEngine
    jtalk=OpenJTalk(dn_mecab=os.fsencode(pkg/'dictionary'))
    engines={p:HTSEngine(os.fsencode(m)) for p,m in [('',pkg/'htsvoice/mei_normal.htsvoice'),('v2-',nitech)]}
    for text,surface in targets.items():
        name=mapping.get(text,'study-'+hashlib.sha256(text.encode()).hexdigest()[:16]+'.mp3')
        if text not in mapping:
            new[text]=name
            feat=jtalk.run_frontend(surface)
            labels=jtalk.make_label(feat)
            if 'は' in surface and any(x['string']=='は' and x['pos']=='助詞' for x in feat):
                assert all(x['pron']=='ワ' for x in feat if x['string']=='は' and x['pos']=='助詞'), (text,feat)
            for p,engine in engines.items():
                samples=np.asarray(engine.synthesize(labels))
                hz=engine.get_sampling_frequency()
                assert samples.ndim==1 and hz*.3<=len(samples)<hz*12 and np.isfinite(samples).all() and np.max(np.abs(samples))>800,text
                wav=scratch/'line.wav'
                with wave.open(str(wav),'wb') as f:
                    f.setparams((1,2,hz,0,'NONE','not compressed'))
                    f.writeframes(np.clip(samples,-32768,32767).astype('<i2').tobytes())
                subprocess.run([r'C:\ffmpeg\bin\ffmpeg.exe','-loglevel','error','-y','-i',str(wav),'-map_metadata','-1','-ar','24000','-c:a','libmp3lame','-b:a','48k',str(scratch/(p+name))],check=True)
        checks=[]
        for p in engines:
            path=(scratch if text in new else out)/(p+name)
            bit=path.read_bytes()
            duration=float(subprocess.check_output([str(probe),'-v','error','-show_entries','format=duration','-of','csv=p=0',str(path)]))
            assert len(bit)>1500 and .3<=duration<12,(text,duration)
            checks.append({'name':p+name,'sha256':hashlib.sha256(bit).hexdigest(),'duration':round(duration,3)})
        assert checks[0]['sha256']!=checks[1]['sha256'],text
        evidence.append({'text':text,'read_by_model':surface,'new':text in new,'clips':checks})
    for name in new.values():
        for p in engines:
            src_file=scratch/(p+name)
            target=out/src_file.name
            if target.exists(): assert target.read_bytes()==src_file.read_bytes()
            else: shutil.copyfile(src_file,target)
mapping.update(new)
index.write_text(src.split(prefix,1)[0]+prefix+json.dumps(mapping,ensure_ascii=False,indent=2)+');\n',encoding='utf-8')
n=out/'study_audio_index.json'
m=json.loads(n.read_text(encoding='utf-8'))
m.update(new)
n.write_text(json.dumps(m,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
report=app.parent/('companion-pdf-lesson-one-vocab-audio-verification.json' if 'vocab' in target_file else ('companion-pdf-lesson-one-audio-verification.json' if target_file.startswith('companion_pdf_') else 'companion-lesson-one-audio-verification.json'))
report.write_text(json.dumps(evidence,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(f'Audio verified: {len(targets)} entries and {2*len(targets)} clips; {len(new)} newly rendered in two voices.')
