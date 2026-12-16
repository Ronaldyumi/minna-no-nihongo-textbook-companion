if ('serviceWorker' in navigator && window.isSecureContext) {
  navigator.serviceWorker.register('./mnn_offline_worker.js')
    .catch(error=>console.warn('Offline preparation unavailable',error));
}
