'use strict';
const http = require('node:http');
const fs = require('node:fs');
const path = require('node:path');

const previewPort = 17644;
const host = '127.0.0.1';
const mime = {
  '.html': 'text/html; charset=utf-8',
  '.js': 'text/javascript; charset=utf-8',
  '.json': 'application/json; charset=utf-8',
  '.wasm': 'application/wasm',
  '.png': 'image/png',
  '.mp3': 'audio/mpeg',
  '.ttf': 'font/ttf',
  '.otf': 'font/otf',
  '.woff2': 'font/woff2',
};
function createPreviewServer(directory, fixturePath) {
  const root = fs.realpathSync(directory);
  if (!fs.existsSync(path.join(root, 'index.html'))) throw new Error('Preview build missing index.html.');
  return http.createServer((req, res) => {
    try {
      if (!['GET', 'HEAD'].includes(req.method)) return res.writeHead(405).end();
      const name = decodeURIComponent(new URL(req.url, 'http://127.0.0.1').pathname);
      res.setHeader('Cross-Origin-Opener-Policy', 'same-origin');
      res.setHeader('Cross-Origin-Embedder-Policy', 'require-corp');
      res.setHeader('X-Content-Type-Options', 'nosniff');
      res.setHeader('Cache-Control', 'no-store');
      if (fixturePath && name === '/__fixture') {
        return res.writeHead(200, {'Content-Type': mime['.html']})
          .end('<!doctype html><title>Synthetic catalog fixture</title><script src="/__fixture.js" defer></script>');
      }
      const testScript = fixturePath && name === '/__fixture.js';
      const requested = testScript ? fixturePath : path.resolve(root, '.' + (name === '/' ? '/index.html' : name));
      if (!fs.statSync(requested, {throwIfNoEntry: false})?.isFile()) return res.writeHead(404).end();
      const file = fs.realpathSync(requested);
      if (!testScript && !file.startsWith(root + path.sep)) return res.writeHead(404).end();
      const type = mime[path.extname(file)] ?? 'application/octet-stream';
      if (type === 'audio/mpeg') {
        const size = fs.statSync(file).size;
        res.setHeader('Accept-Ranges', 'bytes');
        const range = req.headers.range;
        if (range) {
          const match = /^bytes=(\d*)-(\d*)$/.exec(range);
          const first = match?.[1], last = match?.[2];
          const start = first ? Number(first) : Math.max(0, size - Number(last));
          const end = first && last ? Math.min(Number(last), size - 1) : size - 1;
          if (!match || !(first || last) || !Number.isSafeInteger(start) ||
              !Number.isSafeInteger(end) || start > end || start >= size) {
            return res.writeHead(416, {'Content-Range': 'bytes */' + size}).end();
          }
          res.writeHead(206, {'Content-Type': type, 'Content-Range': 'bytes ' + start + '-' + end + '/' + size,
            'Content-Length': end - start + 1});
          if (req.method === 'HEAD') return res.end();
          return fs.createReadStream(file, {start, end}).on('error', () => res.destroy()).pipe(res);
        }
        res.setHeader('Content-Length', size);
      }
      res.writeHead(200, {'Content-Type': type});
      if (req.method === 'HEAD') res.end();
      else fs.createReadStream(file).on('error', () => res.destroy()).pipe(res);
    } catch {
      if (!res.headersSent) res.writeHead(400);
      res.end();
    }
  });
}
function listen(server) {
  return new Promise((resolve, reject) => {
    server.once('error', reject);
    server.listen(previewPort, host, () => {
      server.removeListener('error', reject);
      resolve('http://' + host + ':' + previewPort + '/');
    });
  });
}
module.exports = {createPreviewServer, listen, previewPort};
if (require.main === module) {
  (async () => {
    const {spawn} = require('node:child_process');
    const url = await listen(createPreviewServer(path.resolve(__dirname, '../build/web')));
    console.log('Minna no Nihongo Learning App: ' + url + '\nPress Ctrl+C to stop.');
    if (!process.argv.includes('--no-open')) {
      const browser = spawn('rundll32.exe', ['url.dll,FileProtocolHandler', url], {windowsHide: true, stdio: 'ignore'});
      browser.on('error', () => console.log('Open the URL above in your browser.'));
      browser.unref();
    }
  })().catch(error => {
    console.error(error.code === 'EADDRINUSE'
      ? 'Preview port 17644 is already in use. Close the earlier preview and try again.'
      : error.message);
    process.exitCode = 1;
  });
}
