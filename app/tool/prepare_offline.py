from pathlib import Path
from hashlib import sha256
import json
root=Path('app/build/web')
assert (root/'mnn_offline_register.js').is_file(), 'Build Web before sealing offline assets'
paths=sorted(p for p in root.rglob('*') if p.is_file() and p.suffix not in {'.map','.symbols'} and p.name not in {'.last_build_id','mnn_offline_worker.js','flutter_service_worker.js'})
files=['./'+p.relative_to(root).as_posix() for p in paths]
manifest=''.join(key+':'+sha256(p.read_bytes()).hexdigest()+'\n' for key,p in zip(files,paths))
cache='mnn-offline-'+sha256(manifest.encode()).hexdigest()[:20]
worker="""const ID=__CACHE__, files=__FILES__;
const base=new URL(self.registration.scope);
const assetPaths=new Set(files.map(file=>new URL(file,base).pathname));
self.addEventListener('install',event=>event.waitUntil((async()=>{
  const storage=await caches.open(ID);
  await storage.addAll(files.map(file=>new Request(new URL(file,base),{cache:'reload'})));
  await self.skipWaiting();
})()));
self.addEventListener('activate',event=>event.waitUntil((async()=>{
  for(const key of await caches.keys()) if(key.startsWith('mnn-offline-')&&key!==ID) await caches.delete(key);
  await self.clients.claim();
})()));
async function cachedAsset(request, url) {
  const cache = await caches.open(ID);
  const hit = await cache.match(url);
  if (!hit) return fetch(request);
  const range = request.headers.get('Range');
  if (!range || !url.pathname.endsWith('.mp3')) return hit;
  const bytes = await hit.arrayBuffer(), size = bytes.byteLength;
  const match = /^bytes=(\\d*)-(\\d*)$/.exec(range);
  const first = match?.[1], last = match?.[2];
  const start = first ? Number(first) : Math.max(0, size - Number(last));
  const end = first && last ? Math.min(Number(last), size - 1) : size - 1;
  if (!match || !(first || last) || !Number.isSafeInteger(start) ||
      !Number.isSafeInteger(end) || start > end || start >= size) {
    return new Response(null,{status:416,headers:{'Content-Range':'bytes */'+size}});
  }
  const headers = new Headers(hit.headers);
  headers.delete('Content-Encoding');
  headers.set('Accept-Ranges','bytes');
  headers.set('Content-Length',String(end-start+1));
  headers.set('Content-Range','bytes '+start+'-'+end+'/'+size);
  return new Response(bytes.slice(start,end+1),{status:206,headers});
}
self.addEventListener('fetch',event=>{
  const url=new URL(event.request.url);
  if(event.request.method!=='GET'||url.origin!==base.origin) return;
  if(event.request.mode==='navigate' && url.pathname===base.pathname) {
    event.respondWith(caches.open(ID).then(cache=>cache.match(new URL('./index.html',base))).then(response=>response||fetch(event.request)));
  } else if(assetPaths.has(url.pathname) && !url.search) {
    event.respondWith(cachedAsset(event.request,url));
  }
});
"""
(root/'mnn_offline_worker.js').write_text(worker.replace('__CACHE__',json.dumps(cache)).replace('__FILES__',json.dumps(files)),encoding='utf-8')
print(f'{cache}: sealed {len(files)} files into offline manifest')
