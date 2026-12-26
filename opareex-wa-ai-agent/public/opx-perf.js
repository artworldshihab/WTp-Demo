/* Deferred lightweight performance flag for 120Hz motion readiness */
(function () {
  document.documentElement.dataset.perf = '120fps-ready';
  document.documentElement.dataset.deferredScript = 'loaded';
})();
