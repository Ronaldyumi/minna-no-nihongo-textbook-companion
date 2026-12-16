from pathlib import Path
import shutil,os,re,base64,hashlib,json,sys,tempfile,subprocess,zipfile,concurrent.futures,time
import numpy as np

app=Path(__file__).resolve().parents[1]
out=app/'web/mnn_audio'
manifest=app/'web/mnn_audio_index.js'
prefix='globalThis.mnnAudioIndex = Object.freeze('
index=json.JSONDecoder().raw_decode(manifest.read_text(encoding='utf-8').split(prefix,1)[1])[0]
word_file=out/'study_audio_index.json'
words=json.loads(word_file.read_text(encoding='utf-8'))
target_name = sys.argv[1] if len(sys.argv) > 1 else 'companion_e2_batch_audio.json'
targets=json.loads(Path(__file__).with_name(target_name).read_text(encoding='utf-8'))
report_name = 'edition-two-batch-audio-verification.json' if len(sys.argv) == 1 else target_name.removesuffix('.json')+'-verification.json'
base=Path(r'D:\projects')
wheel=next((base/'minna-no-nihongo-learning-app-offline-audio/.render').glob('pyopenjtalk_plus-*.whl'))
model=base/'minna-no-nihongo-learning-app-voice-choice/.render/nitech_jp_atr503_m001.htsvoice'
assert hashlib.sha256(wheel.read_bytes()).hexdigest()=='f824404c6bf8cf703265b9f57ba9cf1b37ffa0260bfc430842fbbe6a738d00f7'
assert hashlib.sha256(model.read_bytes()).hexdigest()=='1329c5e4c0176dc037eef50a73712c60bede2b26ff4a1cba5008223608ca942f'
def encode(path, hz, payload):
    subprocess.run([r'C:\ffmpeg\bin\ffmpeg.exe','-v','error','-nostdin','-y','-f','s16le','-ar',str(hz),'-ac','1','-i','pipe:0','-map_metadata','-1','-ar','24000','-codec:a','libmp3lame','-b:a','48k',str(path)],input=payload,check=True,stdout=subprocess.DEVNULL,stderr=subprocess.PIPE)
    buf=path.read_bytes()
    assert len(buf)>750
    return hashlib.sha256(buf).hexdigest()
errors={}
started=time.monotonic()
rendered={}
reused=[]
aliases={}
with tempfile.TemporaryDirectory(prefix='mnn-companion-ed2-',ignore_cleanup_errors=True) as tmp, concurrent.futures.ThreadPoolExecutor(max_workers=5) as pool:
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
    engines={p:HTSEngine(os.fsencode(m)) for p,m in [('',pkg/'htsvoice/mei_normal.htsvoice'),('v2-',model)]}
    jobs=[]
    for counter,(key,surface) in enumerate(targets.items(),1):
        if key in index and all((out/(p+index[key])).is_file() for p in engines):
            reused.append(key)
            continue
        name='study-'+hashlib.sha256(key.encode()).hexdigest()[:16]+'.mp3'
        try:
            feat=jtalk.run_frontend(surface)
            labels=jtalk.make_label(feat)
            if len(labels) <= 3:
                clip = index.get(surface)
                if clip and all((out / (p + clip)).is_file() for p in engines):
                    aliases[key] = clip
                    continue
                raise ValueError('Missing phonemes')
            todo=[]
            for p,engine in engines.items():
                samples=np.asarray(engine.synthesize(labels))
                hz=engine.get_sampling_frequency()
                assert samples.ndim==1 and hz*.12<len(samples)<hz*15 and np.isfinite(samples).all() and np.max(np.abs(samples))>600,'Unsuitable media'
                data=np.clip(samples,-32768,32767).astype('<i2').tobytes()
                target=scratch/(p+name)
                todo.append((target,pool.submit(encode,target,hz,data)))
            jobs.append((key,name,todo))
        except Exception as e:
            errors[key]=str(e)
        if counter%100==0:print('MEDIA Prepared',counter,'/',len(targets),'seconds',round(time.monotonic()-started),flush=True)
    for key,name,todo in jobs:
        try:
            hashes=[future.result() for _,future in todo]
            assert len(set(hashes))==2
            for path,_ in todo:
                dst=out/path.name
                if dst.exists(): assert hashlib.sha256(dst.read_bytes()).hexdigest()==hashlib.sha256(path.read_bytes()).hexdigest()
                else: shutil.copyfile(path,dst)
            rendered[key]=name
        except Exception as e:
            errors[key]=str(e)
    index.update(rendered)
    index.update(aliases)
    words.update(rendered)
    words.update(aliases)
    assert all((out/(p+index[key])).is_file() for key in [*rendered,*reused,*aliases] for p in engines)
manifest.write_text('/* Generated offline audio manifest. */\n'+prefix+json.dumps(index,ensure_ascii=False,indent=2)+');\n',encoding='utf-8')
word_file.write_text(json.dumps(words,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
(app.parent/report_name).write_text(json.dumps({'targets':len(targets),'rendered':len(rendered),'reused':len(reused),'aliases':aliases,'unavailable':errors},ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print('MEDIA Complete targets',len(targets),'rendered',len(rendered),'reused',len(reused),'unavailable',len(errors),'seconds',round(time.monotonic()-started),flush=True)
