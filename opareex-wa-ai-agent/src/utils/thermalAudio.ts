function getCtx(): AudioContext | null {
  try {
    const AudioCtx =
      window.AudioContext ||
      (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext;
    return AudioCtx ? new AudioCtx() : null;
  } catch {
    return null;
  }
}

export function playThermalPrintFeed(durationMs = 2000): () => void {
  const ctx = getCtx();
  if (!ctx) return () => undefined;

  const now = ctx.currentTime;
  const durationSec = durationMs / 1000;
  let stopped = false;

  try {
    const bufSize = Math.floor(ctx.sampleRate * durationSec);
    const buffer = ctx.createBuffer(1, bufSize, ctx.sampleRate);
    const data = buffer.getChannelData(0);

    // Authentic line-by-line stepper pulse modulation
    for (let i = 0; i < bufSize; i++) {
      const t = i / ctx.sampleRate;
      const lineTick = Math.sin(t * Math.PI * 2 * 18) > -0.1 ? 1.0 : 0.18;
      const microChatter = Math.sin(t * Math.PI * 2 * 120) > 0 ? 1.0 : 0.65;
      data[i] = (Math.random() * 2 - 1) * 0.085 * lineTick * microChatter;
    }

    const noise = ctx.createBufferSource();
    noise.buffer = buffer;

    const bp = ctx.createBiquadFilter();
    bp.type = 'bandpass';
    bp.frequency.setValueAtTime(1750, now);
    bp.frequency.linearRampToValueAtTime(2150, now + durationSec);
    bp.Q.value = 1.9;

    const gain = ctx.createGain();
    gain.gain.setValueAtTime(0.001, now);
    gain.gain.linearRampToValueAtTime(0.2, now + 0.06);
    gain.gain.setValueAtTime(0.18, now + durationSec - 0.14);
    gain.gain.exponentialRampToValueAtTime(0.001, now + durationSec);

    noise.connect(bp);
    bp.connect(gain);
    gain.connect(ctx.destination);
    noise.start(now);

    // Soft stepper motor whine
    const osc = ctx.createOscillator();
    osc.type = 'triangle';
    osc.frequency.setValueAtTime(160, now);
    osc.frequency.linearRampToValueAtTime(192, now + durationSec);

    const oscGain = ctx.createGain();
    oscGain.gain.setValueAtTime(0.001, now);
    oscGain.gain.linearRampToValueAtTime(0.025, now + 0.08);
    oscGain.gain.exponentialRampToValueAtTime(0.001, now + durationSec);

    osc.connect(oscGain);
    oscGain.connect(ctx.destination);
    osc.start(now);
    osc.stop(now + durationSec + 0.04);

    window.setTimeout(() => {
      if (!stopped) ctx.close().catch(() => undefined);
    }, durationMs + 180);
  } catch {
    ctx.close().catch(() => undefined);
  }

  return () => {
    stopped = true;
    ctx.close().catch(() => undefined);
  };
}

export function playStampThumpSound(): void {
  const ctx = getCtx();
  if (!ctx) return;

  try {
    const now = ctx.currentTime;
    const osc = ctx.createOscillator();
    osc.type = 'sine';
    osc.frequency.setValueAtTime(165, now);
    osc.frequency.exponentialRampToValueAtTime(48, now + 0.11);

    const gain = ctx.createGain();
    gain.gain.setValueAtTime(0.28, now);
    gain.gain.exponentialRampToValueAtTime(0.001, now + 0.14);

    osc.connect(gain);
    gain.connect(ctx.destination);
    osc.start(now);
    osc.stop(now + 0.15);

    window.setTimeout(() => ctx.close().catch(() => undefined), 220);
  } catch {
    ctx.close().catch(() => undefined);
  }
}

export function playPaperTearSound(): void {
  const ctx = getCtx();
  if (!ctx) return;

  try {
    const now = ctx.currentTime;
    const dur = 0.3;
    const bufSize = Math.floor(ctx.sampleRate * dur);
    const buffer = ctx.createBuffer(1, bufSize, ctx.sampleRate);
    const data = buffer.getChannelData(0);
    for (let i = 0; i < bufSize; i++) {
      const p = i / bufSize;
      const env = Math.pow(Math.sin(p * Math.PI), 0.7) * (0.75 + 0.25 * Math.sin(p * 85));
      data[i] = (Math.random() * 2 - 1) * env * 0.55;
    }

    const src = ctx.createBufferSource();
    src.buffer = buffer;

    const hp = ctx.createBiquadFilter();
    hp.type = 'bandpass';
    hp.frequency.setValueAtTime(1900, now);
    hp.frequency.exponentialRampToValueAtTime(4200, now + dur);
    hp.Q.value = 0.9;

    const gain = ctx.createGain();
    gain.gain.setValueAtTime(0.32, now);
    gain.gain.exponentialRampToValueAtTime(0.001, now + dur);

    src.connect(hp);
    hp.connect(gain);
    gain.connect(ctx.destination);
    src.start(now);

    window.setTimeout(() => ctx.close().catch(() => undefined), 420);
  } catch {
    ctx.close().catch(() => undefined);
  }
}

export function playClickTick(): void {
  const ctx = getCtx();
  if (!ctx) return;
  try {
    const now = ctx.currentTime;
    const osc = ctx.createOscillator();
    osc.type = 'square';
    osc.frequency.setValueAtTime(720, now);
    osc.frequency.exponentialRampToValueAtTime(240, now + 0.035);
    const gain = ctx.createGain();
    gain.gain.setValueAtTime(0.07, now);
    gain.gain.exponentialRampToValueAtTime(0.001, now + 0.04);
    osc.connect(gain);
    gain.connect(ctx.destination);
    osc.start(now);
    osc.stop(now + 0.045);
    window.setTimeout(() => ctx.close().catch(() => undefined), 100);
  } catch {
    ctx.close().catch(() => undefined);
  }
}
