set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/8 Installing Lenis, GSAP, SplitType, Barba.js, Anime.js, Motion & Lottie..."
npm install lenis gsap split-type @barba/core animejs motion lottie-web --legacy-peer-deps

echo "2/8 Adding defer perf script & crisp vector preview asset in public/..."
mkdir -p public
cat << 'OPX_EOF' > public/opx-perf.js
/* Deferred lightweight performance flag for 120Hz motion readiness */
(function () {
  document.documentElement.dataset.perf = '120fps-ready';
  document.documentElement.dataset.deferredScript = 'loaded';
})();
OPX_EOF

cat << 'OPX_EOF' > public/opx-showcase.svg
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 200" fill="none">
  <rect width="640" height="200" rx="24" fill="#0F1110"/>
  <rect x="1" y="1" width="638" height="198" rx="23" stroke="#C7FF2E" stroke-opacity="0.35"/>
  <circle cx="84" cy="100" r="38" fill="#C7FF2E" fill-opacity="0.14" stroke="#C7FF2E" stroke-width="2"/>
  <path d="M84 74L89.5 92.5L108 98L89.5 103.5L84 122L78.5 103.5L60 98L78.5 92.5L84 74Z" fill="#C7FF2E"/>
  <text x="148" y="88" fill="#F7F7F1" font-family="system-ui, sans-serif" font-size="24" font-weight="800">OPAREEX 120FPS ENGINE</text>
  <text x="148" y="118" fill="#C9D0D6" font-family="monospace" font-size="13">LENIS · GSAP · ANIME.JS · MOTION · SPLITTYPE · LOTTIE</text>
  <text x="148" y="142" fill="#C7FF2E" font-family="monospace" font-size="12">GPU TRANSLATE3D · CONTENT-VISIBILITY · LAZY ASYNC MEDIA</text>
</svg>
OPX_EOF

echo "3/8 Updating index.html with <script defer>..."
python3 - << 'PY_EOF'
with open("index.html", "r", encoding="utf-8") as f:
    html = f.read()

if "/opx-perf.js" not in html:
    html = html.replace(
        "</head>",
        '    <script defer src="/opx-perf.js"></script>\n  </head>',
        1,
    )
    with open("index.html", "w", encoding="utf-8") as f:
        f.write(html)
print("index.html updated with defer script.")
PY_EOF

echo "4/8 Creating 120fps Motion Stack hooks (Lenis + GSAP + ScrollTrigger + SplitType + Anime.js + Barba bridge)..."
cat << 'OPX_EOF' > src/utils/barbaBridge.ts
import barba from '@barba/core';

/**
 * Barba.js bridge for static/multi-page shells.
 * Inside this React SPA, Motion <AnimatePresence> performs refresh-free view
 * transitions safely without conflicting with React's Virtual DOM.
 */
export function initBarbaForStaticShell(): boolean {
  const wrapper = document.querySelector('[data-barba="wrapper"]');
  if (!wrapper) return false;
  try {
    barba.init({
      transitions: [
        {
          name: 'opx-fade-slide',
          leave(data) {
            data.current.container.style.transition =
              'opacity 0.25s cubic-bezier(0.16, 1, 0.3, 1), transform 0.25s cubic-bezier(0.16, 1, 0.3, 1)';
            data.current.container.style.opacity = '0';
            data.current.container.style.transform = 'translate3d(0, -10px, 0)';
            return new Promise((resolve) => window.setTimeout(resolve, 260));
          },
          enter(data) {
            data.next.container.style.opacity = '0';
            data.next.container.style.transform = 'translate3d(0, 12px, 0)';
            window.requestAnimationFrame(() => {
              data.next.container.style.transition =
                'opacity 0.35s cubic-bezier(0.16, 1, 0.3, 1), transform 0.35s cubic-bezier(0.16, 1, 0.3, 1)';
              data.next.container.style.opacity = '1';
              data.next.container.style.transform = 'translate3d(0, 0, 0)';
            });
          },
        },
      ],
    });
    return true;
  } catch {
    return false;
  }
}

export { barba };
OPX_EOF

cat << 'OPX_EOF' > src/hooks/useMotionStack.ts
import { useEffect } from 'react';
import Lenis from 'lenis';
import gsap from 'gsap';
import { ScrollTrigger } from 'gsap/ScrollTrigger';
import SplitType from 'split-type';
import { animate, stagger } from 'animejs';

gsap.registerPlugin(ScrollTrigger);

/**
 * Unified 120fps motion stack:
 * - Lenis momentum smooth scrolling synced to GSAP ticker (single rAF loop!)
 * - GSAP + ScrollTrigger hardware-accelerated reveals
 * - SplitType headline reveal (uses safe 'words' mode for Bengali/Arabic/CJK!)
 * - Anime.js staggered micro-chip entrance
 */
export function useMotionStack(activeTab: string) {
  // 1) Global Lenis synced to GSAP ticker (single rAF loop — 120Hz crisp!)
  useEffect(() => {
    const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    if (reduced) return;

    const lenis = new Lenis({
      duration: 1.05,
      easing: (t: number) => Math.min(1, 1.001 - Math.pow(2, -10 * t)),
      smoothWheel: true,
      touchMultiplier: 1.15,
    });

    lenis.on('scroll', ScrollTrigger.update);

    const tickerFn = (time: number) => {
      lenis.raf(time * 1000);
    };
    gsap.ticker.add(tickerFn);
    gsap.ticker.lagSmoothing(0);

    return () => {
      gsap.ticker.remove(tickerFn);
      lenis.destroy();
    };
  }, []);

  // 2) Per-tab GSAP ScrollTrigger + SplitType + Anime.js choreography
  useEffect(() => {
    const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    if (reduced) return;

    const splitInstances: SplitType[] = [];
    const ctx = gsap.context(() => {
      // GSAP ScrollTrigger hardware-accelerated reveals
      const cards = gsap.utils.toArray<HTMLElement>('[data-gsap-card], [data-reveal]');
      cards.forEach((el, idx) => {
        gsap.fromTo(
          el,
          { y: 18, opacity: 0 },
          {
            y: 0,
            opacity: 1,
            duration: 0.58,
            delay: Math.min(idx % 6, 5) * 0.04,
            ease: 'expo.out',
            clearProps: 'transform',
            scrollTrigger: {
              trigger: el,
              start: 'top 92%',
              once: true,
            },
          }
        );
      });

      // SplitType headline reveal (safe word splitting preserves Bengali/Arabic shaping!)
      const titles = document.querySelectorAll<HTMLElement>('[data-split-title]');
      titles.forEach((heading) => {
        const text = heading.textContent || '';
        const hasComplexScript = /[\u0980-\u09FF\u0900-\u097F\u0600-\u06FF\u4E00-\u9FFF\u3040-\u30FF]/.test(text);
        try {
          const split = new SplitType(heading, {
            types: hasComplexScript ? 'words' : 'words,chars',
          });
          splitInstances.push(split);
          const targets = hasComplexScript ? split.words : split.chars;
          if (targets && targets.length > 0) {
            gsap.from(targets, {
              y: 16,
              opacity: 0,
              duration: 0.6,
              stagger: hasComplexScript ? 0.035 : 0.012,
              ease: 'expo.out',
              clearProps: 'transform,opacity',
            });
          }
        } catch {
          // Graceful fallback if text node is complex
        }
      });
    });

    // Anime.js staggered chip/pill wave
    try {
      const chips = document.querySelectorAll('[data-anime-chip]');
      if (chips.length > 0) {
        animate(chips, {
          translateY: [10, 0],
          opacity: [0, 1],
          duration: 560,
          delay: stagger(45),
          ease: 'outExpo',
        });
      }
    } catch {
      // Safe fallback
    }

    ScrollTrigger.refresh();

    return () => {
      ctx.revert();
      splitInstances.forEach((s) => {
        try { s.revert(); } catch { /* ignore */ }
      });
    };
  }, [activeTab]);
}
OPX_EOF

echo "5/8 Creating Lottie Vector Pulse, SmartImage (AVIF/WebP lazy async), Kokonut Command Palette & Particle Button..."
cat << 'OPX_EOF' > src/components/LottieAiOrb.tsx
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
OPX_EOF

cat << 'OPX_EOF' > src/components/SmartImage.tsx
interface SmartImageProps {
  src: string;
  avifSrc?: string;
  webpSrc?: string;
  alt: string;
  className?: string;
  width?: number;
  height?: number;
}

/**
 * High-performance media component:
 * - Prefers AVIF -> WebP -> fallback
 * - Always sets loading="lazy" and decoding="async" for 120fps scrolling
 */
export function SmartImage({
  src,
  avifSrc,
  webpSrc,
  alt,
  className = '',
  width,
  height,
}: SmartImageProps) {
  return (
    <picture>
      {avifSrc && <source srcSet={avifSrc} type="image/avif" />}
      {webpSrc && <source srcSet={webpSrc} type="image/webp" />}
      <img
        src={src}
        alt={alt}
        width={width}
        height={height}
        loading="lazy"
        decoding="async"
        className={className}
      />
    </picture>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/KokonutActions.tsx
import { useEffect, useState, type ReactNode } from 'react';
import { AnimatePresence, motion } from 'motion/react';
import {
  Bot,
  BookOpen,
  CalendarCheck,
  CheckSquare,
  Globe,
  Inbox,
  LayoutDashboard,
  PieChart,
  Printer,
  Search,
  ShoppingBag,
  Sparkles,
  User,
} from 'lucide-react';
import type { ViewTab } from '../types';

/**
 * Kokonut UI-inspired Particle Burst Button using motion/react springs.
 */
export function ParticleButton({
  children,
  onClick,
  className = '',
}: {
  children: ReactNode;
  onClick?: () => void;
  className?: string;
}) {
  const [burstId, setBurstId] = useState(0);

  const handleClick = () => {
    setBurstId((n) => n + 1);
    onClick?.();
  };

  return (
    <div className="relative inline-flex">
      <motion.button
        whileHover={{ scale: 1.03, y: -2 }}
        whileTap={{ scale: 0.96 }}
        transition={{ type: 'spring', stiffness: 420, damping: 24 }}
        onClick={handleClick}
        className={`btn-liquid gpu-layer ${className}`}
      >
        {children}
      </motion.button>
      <AnimatePresence>
        {burstId > 0 && (
          <div key={burstId} className="pointer-events-none absolute inset-0 flex items-center justify-center">
            {Array.from({ length: 8 }).map((_, i) => {
              const angle = (i / 8) * Math.PI * 2;
              const dist = 36 + (i % 2) * 14;
              return (
                <motion.span
                  key={i}
                  initial={{ x: 0, y: 0, opacity: 1, scale: 1 }}
                  animate={{
                    x: Math.cos(angle) * dist,
                    y: Math.sin(angle) * dist,
                    opacity: 0,
                    scale: 0.2,
                  }}
                  exit={{ opacity: 0 }}
                  transition={{ duration: 0.55, ease: [0.16, 1, 0.3, 1] }}
                  className="absolute h-2 w-2 rounded-full"
                  style={{ backgroundColor: 'var(--accent)' }}
                />
              );
            })}
          </div>
        )}
      </AnimatePresence>
    </div>
  );
}

/**
 * Kokonut UI-inspired Ctrl+K / ⌘+K Action Search Command Palette.
 */
export function CommandPalette({
  open,
  onClose,
  onNavigate,
  onOpenPrinter,
}: {
  open: boolean;
  onClose: () => void;
  onNavigate: (tab: ViewTab) => void;
  onOpenPrinter: () => void;
}) {
  const [query, setQuery] = useState('');

  useEffect(() => {
    if (!open) setQuery('');
  }, [open]);

  const actions = [
    { id: 'landing', label: 'Overview / Landing Page', hint: 'Home', icon: Sparkles, run: () => onNavigate('landing') },
    { id: 'dashboard', label: 'Owner Dashboard', hint: 'KPIs', icon: LayoutDashboard, run: () => onNavigate('dashboard') },
    { id: 'clients', label: 'Clients & 100K Hisab Ledger', hint: 'Accounting', icon: BookOpen, run: () => onNavigate('clients') },
    { id: 'tasks', label: 'Tasks & Team Board', hint: 'Work', icon: CheckSquare, run: () => onNavigate('tasks') },
    { id: 'inbox', label: 'Inbox / CRM Chats', hint: 'WhatsApp', icon: Inbox, run: () => onNavigate('inbox') },
    { id: 'booking', label: 'Bookings & Reminders', hint: 'Slots', icon: CalendarCheck, run: () => onNavigate('booking') },
    { id: 'orders', label: 'Numbered Orders', hint: 'Sales', icon: ShoppingBag, run: () => onNavigate('orders') },
    { id: 'agent', label: 'AI Setup & Auto-Detect API', hint: 'Models', icon: Bot, run: () => onNavigate('agent') },
    { id: 'website', label: 'Public Booking & QR Menu', hint: 'Store', icon: Globe, run: () => onNavigate('website') },
    { id: 'reports', label: 'Reports & Bklit Charts', hint: 'Analytics', icon: PieChart, run: () => onNavigate('reports') },
    { id: 'printer', label: 'Open OPX-T90X Thermal Printer', hint: 'POS', icon: Printer, run: onOpenPrinter },
    { id: 'auth', label: 'Login / Register Account', hint: 'Auth', icon: User, run: () => onNavigate('auth') },
  ];

  const q = query.trim().toLowerCase();
  const filtered = actions.filter(
    (a) => !q || a.label.toLowerCase().includes(q) || a.hint.toLowerCase().includes(q)
  );

  return (
    <AnimatePresence>
      {open && (
        <motion.div
          data-lenis-prevent
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          exit={{ opacity: 0 }}
          transition={{ duration: 0.18 }}
          className="fixed inset-0 z-[95] flex items-start justify-center bg-black/60 p-4 pt-[14vh] backdrop-blur-sm"
          onClick={onClose}
        >
          <motion.div
            initial={{ opacity: 0, scale: 0.94, y: -12 }}
            animate={{ opacity: 1, scale: 1, y: 0 }}
            exit={{ opacity: 0, scale: 0.95, y: -8 }}
            transition={{ duration: 0.24, ease: [0.16, 1, 0.3, 1] }}
            onClick={(e) => e.stopPropagation()}
            className="glass-card w-full max-w-lg overflow-hidden rounded-2xl shadow-2xl"
          >
            <div className="flex items-center gap-2.5 border-b px-4 py-3" style={{ borderColor: 'var(--border)' }}>
              <Search className="h-4 w-4 shrink-0" style={{ color: 'var(--accent)' }} />
              <input
                autoFocus
                value={query}
                onChange={(e) => setQuery(e.target.value)}
                placeholder="Jump to any screen or action (ESC to close)..."
                className="w-full bg-transparent text-sm outline-none"
                style={{ color: 'var(--text)' }}
              />
              <kbd className="rounded border px-1.5 py-0.5 font-mono text-[10px]" style={{ borderColor: 'var(--border)', color: 'var(--subtle)' }}>
                ESC
              </kbd>
            </div>
            <div className="max-h-72 space-y-0.5 overflow-y-auto p-2">
              {filtered.map((a) => {
                const Icon = a.icon;
                return (
                  <button
                    key={a.id}
                    onClick={() => {
                      a.run();
                      onClose();
                    }}
                    className="flex w-full items-center justify-between rounded-xl px-3 py-2.5 text-left text-xs font-semibold transition hover:bg-white/[0.07]"
                    style={{ color: 'var(--text)' }}
                  >
                    <span className="flex items-center gap-2.5">
                      <Icon className="h-4 w-4" style={{ color: 'var(--accent)' }} />
                      {a.label}
                    </span>
                    <span className="rounded-md px-1.5 py-0.5 text-[10px]" style={{ backgroundColor: 'color-mix(in srgb, var(--accent) 14%, transparent)', color: 'var(--accent)' }}>
                      {a.hint}
                    </span>
                  </button>
                );
              })}
            </div>
          </motion.div>
        </motion.div>
      )}
    </AnimatePresence>
  );
}
OPX_EOF

echo "6/8 Creating Bklit UI-inspired Animated Charts (src/components/BklitAnalyticsCharts.tsx)..."
cat << 'OPX_EOF' > src/components/BklitAnalyticsCharts.tsx
import { useState } from 'react';
import { motion } from 'motion/react';

const AREA_SERIES = [
  { day: 'Sat', revenue: 11200, aiReplies: 180 },
  { day: 'Sun', revenue: 14800, aiReplies: 235 },
  { day: 'Mon', revenue: 13400, aiReplies: 210 },
  { day: 'Tue', revenue: 19600, aiReplies: 310 },
  { day: 'Wed', revenue: 17900, aiReplies: 280 },
  { day: 'Thu', revenue: 24500, aiReplies: 390 },
  { day: 'Fri', revenue: 28200, aiReplies: 445 },
];

/**
 * Bklit UI-inspired animated Area Chart + Radial Ring built with motion/react + SVG.
 */
export function BklitAnalyticsCharts({ confirmRate = 78 }: { confirmRate?: number }) {
  const [hoverIdx, setHoverIdx] = useState<number>(AREA_SERIES.length - 1);

  const W = 520;
  const H = 180;
  const PAD = 24;
  const maxVal = 32000;

  const points = AREA_SERIES.map((d, i) => {
    const x = PAD + (i / (AREA_SERIES.length - 1)) * (W - PAD * 2);
    const y = H - PAD - (d.revenue / maxVal) * (H - PAD * 2);
    return { ...d, x, y };
  });

  const linePath = points
    .map((p, i) => {
      if (i === 0) return `M ${p.x} ${p.y}`;
      const prev = points[i - 1];
      const cx = (prev.x + p.x) / 2;
      return `C ${cx} ${prev.y}, ${cx} ${p.y}, ${p.x} ${p.y}`;
    })
    .join(' ');

  const areaPath = `${linePath} L ${points[points.length - 1].x} ${H - PAD} L ${points[0].x} ${H - PAD} Z`;
  const active = points[hoverIdx] ?? points[0];

  const r = 48;
  const circ = 2 * Math.PI * r;
  const clamped = Math.min(100, Math.max(0, confirmRate));

  return (
    <div className="mt-6 grid gap-5 lg:grid-cols-12">
      {/* Animated Gradient Area Chart */}
      <div className="glass-card gpu-layer rounded-2xl p-5 lg:col-span-8">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <div>
            <p className="text-[11px] font-bold uppercase tracking-widest" style={{ color: 'var(--accent)' }}>
              Bklit-Style Live Area Chart
            </p>
            <h3 className="text-base font-extrabold" style={{ color: 'var(--text)' }}>
              Weekly Revenue &amp; AI Reply Trend
            </h3>
          </div>
          <div className="rounded-xl border px-3 py-1.5 text-right text-xs" style={{ borderColor: 'var(--border)', backgroundColor: 'var(--surface)' }}>
            <span className="font-mono font-bold" style={{ color: 'var(--accent)' }}>
              {active.day}: ৳{active.revenue.toLocaleString('en-US')}
            </span>
            <p className="text-[10px]" style={{ color: 'var(--subtle)' }}>
              {active.aiReplies} AI replies
            </p>
          </div>
        </div>

        <svg viewBox={`0 0 ${W} ${H}`} className="mt-4 h-48 w-full overflow-visible">
          <defs>
            <linearGradient id="bklitAreaGrad" x1="0" y1="0" x2="0" y2="1">
              <stop offset="0%" stopColor="var(--accent)" stopOpacity="0.38" />
              <stop offset="100%" stopColor="var(--accent)" stopOpacity="0" />
            </linearGradient>
          </defs>

          {/* Subtle horizontal gridlines */}
          {[0.25, 0.5, 0.75, 1].map((g) => (
            <line
              key={g}
              x1={PAD}
              x2={W - PAD}
              y1={H - PAD - g * (H - PAD * 2)}
              y2={H - PAD - g * (H - PAD * 2)}
              stroke="var(--border)"
              strokeDasharray="4 4"
            />
          ))}

          {/* Crosshair guide */}
          <line
            x1={active.x}
            x2={active.x}
            y1={PAD}
            y2={H - PAD}
            stroke="var(--accent)"
            strokeOpacity="0.45"
            strokeDasharray="3 3"
          />

          <motion.path
            d={areaPath}
            fill="url(#bklitAreaGrad)"
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            transition={{ duration: 0.9, ease: [0.16, 1, 0.3, 1] }}
          />
          <motion.path
            d={linePath}
            fill="none"
            stroke="var(--accent)"
            strokeWidth="2.8"
            strokeLinecap="round"
            initial={{ pathLength: 0 }}
            animate={{ pathLength: 1 }}
            transition={{ duration: 1.1, ease: [0.16, 1, 0.3, 1] }}
          />

          {points.map((p, idx) => (
            <g
              key={p.day}
              onMouseEnter={() => setHoverIdx(idx)}
              onClick={() => setHoverIdx(idx)}
              className="cursor-pointer"
            >
              <circle cx={p.x} cy={p.y} r="14" fill="transparent" />
              <circle
                cx={p.x}
                cy={p.y}
                r={hoverIdx === idx ? 5.5 : 3.5}
                fill={hoverIdx === idx ? 'var(--accent)' : 'var(--bg)'}
                stroke="var(--accent)"
                strokeWidth="2"
              />
              <text
                x={p.x}
                y={H - 5}
                textAnchor="middle"
                fontSize="10"
                fill="var(--subtle)"
                fontWeight="700"
              >
                {p.day}
              </text>
            </g>
          ))}
        </svg>
      </div>

      {/* Animated Radial Gauge */}
      <div className="glass-card gpu-layer flex flex-col items-center justify-center rounded-2xl p-5 text-center lg:col-span-4">
        <p className="text-[11px] font-bold uppercase tracking-widest" style={{ color: 'var(--accent)' }}>
          Confirmation Efficiency
        </p>
        <div className="relative mt-3 flex h-36 w-36 items-center justify-center">
          <svg viewBox="0 0 120 120" className="h-full w-full -rotate-90">
            <circle cx="60" cy="60" r={r} fill="none" stroke="var(--border)" strokeWidth="10" />
            <motion.circle
              cx="60"
              cy="60"
              r={r}
              fill="none"
              stroke="var(--accent)"
              strokeWidth="10"
              strokeLinecap="round"
              strokeDasharray={circ}
              initial={{ strokeDashoffset: circ }}
              animate={{ strokeDashoffset: circ * (1 - clamped / 100) }}
              transition={{ duration: 1.15, ease: [0.16, 1, 0.3, 1] }}
            />
          </svg>
          <div className="absolute text-center">
            <p className="text-3xl font-extrabold tabular-nums" style={{ color: 'var(--text)' }}>
              {clamped}%
            </p>
            <p className="text-[10px]" style={{ color: 'var(--subtle)' }}>Auto-Booked</p>
          </div>
        </div>
        <p className="mt-2 text-xs" style={{ color: 'var(--muted)' }}>
          Driven by 24/7 AI slot buttons &amp; bKash reminders.
        </p>
      </div>
    </div>
  );
}
OPX_EOF

echo "7/8 Adding CSS 120fps optimizations (will-change, translate3d, cubic-bezier, content-visibility)..."
python3 - << 'PY_EOF'
with open("src/index.css", "r", encoding="utf-8") as f:
    css = f.read()

marker = "/* === 120FPS HARDWARE OPTIMIZATIONS === */"
if marker not in css:
    css += """

/* === 120FPS HARDWARE OPTIMIZATIONS === */
.gpu-layer {
  will-change: transform;
  transform: translate3d(0, 0, 0);
  backface-visibility: hidden;
}

.cv-auto {
  content-visibility: auto;
  contain-intrinsic-size: auto 420px;
}

* {
  --ease-premium: cubic-bezier(0.16, 1, 0.3, 1);
}
.glass-card,
.btn-liquid,
.btn-glass-pro,
.animate-view-enter {
  transition-timing-function: cubic-bezier(0.16, 1, 0.3, 1);
}
"""
    with open("src/index.css", "w", encoding="utf-8") as f:
        f.write(css)
print("120fps CSS optimizations added.")
PY_EOF

echo "8/8 Wiring useMotionStack, AnimatePresence, LottieAiOrb, SmartImage, BklitCharts & Ctrl+K Palette..."
python3 - << 'PY_EOF'
# 1. Wire ReportsView with BklitAnalyticsCharts
with open("src/components/ReportsView.tsx", "r", encoding="utf-8") as f:
    rv = f.read()
if "BklitAnalyticsCharts" not in rv:
    rv = rv.replace(
        "import { formatBDT } from '../data/seed';",
        "import { formatBDT } from '../data/seed';\nimport { BklitAnalyticsCharts } from './BklitAnalyticsCharts';",
        1,
    )
    rv = rv.replace(
        "{/* Booking Status Distribution */}",
        "<BklitAnalyticsCharts confirmRate={Math.round((bookings.filter((b) => b.status === 'Confirmed' || b.status === 'Done').length / Math.max(1, bookings.length)) * 100)} />\n\n      {/* Booking Status Distribution */}",
        1,
    )
    with open("src/components/ReportsView.tsx", "w", encoding="utf-8") as f:
        f.write(rv)

# 2. Wire LandingView with data-split-title, data-anime-chip, LottieAiOrb, SmartImage, cv-auto
with open("src/components/LandingView.tsx", "r", encoding="utf-8") as f:
    lv = f.read()
if "LottieAiOrb" not in lv:
    lv = lv.replace(
        "import { BrandLogo } from './BrandLogo';",
        "import { BrandLogo } from './BrandLogo';\nimport { LottieAiOrb } from './LottieAiOrb';\nimport { SmartImage } from './SmartImage';\nimport { ParticleButton } from './KokonutActions';",
        1,
    )
    lv = lv.replace(
        '<h1 className="mt-5',
        '<h1 data-split-title className="gpu-layer mt-5',
        1,
    )
    lv = lv.replace(
        '<section className="relative border-y',
        '<section className="cv-auto relative border-y',
        1,
    )
    lv = lv.replace(
        '<section className="border-y border-[#C9D0D6]/12 bg-[#F7F7F1]/[0.015]',
        '<section className="cv-auto border-y border-[#C9D0D6]/12 bg-[#F7F7F1]/[0.015]',
        1,
    )
    lv = lv.replace(
        "{t.heroBadge}",
        "<LottieAiOrb size={20} /> {t.heroBadge}",
        1,
    )
    # Add SmartImage showcase badge right before </footer>
    lv = lv.replace(
        "</footer>",
        """  <div className="mx-auto max-w-2xl px-4 pb-8 pt-2">
          <SmartImage
            src="/opx-showcase.svg"
            alt="Opareex 120fps Motion Engine Showcase"
            width={640}
            height={200}
            className="mx-auto w-full rounded-2xl opacity-90 shadow-lg"
          />
        </div>
      </footer>""",
        1,
    )
    # Add data-anime-chip attribute on feature tags / buttons
    lv = lv.replace(
        'className="btn-liquid group inline-flex w-full',
        'data-anime-chip className="btn-liquid group inline-flex w-full',
        1,
    )
    with open("src/components/LandingView.tsx", "w", encoding="utf-8") as f:
        f.write(lv)

# 3. Wire App.tsx with useMotionStack + Motion AnimatePresence + Ctrl+K CommandPalette
with open("src/App.tsx", "r", encoding="utf-8") as f:
    app = f.read()

if "useMotionStack" not in app:
    app = app.replace(
        "import { useRevealOnScroll, useScrollProgress } from './hooks/useSmoothMotion';",
        "import { AnimatePresence, motion } from 'motion/react';\nimport { useRevealOnScroll, useScrollProgress } from './hooks/useSmoothMotion';\nimport { useMotionStack } from './hooks/useMotionStack';\nimport { CommandPalette } from './components/KokonutActions';",
        1,
    )
    app = app.replace(
        "const [sidebarCollapsed, setSidebarCollapsed] = useState(false);",
        "const [sidebarCollapsed, setSidebarCollapsed] = useState(false);\n  const [cmdOpen, setCmdOpen] = useState(false);",
        1,
    )
    app = app.replace(
        "useRevealOnScroll(activeTab);",
        """useRevealOnScroll(activeTab);
  useMotionStack(activeTab);

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if ((e.metaKey || e.ctrlKey) && e.key.toLowerCase() === 'k') {
        e.preventDefault();
        setCmdOpen((v) => !v);
      } else if (e.key === 'Escape') {
        setCmdOpen(false);
      }
    };
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  }, []);""",
        1,
    )
    # Upgrade <main key={activeTab}> with Motion AnimatePresence GPU view transition
    app = app.replace(
        '<main key={activeTab} className="animate-view-enter pb-28 lg:pb-14">',
        """<main className="pb-28 lg:pb-14">
            <AnimatePresence mode="wait">
              <motion.div
                key={activeTab}
                initial={{ opacity: 0, y: 12 }}
                animate={{ opacity: 1, y: 0 }}
                exit={{ opacity: 0, y: -8 }}
                transition={{ duration: 0.28, ease: [0.16, 1, 0.3, 1] }}
                className="gpu-layer"
              >""",
        1,
    )
    app = app.replace(
        "          </main>",
        """              </motion.div>
            </AnimatePresence>
          </main>""",
        1,
    )
    app = app.replace(
        "<ToastContainer toasts={toasts} onDismiss={dismissToast} />",
        """<CommandPalette
        open={cmdOpen}
        onClose={() => setCmdOpen(false)}
        onNavigate={navigate}
        onOpenPrinter={openSamplePrinter}
      />
      <ToastContainer toasts={toasts} onDismiss={dismissToast} />""",
        1,
    )
    with open("src/App.tsx", "w", encoding="utf-8") as f:
        f.write(app)

print("Full 120fps stack wired cleanly!")
PY_EOF

echo "Running strict TypeScript check + Production Vite build..."
npx tsc --noEmit
npm run build

echo "ALL 120FPS LIBRARIES, CSS, JS & MEDIA OPTIMIZATIONS INSTALLED & BUILT CLEANLY!"
echo "Push to Vercel:"
echo "  cd /workspaces/WTp-Demo && git add . && git commit -m 'add 120fps stack: lenis gsap splittype animejs motion lottie kokonut bklit' && git push"
