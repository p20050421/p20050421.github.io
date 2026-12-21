// Dodgy Diagrams service worker (web build only). the version hash and the file list are filled in at build time.
const VERSION = "307500cef0";
const CACHE = 'vnotes-' + VERSION;
const FILES = ["./","assets/dist-CQ5W2m4m.js","assets/sync-BiO2ewal.js","assets/sync-Z96EOkrn.css","assets/web-Di3lvFY2.css","assets/web-w1XJkcU5.js","icons/apple-touch-icon.png","icons/icon-192.png","icons/icon-512.png","icons/maskable-512.png","index.html","manifest.webmanifest"];

self.addEventListener('install', (e) => {
  // No skipWaiting: the page offers "New version available — Reload" and asks us to take over.
  e.waitUntil(caches.open(CACHE).then((c) => c.addAll(FILES.map((f) => new Request(new URL(f, self.registration.scope), { cache: 'reload' })))));
});
self.addEventListener('activate', (e) => {
  e.waitUntil(caches.keys().then((ks) => Promise.all(ks.filter((k) => k.startsWith('vnotes-') && k !== CACHE).map((k) => caches.delete(k)))).then(() => self.clients.claim()));
});
self.addEventListener('message', (e) => { if (e.data === 'skip-waiting') self.skipWaiting(); });
self.addEventListener('fetch', (e) => {
  const req = e.request;
  if (req.method !== 'GET') return;
  const url = new URL(req.url);
  if (url.origin !== self.location.origin) return; // sync traffic goes straight to the network
  e.respondWith((async () => {
    const cache = await caches.open(CACHE);
    const hit = await cache.match(req, { ignoreSearch: true });
    if (hit) return hit;
    if (req.mode === 'navigate') { const shell = await cache.match(new URL('./', self.registration.scope).href); if (shell) return shell; }
    try { return await fetch(req); } catch { return new Response('Offline', { status: 503 }); }
  })());
});
