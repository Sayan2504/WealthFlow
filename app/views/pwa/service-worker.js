// WealthFlow Service Worker (PWA installability with network-first financial data safety)
self.addEventListener("install", () => {
  self.skipWaiting();
});

self.addEventListener("activate", (event) => {
  event.waitUntil(self.clients.claim());
});

self.addEventListener("fetch", (event) => {
  // Always fetch live portfolio & auth responses from the server (never serve stale financial state)
  if (event.request.method !== "GET") return;
  event.respondWith(fetch(event.request));
});
