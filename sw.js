/* Store Issue Tracker service worker.
   Shell: cache-first. Page navigations: network-first (fresh UI when online,
   cached shell offline). Supabase API: network only, never cached (no stale data). */
const CACHE = 'store-issue-v2';
const SHELL = ['./', './index.html', './config.js', './manifest.webmanifest',
  './shadowfax-logo.png', './favicon.png', './icon-192.png', './icon-512.png'];

self.addEventListener('install', e => {
  e.waitUntil(caches.open(CACHE).then(c => c.addAll(SHELL)).then(() => self.skipWaiting()));
});
self.addEventListener('activate', e => {
  e.waitUntil(caches.keys()
    .then(keys => Promise.all(keys.filter(k => k !== CACHE).map(k => caches.delete(k))))
    .then(() => self.clients.claim()));
});
self.addEventListener('fetch', e => {
  const url = new URL(e.request.url);
  if (e.request.method !== 'GET') return;
  // Live data: always network, never serve stale
  if (url.hostname.endsWith('.supabase.co')) return;
  if (e.request.mode === 'navigate') {
    e.respondWith(fetch(e.request)
      .then(res => { const copy = res.clone(); caches.open(CACHE).then(c => c.put('./index.html', copy)); return res; })
      .catch(() => caches.match('./index.html')));
    return;
  }
  if (url.origin === location.origin) {
    e.respondWith(caches.match(e.request).then(hit => hit || fetch(e.request).then(res => {
      const copy = res.clone(); caches.open(CACHE).then(c => c.put(e.request, copy)); return res;
    })));
  }
});
