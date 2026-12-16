'use strict';
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const {chromium} = require(process.env.MNN_PLAYWRIGHT_MODULE || 'playwright');
const {createPreviewServer} = require('./catalog_preview.cjs');
const baseStrings = require('node:fs').readFileSync(path.resolve(__dirname,'../lib/l10n/app_zh.arb'),'utf8');
const t = JSON.parse(baseStrings);
const routes = [
  [t.browseCourses,'courses'],[t.kanaTitle,'kana'],[t.homeDialogueTitle,'dialogue'],
  [t.homeReadingTitle,'reading'],[t.homeReferenceTitle,'reference'],
  [t.reviewTitle,'review'],[t.backupTitle,'backup'],
];

async function main() {
  const live = process.env.MNN_HOME_TEST_ORIGIN;
  const server = live ? null : createPreviewServer(path.resolve(__dirname,'../build/web'));
  if (server) await new Promise((ok, fail) => { server.once('error',fail); server.listen(0,'127.0.0.1',ok); });
  const base = live || 'http://127.0.0.1:'+server.address().port+'/';
  const browser = await chromium.launch({channel:'chrome',headless:true});
  try {
    for (const [width,height] of [[1280,900],[320,690]]) {
      const hant = width === 1280 && !live;
      const strings = hant ? JSON.parse(fs.readFileSync(path.resolve(__dirname,'../lib/l10n/app_zh_Hant.arb'),'utf8')) : t;
      const ctx = await browser.newContext({locale:hant ? 'zh-TW' : 'zh-CN',viewport:{width,height}});
      const page = await ctx.newPage();
      const errors=[];
      const external=[];
      page.on('pageerror', e => errors.push(e.message));
      page.on('console', m => { if (/overflowed by|exception was thrown/i.test(m.text())) errors.push(m.text()); });
      page.on('request', req => {if(/^https?:/.test(req.url()) && !req.url().startsWith(base)) external.push(req.url());});
      const heading = (name) => page.getByRole('heading',{name,exact:true});
      const button = (name) => page.getByRole('button',{name:new RegExp('^'+name)});
      async function home() {
        await page.locator('flutter-view').waitFor({state:'attached'});
        const placeholder=page.locator('flt-semantics-placeholder');
        if (await placeholder.count()) {await placeholder.focus();await page.keyboard.press('Enter');}
        if (!await heading(strings.homeHeadline).count()) {
          await page.mouse.move(width/2,height-100);
          await page.mouse.wheel(0,-2400);
        }
        await heading(strings.homeHeadline).waitFor({timeout:12000});
      }
      await page.goto(base);
      await home();
      if (!live) await page.screenshot({path:path.resolve(__dirname,'../../documentation/tasks','home-'+width+'.png')});
      const cta=await button(strings.browseCourses).boundingBox();
      assert.ok(cta && cta.x>=0 && cta.x+cta.width<=width && cta.y+cta.height<=height,JSON.stringify(cta));
      if (width===320 || live) {
        await page.waitForFunction(()=>navigator.serviceWorker.controller,undefined,{timeout:90000});
        await ctx.setOffline(true);
        await page.reload();
        await home();
        for (const [label,route] of routes) {
          const selector=button(label);
          // Flutter creates semantics for rows as they enter its scroll cache.
          if (!await selector.count()) {
            await page.mouse.move(width/2,height-100);
            for (let i=0;i<5 && !await selector.count();i++) {
              await page.mouse.wheel(0,280);
              await page.waitForTimeout(180);
            }
          }
          await selector.click({timeout:8000});
          await page.waitForURL(base+'#/'+route);
          await page.goBack();
          await home();
        }
      } else {
        await heading(strings.homePracticeHeading).waitFor({timeout:10000});
      }
      assert.deepEqual(errors,[]);
      assert.deepEqual(external,[]);
      console.log('HOME_PASS width='+width+' '+((width===320||live)?'offline routes=7':'traditional locale'));
      await ctx.close();
    }
  } finally {
    await browser.close();
    server?.close();
  }
}

main().catch(error=>{console.error(error);process.exitCode=1;});
