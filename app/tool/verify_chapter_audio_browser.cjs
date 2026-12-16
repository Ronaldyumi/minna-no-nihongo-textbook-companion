'use strict';

const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const {chromium} = require(process.env.MNN_PLAYWRIGHT_MODULE || 'playwright');
const {createPreviewServer} = require('./catalog_preview.cjs');
const assets = path.join(__dirname,'../assets/lessons');
const read = file => JSON.parse(fs.readFileSync(path.join(assets,file),'utf8'));
const units = read('lesson-units.v1.json').units;
const scenes = read('dialogues.v1.json').scenes;
const lessons = Object.fromEntries(fs.readdirSync(assets).filter(f=>f.endsWith('.v1.json'))
  .map(read).filter(x=>x.id?.startsWith('original-')&&x.questions?.length===3)
  .map(x=>[Number(x.id.match(/\d+$/)[0]),x]));
const build = path.resolve(__dirname,'../build/web');
const audioIndex = JSON.parse(fs.readFileSync(path.join(build,'mnn_audio/study_audio_index.json'),'utf8'));
const norm = text => text.replace(/\s+/gu,' ');
const sleep = ms => new Promise(resolve=>setTimeout(resolve,ms));

function variants(n, skill) {
  const lesson=lessons[n], unit=units[lesson.id], scene=scenes[unit.scene-1];
  const authored=q=>[q.prompt.hans,q.choices[q.answer].hans,null];
  if(skill==='汉字与阅读') return [
    authored(unit.readingQuiz),
    ['哪项符合短文的意思？',unit.translation.hans,null],
  ];
  if(skill==='听力') return scene.lines.map((line,i)=>[
    ...(i===scene.listenIndex?authored(scene.listen):['你听到的这句话是什么意思？',line.meaning.hans]).slice(0,2),
    'scene-'+unit.scene+'-line-'+(i+1)+'.mp3',line.ja,
  ]);
  return lesson.questions.map(q=>[q.hans,q.choices[q.answer],null]);
}

async function main() {
  const server = createPreviewServer(build);
  await new Promise((ok,no)=>{server.once('error',no);server.listen(0,'127.0.0.1',ok);});
  const base = 'http://127.0.0.1:'+server.address().port+'/';
  let browser;
  try {
    browser=await chromium.launch({channel:'chrome',headless:true});
    const context=await browser.newContext({locale:'zh-CN',viewport:{width:390,height:800}});
    await context.addInitScript(()=>{
      const Audio = window.Audio;
      window.audioEnded=[];
      window.Audio=function(...args){
        const el=new Audio(...args);
        el.addEventListener('ended',()=>window.audioEnded.push({filename:el.currentSrc.split('/').at(-1),rate:el.playbackRate}));
        return el;
      };
    });
    const page=await context.newPage(), errors=[];
    page.on('pageerror',e=>errors.push(e.message));
    const button=(name,exact=true)=>page.getByRole('button',{name,exact}).first();
    const tree=()=>page.locator('flutter-view').ariaSnapshot();
    async function direct(route) {
      await page.goto(base+'#'+route,{waitUntil:'domcontentloaded'});
      await page.reload({waitUntil:'domcontentloaded'});
      await page.locator('flutter-view').waitFor({state:'attached'});
      const sem=page.locator('flt-semantics-placeholder');
      if(await sem.count()){await sem.focus();await page.keyboard.press('Enter');}
    }
    async function waitText(match) {
      for(let i=0;i<100;i++){
        const state=await tree();
        if(typeof match==='string'?state.includes(match):match.test(state))return state;
        await sleep(90);
      }
      throw Error('Missing '+match+' '+await tree());
    }
    async function move(dy){await page.mouse.move(190,635);await page.mouse.wheel(0,dy);await sleep(130);}
    async function reach(name,exact=true) {
      const b=button(name,exact);
      for(let i=0;i<25;i++){
        const box=await b.boundingBox();
        if(box && box.y>=100 && box.y+box.height<795)return b;
        await move(box?.y<100?-300:230);
      }
      throw Error('Cannot click '+name+' '+await tree());
    }
    async function click(name,exact=true) {
      const b=await reach(name,exact);
      try{await b.click({timeout:1250});}catch{await b.evaluate(el=>el.click());}
    }
    async function play(label, exact=true){
      const before=await page.evaluate(()=>window.audioEnded.length);
      await click(label,exact);
      await page.waitForFunction(n=>window.audioEnded.length===n+1,before,{timeout:14000});
      return page.evaluate(()=>window.audioEnded.at(-1));
    }
    async function hear(label, expected, rate=1, exact=true){
      const result=await play(label,exact);
      assert.equal(result.filename,expected);
      assert.equal(result.rate,rate);
    }

    const chapterEnd=Number(process.env.MNN_CHAPTER_END||20);
    await direct('/courses/chapter-review/'+chapterEnd);
    await waitText('第 '+(chapterEnd-4)+'–'+chapterEnd+' 课综合复习');
    await page.waitForFunction(()=>navigator.serviceWorker.controller,undefined,{timeout:90000});
    await context.setOffline(true);
    await page.reload({waitUntil:'domcontentloaded'});
    await direct('/courses/chapter-review/'+chapterEnd);
    await button('日语音色').click();
    await page.getByRole('menuitemcheckbox',{name:'男声 NIT',exact:true}).click();
    const startScope = () => new RegExp('第 (\\d+) 课[^\\n]+(汉字与阅读|听力|语法与词汇)');
    let checkedReading=false, checkedWords=false, checkedGrammar=false;
    async function run(end, total) {
      const seen=[];
      const range=startScope();
      for(let step=1;step<=total;step++) {
        await waitText(new RegExp('(^|\\D)'+step+' / '+total+'(\\D|$)'));
        const match=range.exec(await waitText(range));
        const n=Number(match[1]), skill=match[2];
        assert.ok(n>end-(total===25?25:5)&&n<=end,n+' outside scope');
        const unit=units[lessons[n].id];
        const options=variants(n,skill);
        let q;
        if(skill==='听力'){
          const current=await waitText('慢速播放');
          const available=options.filter(([prompt,answer])=>norm(current).includes(norm(prompt))&&norm(current).includes(norm(answer)));
          assert.ok(available.length,'Missing listening options');
          for(const [,answer,,line] of available){
            assert.equal(await button(line).count(),0);
            await button(answer).waitFor();
            assert.equal(await button(answer).isEnabled(),false);
          }
          const result=await play('慢速播放');
          assert.equal(result.rate,.75);
          q=available.find(x=>'v2-'+x[2]===result.filename);
        }else{
          for(let i=0;i<12;i++){
            const state=await tree();
            const possibilities=options.filter(([prompt,answer])=>norm(state).includes(norm(prompt))&&norm(state).includes(norm(answer)));
            if(possibilities.length===1){[q]=possibilities;break;}
            if(i<5) await sleep(150); else await move(180);
          }
        }
        assert.ok(q,'Cannot identify question '+n+' '+skill+' '+await tree());
        const [prompt,answer,sound,line]=q;
        seen.push([n,skill,options.indexOf(q)]);
        if(skill==='汉字与阅读'&&!checkedReading){
          checkedReading=true;
          const sentence=unit.reading[0];
          assert.ok(audioIndex[sentence]);
          await hear(sentence,'v2-'+audioIndex[sentence]);
        }
        if(skill==='语法与词汇'&&!checkedGrammar&&await button('播放选项：'+answer).count()){
          const key=answer==='へ'?'え':answer==='は'?'わ':answer;
          if(audioIndex[key]){
            await hear('播放选项：'+answer,'v2-'+audioIndex[key]);
            assert.equal(await button('下一题').count(),0);
            checkedGrammar=true;
          }
        }
        await click(answer);
        await waitText('答对了。');
        if(sound&&!checkedWords){
          checkedWords=true;
          await hear(line,'v2-'+sound);
          await click('点读本课词汇');
          const word=unit.vocab[0].ja;
          await hear(word,'v2-'+audioIndex[word]);
        }
        await click('下一题');
      }
      await waitText('本次成绩：'+total+' / '+total);
      assert.equal(new Set(seen.map(x=>x[0])).size,total===25?25:5);
      assert.equal(new Set(seen.map(x=>x[0]+':'+x[1])).size,total);
      console.log('OFFLINE_ROUND_PASS end='+end+' total='+total);
      return seen.map(x=>x.join(':')).sort();
    }
    if (!process.env.MNN_STAGE_ONLY) {
      const first=await run(chapterEnd,15);
      if(!process.env.MNN_SINGLE_CHAPTER_RUN){
        await click('重新练习');
        const second=await run(chapterEnd,15);
        assert.notDeepEqual(first,second,'A retake must change the actual question set');
      }
      assert.ok(checkedReading&&checkedWords);
    }

    if (process.env.MNN_CHAPTER_ONLY) {
      assert.ok(checkedGrammar);
      console.log(process.env.MNN_SINGLE_CHAPTER_RUN ? 'CHAPTER_SCOPE_PASS: full offline score and point-read.' : 'CHAPTER_RANDOM_PASS: distinct retake, score, and offline audio.');
      return;
    }
    const stageEnd=Number(process.env.MNN_STAGE_END||25);
    const stagePath='/courses/stage-review/'+stageEnd;
    const stageTitle='第 '+(stageEnd-24)+'–'+stageEnd+' 课阶段复习';
    const adjacentTitle='第 '+(stageEnd-4)+'–'+stageEnd+' 课综合复习';
    if(process.env.MNN_CATALOG_ONLY) {
      await direct('/courses');
    } else {
      await direct(stagePath);
      await waitText(stageTitle);
      const first=await run(stageEnd,25);
      if(process.env.MNN_STAGE_RETAKE){
        await click('重新练习');
        const second=await run(stageEnd,25);
        assert.notDeepEqual(first,second,'Stage retake must change the actual question set');
      }
      await button('课程目录').click();
      await page.waitForURL(base+'#/courses');
    }
    // The stage entry follows the chapter review at the same milestone.
    for(let i=0;i<100;i++){
      const current=await tree();
      if(current.includes(adjacentTitle)&&current.includes(stageTitle))break;
      await move(420);
    }
    const catalog=await tree();
    assert.ok(catalog.includes(adjacentTitle)&&catalog.includes(stageTitle),catalog);
    assert.ok(catalog.indexOf(adjacentTitle)<catalog.indexOf(stageTitle));
    await button(stageTitle,false).click();
    await page.waitForURL(base+'#'+stagePath);
    await button('课程目录').click();
    await page.waitForURL(base+'#/courses');
    assert.deepEqual(errors,[]);
    console.log(process.env.MNN_CATALOG_ONLY ? 'STAGE_CATALOG_PASS: stage and chapter entries, order, and actual click.' : 'STAGE_RANDOM_PASS: 25-lesson stage, correct scoring, offline audio and catalog placement.');
  } finally {
    await browser?.close();
    server.closeAllConnections();
    await new Promise(resolve=>server.close(resolve));
  }
}
main().catch(error=>{console.error(error);process.exitCode=1;});
