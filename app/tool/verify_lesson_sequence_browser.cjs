'use strict';
const assert = require('node:assert/strict');
const path = require('node:path');
const {chromium} = require(process.env.MNN_PLAYWRIGHT_MODULE || 'playwright');
const {createPreviewServer} = require('./catalog_preview.cjs');
const {units} = require('../assets/lessons/lesson-units.v1.json');
const ids = Object.keys(units).sort((a,b)=>Number(a.match(/\d+$/)[0])-Number(b.match(/\d+$/)[0]));
const pause = ms => new Promise(resolve=>setTimeout(resolve,ms));

async function main() {
  const server=createPreviewServer(path.resolve(__dirname,'../build/web'));
  await new Promise((ok, bad)=>{server.once('error',bad);server.listen(0,'127.0.0.1',ok);});
  const base='http://127.0.0.1:'+server.address().port+'/';
  let browser;
  try {
    browser=await chromium.launch({channel:'chrome',headless:true});
    const context=await browser.newContext({locale:'zh-CN',viewport:{width:320,height:690}});
    const page=await context.newPage();
    page.setDefaultTimeout(10000);
    const errors=[];
    page.on('pageerror',error=>errors.push(error.message));
    const route = i => base+'#/courses/'+ids[i-1];
    const button=name=>page.getByRole('button',{name,exact:true});
    const next='下一课', prev='上一课';
    async function semantics(tab){
      await tab.locator('flutter-view').waitFor({state:'attached'});
      const toggle=tab.locator('flt-semantics-placeholder');
      if(await toggle.count()){await toggle.focus();await tab.keyboard.press('Enter');}
    }
    async function heading(i){
      await page.getByRole('heading',{name:new RegExp('^第 '+i+' 课')}).waitFor();
    }
    async function direct(i){
      await page.goto(route(i),{waitUntil:'domcontentloaded'});
      await page.reload({waitUntil:'domcontentloaded'});
      await semantics(page);
      await heading(i);
    }
    async function bounds(target){
      const sample=await target.boundingBox();
      assert.ok(sample && sample.x>=0 && sample.x+sample.width<=320 && sample.y>=105 && sample.y+sample.height<420,JSON.stringify(sample));
      return sample;
    }
    await direct(1);
    await page.waitForFunction(()=>navigator.serviceWorker.controller,undefined,{timeout:90000});
    await context.setOffline(true);
    await page.reload({waitUntil:'domcontentloaded'});
    await semantics(page);
    for(let i=1;i<=ids.length;i++){
      await heading(i);
      assert.equal(page.url(),route(i));
      const expectedPrev=i===1?0:1, expectedNext=i===ids.length?0:1;
      for(let tries=0;tries<15;tries++){
        if(await button(prev).count()===expectedPrev && await button(next).count()===expectedNext)break;
        await pause(45);
      }
      assert.equal(await button(prev).count(),expectedPrev);
      assert.equal(await button(next).count(),expectedNext);
      const prevRect=i===1?null:await bounds(button(prev));
      if(i===1) assert.equal(await button(prev).count(),0);
      if(i===ids.length){
        assert.equal(await button(next).count(),0);
      }else{
        const nav=button(next);
        const rect=await bounds(nav);
        if(prevRect){
          const gap=rect.x-(prevRect.x+prevRect.width);
          assert.ok(Math.abs(prevRect.y-rect.y)<=2 && gap>=4 && gap<=12,
            'Navigation buttons not paired at lesson '+i+': '+JSON.stringify({prevRect,rect,gap}));
        }
        if(i===1){
          const text=page.getByRole('button',{name:/播放课文/}).first();
          await text.waitFor();
          assert.ok(rect.y+rect.height<(await text.boundingBox()).y);
        }
        await nav.click();
        await page.waitForURL(route(i+1));
      }
    }
    await button(prev).click();
    await page.waitForURL(route(ids.length-1));
    await heading(ids.length-1);
    await page.goBack();
    await heading(ids.length);
    await direct(75);
    await page.mouse.move(160,550);
    await page.mouse.wheel(0,1900);
    await pause(250);
    await button('练一练').waitFor();
    for(const name of [prev,next]){
      const rect=await button(name).count() ? await button(name).boundingBox() : null;
      assert.ok(!rect||rect.y+rect.height<110||rect.y>690,'Unexpected bottom navigation: '+JSON.stringify(rect));
    }
    assert.deepEqual(errors,[]);

    const traditional=await browser.newPage({locale:'zh-TW',viewport:{width:320,height:690}});
    await traditional.goto(route(2),{waitUntil:'domcontentloaded'});
    await semantics(traditional);
    for(const name of ['上一課','下一課']) await traditional.getByRole('button',{name,exact:true}).waitFor();
    console.log('LESSON_SEQUENCE_PASS: '+ids.length+' consecutive offline pages, first/last boundaries, chapter boundaries, previous, browser Back, 320px, both languages, adjacent top buttons only');
  } finally {
    await browser?.close();
    server.closeAllConnections();
    await new Promise(resolve=>server.close(resolve));
  }
}
main().catch(error=>{console.error(error);process.exitCode=1;});
