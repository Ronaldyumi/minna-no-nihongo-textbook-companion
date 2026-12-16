/* Same-origin, bundled audio only. No synthesis service or microphone. */
(() => {
  let pending;
  const key = 'mnn-study-voice-v1';
  let selected = 'mei';
  try {
    if (globalThis.localStorage?.getItem(key) === 'nitech') selected = 'nitech';
  } catch (_) {}
  globalThis.mnnGetStudyVoice = () => selected;
  globalThis.mnnSetStudyVoice = voice => {
    if (voice !== 'mei' && voice !== 'nitech') return false;
    try {
      globalThis.localStorage.setItem(key, voice);
      selected = voice;
      return true;
    } catch (_) { return false; }
  };
  globalThis.mnnStopSpeech = () => pending?.('stopped');
  globalThis.mnnPlaySpeech = (text, rate, voice) => {
    globalThis.mnnStopSpeech();
    const clips = globalThis.mnnAudioIndex;
    if (!clips || !Object.hasOwn(clips, text)) return Promise.resolve('unavailable');
    const clip = clips[text];
    if (!/^(?:scene-\d+-line-\d+|study-[0-9a-f]{16}|kana-[a-z]{1,3})\.mp3$/.test(clip)) return Promise.resolve('error');
    const which = voice === 'mei' || voice === 'nitech' ? voice : selected;
    const url = new URL('mnn_audio/' + (which === 'nitech' ? 'v2-' : '') + clip, document.baseURI);
    if (url.origin !== location.origin) return Promise.resolve('error');
    const player = new Audio();
    return new Promise(resolve => {
      const finish = value => {
        if (pending !== finish) return;
        pending = undefined;
        clearTimeout(timer);
        player.removeEventListener('ended', ended);
        player.removeEventListener('error', failed);
        player.pause();
        player.removeAttribute('src');
        player.load();
        resolve(value);
      };
      const ended = () => finish('played');
      const failed = () => finish('error');
      const timer = setTimeout(failed, 20000);
      pending = finish;
      player.addEventListener('ended', ended);
      player.addEventListener('error', failed);
      try {
        player.src = url.href;
        player.playbackRate = (rate === 0.75 ? 0.75 : 1);
        player.preservesPitch = true;
        player.play().catch(failed);
      } catch (_) { failed(); }
    });
  };
})();
