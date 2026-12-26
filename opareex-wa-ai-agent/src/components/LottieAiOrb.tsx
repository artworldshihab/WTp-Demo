import { useEffect, useRef } from 'react';
import lottie, { type AnimationItem } from 'lottie-web';

/**
 * Real Lottie vector animation (zero heavy GIF/video).
 * Lightweight inline JSON pulse rendered natively as crisp SVG.
 */
const AI_PULSE_LOTTIE = {
  v: '5.7.4',
  fr: 60,
  ip: 0,
  op: 120,
  w: 64,
  h: 64,
  nm: 'OpareexAiPulse',
  ddd: 0,
  assets: [],
  layers: [
    {
      ddd: 0,
      ind: 1,
      ty: 4,
      nm: 'RingPulse',
      sr: 1,
      ks: {
        o: {
          a: 1,
          k: [
            { t: 0, s: [90] },
            { t: 100, s: [0] },
            { t: 120, s: [0] },
          ],
        },
        r: { a: 0, k: 0 },
        p: { a: 0, k: [32, 32, 0] },
        a: { a: 0, k: [0, 0, 0] },
        s: {
          a: 1,
          k: [
            { t: 0, s: [35, 35, 100] },
            { t: 100, s: [100, 100, 100] },
            { t: 120, s: [100, 100, 100] },
          ],
        },
      },
      shapes: [
        {
          ty: 'el',
          p: { a: 0, k: [0, 0] },
          s: { a: 0, k: [52, 52] },
          nm: 'Ellipse',
        },
        {
          ty: 'st',
          c: { a: 0, k: [0.78, 1, 0.18, 1] },
          o: { a: 0, k: 100 },
          w: { a: 0, k: 3.5 },
          nm: 'Stroke',
        },
      ],
      ip: 0,
      op: 120,
      st: 0,
    },
    {
      ddd: 0,
      ind: 2,
      ty: 4,
      nm: 'CoreDot',
      sr: 1,
      ks: {
        o: { a: 0, k: 100 },
        r: { a: 0, k: 0 },
        p: { a: 0, k: [32, 32, 0] },
        a: { a: 0, k: [0, 0, 0] },
        s: {
          a: 1,
          k: [
            { t: 0, s: [92, 92, 100] },
            { t: 60, s: [112, 112, 100] },
            { t: 120, s: [92, 92, 100] },
          ],
        },
      },
      shapes: [
        { ty: 'el', p: { a: 0, k: [0, 0] }, s: { a: 0, k: [18, 18] }, nm: 'Core' },
        { ty: 'fl', c: { a: 0, k: [0.78, 1, 0.18, 1] }, o: { a: 0, k: 100 }, nm: 'Fill' },
      ],
      ip: 0,
      op: 120,
      st: 0,
    },
  ],
};

export function LottieAiOrb({ size = 28 }: { size?: number }) {
  const ref = useRef<HTMLDivElement>(null);

  useEffect(() => {
    if (!ref.current) return;
    let anim: AnimationItem | null = null;
    try {
      anim = lottie.loadAnimation({
        container: ref.current,
        renderer: 'svg',
        loop: true,
        autoplay: true,
        animationData: AI_PULSE_LOTTIE,
      });
    } catch {
      // safe fallback
    }
    return () => {
      anim?.destroy();
    };
  }, []);

  return (
    <div
      ref={ref}
      aria-hidden="true"
      style={{ width: size, height: size }}
      className="gpu-layer shrink-0"
    />
  );
}
