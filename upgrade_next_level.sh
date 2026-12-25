set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/5 Building pure-CSS + SVG animated BrandLogo..."
cat << 'OPX_EOF' > src/components/BrandLogo.tsx
interface BrandLogoProps {
  compact?: boolean;
  showWordmark?: boolean;
}

/**
 * Custom code-crafted animated Opareex WhatsApp AI logo mark.
 * Pure SVG + CSS keyframes — zero external image assets.
 */
export function BrandLogo({ compact = false, showWordmark = true }: BrandLogoProps) {
  return (
    <div className="logo-root inline-flex items-center gap-2.5 select-none">
      {/* Rotating conic-gradient Acid Lime & Ivory frame */}
      <div className={`logo-ring ${compact ? 'h-8 w-8 rounded-[10px]' : 'h-10 w-10 rounded-[13px]'}`}>
        <div
          className={`logo-core relative flex h-full w-full items-center justify-center overflow-hidden bg-[#0A0A0A] ${
            compact ? 'rounded-[8.5px]' : 'rounded-[11.5px]'
          }`}
        >
          {/* Subtle internal radial glow */}
          <div
            className="logo-aura pointer-events-none absolute inset-0"
            style={{
              background:
                'radial-gradient(circle at 50% 45%, rgba(199,255,46,0.38) 0%, rgba(199,255,46,0.06) 55%, transparent 78%)',
            }}
          />

          {/* Custom animated vector WhatsApp Bubble + AI Neural Spark */}
          <svg
            viewBox="0 0 36 36"
            className={`relative z-10 ${compact ? 'h-5 w-5' : 'h-6 w-6'}`}
            fill="none"
          >
            {/* Outer orbiting dashed ring */}
            <circle
              cx="18"
              cy="18"
              r="14"
              stroke="#C7FF2E"
              strokeOpacity="0.45"
              strokeWidth="1.2"
              strokeDasharray="4 4"
              className="logo-orbit"
              style={{ transformOrigin: '18px 18px' }}
            />

            {/* Precision WhatsApp-inspired geometric speech bubble */}
            <path
              d="M18 6.5C11.65 6.5 6.5 11.42 6.5 17.5C6.5 19.62 7.13 21.6 8.22 23.28L6.8 29L12.78 27.62C14.36 28.39 16.13 28.82 18 28.82C24.35 28.82 29.5 23.9 29.5 17.82C29.5 11.74 24.35 6.5 18 6.5Z"
              stroke="#F7F7F1"
              strokeWidth="1.7"
              strokeLinejoin="round"
              fill="rgba(199,255,46,0.10)"
              className="logo-bubble"
            />

            {/* Animated AI 4-point neural spark inside bubble */}
            <path
              d="M18 11.2L19.55 15.85L24.2 17.4L19.55 18.95L18 23.6L16.45 18.95L11.8 17.4L16.45 15.85L18 11.2Z"
              fill="#C7FF2E"
              className="logo-spark"
              style={{ transformOrigin: '18px 17.4px' }}
            />

            {/* Tiny satellite neural node */}
            <circle cx="24.2" cy="11.2" r="1.4" fill="#F7F7F1" className="logo-node" />
          </svg>
        </div>

        {/* Live radar pulse dot */}
        <span className="absolute -right-0.5 -top-0.5 z-20 flex h-2.5 w-2.5">
          <span className="live-ping absolute inline-flex h-full w-full rounded-full bg-[#C7FF2E]" />
          <span className="relative inline-flex h-2.5 w-2.5 rounded-full border border-[#0A0A0A] bg-[#C7FF2E]" />
        </span>
      </div>

      {showWordmark && (
        <div className="hidden xl:block">
          <div className="flex items-center gap-1.5">
            <span className="text-aurora-fast text-[15px] font-extrabold leading-none tracking-tight">
              Opareex
            </span>
            <span className="rounded-md border border-[#C7FF2E]/40 bg-[#C7FF2E]/12 px-1.5 py-0.5 text-[9px] font-extrabold uppercase tracking-wider text-[#C7FF2E]">
              AI
            </span>
          </div>
          <p className="mt-1 text-[10.5px] font-medium leading-none tracking-wide text-[#C9D0D6]/85">
            WhatsApp Utility • <span className="text-[#C7FF2E]">24/7</span>
          </p>
        </div>
      )}
    </div>
  );
}
OPX_EOF

echo "2/5 Upgrading src/components/LuxuryBackground.tsx with silky CSS motion (visible at z-0)..."
cat << 'OPX_EOF' > src/components/LuxuryBackground.tsx
/**
 * Living architectural background matching exact palette:
 * #0A0A0A (Obsidian), #C7FF2E (Acid Lime), #F7F7F1 (Ivory),
 * #C9D0D6 (Mist Silver), #6F7780 (Slate Steel).
 * Always rendered at z-0 (never -z-10) so liquid glass visibly refracts it.
 */
export function LuxuryBackground() {
  return (
    <div
      aria-hidden="true"
      className="pointer-events-none fixed inset-0 z-0 overflow-hidden bg-[#0A0A0A]"
    >
      {/* Drifting Acid Lime & Silver luminous ambient orbs */}
      <div
        className="bg-orb-1 absolute -left-[12%] -top-[14%] h-[680px] w-[680px] rounded-full"
        style={{
          background:
            'radial-gradient(circle, rgba(199,255,46,0.24) 0%, rgba(199,255,46,0.07) 40%, transparent 72%)',
        }}
      />
      <div
        className="bg-orb-2 absolute -right-[10%] top-[6%] h-[640px] w-[640px] rounded-full"
        style={{
          background:
            'radial-gradient(circle, rgba(201,208,214,0.22) 0%, rgba(111,119,128,0.08) 44%, transparent 74%)',
        }}
      />
      <div
        className="bg-orb-3 absolute bottom-[-18%] left-[22%] h-[620px] w-[820px] rounded-full"
        style={{
          background:
            'radial-gradient(circle, rgba(199,255,46,0.14) 0%, rgba(247,247,241,0.05) 42%, transparent 72%)',
        }}
      />
      <div
        className="bg-orb-4 absolute bottom-[4%] right-[-6%] h-[500px] w-[500px] rounded-full"
        style={{
          background:
            'radial-gradient(circle, rgba(111,119,128,0.28) 0%, rgba(111,119,128,0.06) 46%, transparent 74%)',
        }}
      />

      {/* Sweeping diagonal liquid light beams */}
      <div className="bg-light-beam-a absolute -inset-y-[20%] left-0 w-[34%]" />
      <div className="bg-light-beam-b absolute -inset-y-[20%] left-0 w-[24%]" />

      {/* Sculptural animated organic SVG ribbons + rotating halo rings */}
      <svg
        className="absolute inset-0 h-full w-full"
        viewBox="0 0 1440 900"
        fill="none"
        preserveAspectRatio="xMidYMid slice"
      >
        <defs>
          <linearGradient id="limeWave" x1="0%" y1="0%" x2="100%" y2="100%">
            <stop offset="0%" stopColor="#C7FF2E" stopOpacity="0.16" />
            <stop offset="48%" stopColor="#C9D0D6" stopOpacity="0.07" />
            <stop offset="100%" stopColor="#0A0A0A" stopOpacity="0" />
          </linearGradient>
          <linearGradient id="ivoryWave" x1="100%" y1="0%" x2="0%" y2="100%">
            <stop offset="0%" stopColor="#F7F7F1" stopOpacity="0.11" />
            <stop offset="55%" stopColor="#6F7780" stopOpacity="0.07" />
            <stop offset="100%" stopColor="#0A0A0A" stopOpacity="0" />
          </linearGradient>
        </defs>

        <g className="svg-float-a">
          <path
            d="M-80 260 C 260 40, 560 420, 860 220 C 1140 30, 1340 160, 1540 40 L 1540 620 C 1220 760, 960 500, 620 690 C 310 860, 60 640, -80 780 Z"
            fill="url(#limeWave)"
          />
          <path
            d="M-80 260 C 260 40, 560 420, 860 220 C 1140 30, 1340 160, 1540 40"
            stroke="#C7FF2E"
            strokeOpacity="0.34"
            strokeWidth="1.4"
            strokeDasharray="16 10"
            className="svg-dash-flow"
          />
        </g>

        <g className="svg-float-b">
          <path
            d="M-120 620 C 180 480, 440 760, 760 560 C 1060 370, 1280 510, 1560 350 L 1560 980 L -120 980 Z"
            fill="url(#ivoryWave)"
          />
          <path
            d="M-100 620 C 180 480, 440 760, 760 560 C 1060 370, 1280 510, 1560 350"
            stroke="#C9D0D6"
            strokeOpacity="0.26"
            strokeWidth="1.2"
            strokeDasharray="12 12"
            className="svg-dash-flow-reverse"
          />
        </g>

        <path
          d="M-60 430 C 280 240, 590 610, 910 380 C 1190 180, 1360 320, 1540 200"
          stroke="#F7F7F1"
          strokeOpacity="0.12"
          strokeWidth="1"
        />

        {/* Rotating corner orbital halo rings */}
        <circle
          cx="1240"
          cy="170"
          r="240"
          stroke="#C9D0D6"
          strokeOpacity="0.16"
          strokeWidth="1.1"
          strokeDasharray="8 10"
          className="svg-ring-cw"
          style={{ transformOrigin: '1240px 170px' }}
        />
        <circle
          cx="1240"
          cy="170"
          r="330"
          stroke="#C7FF2E"
          strokeOpacity="0.18"
          strokeWidth="1.2"
          strokeDasharray="14 14"
          className="svg-ring-ccw"
          style={{ transformOrigin: '1240px 170px' }}
        />
      </svg>

      {/* Gently pulsing architectural grid */}
      <div
        className="bg-grid-pulse absolute inset-0"
        style={{
          backgroundImage:
            'linear-gradient(to right, rgba(201,208,214,0.075) 1px, transparent 1px), linear-gradient(to bottom, rgba(201,208,214,0.075) 1px, transparent 1px)',
          backgroundSize: '60px 60px',
          maskImage:
            'radial-gradient(ellipse 92% 85% at 50% 42%, rgba(0,0,0,0.92) 35%, transparent 100%)',
          WebkitMaskImage:
            'radial-gradient(ellipse 92% 85% at 50% 42%, rgba(0,0,0,0.92) 35%, transparent 100%)',
        }}
      />

      {/* Fine drifting frosted dot matrix */}
      <div
        className="bg-dots-drift absolute inset-0"
        style={{
          backgroundImage: 'radial-gradient(rgba(199,255,46,0.22) 1.1px, transparent 1.1px)',
          backgroundSize: '36px 36px',
          opacity: 0.25,
        }}
      />

      {/* Subtle dark vignette around edges for crisp typography */}
      <div
        className="absolute inset-0"
        style={{
          background:
            'radial-gradient(ellipse 88% 78% at 50% 45%, transparent 42%, rgba(10,10,10,0.62) 100%)',
        }}
      />
    </div>
  );
}
OPX_EOF

echo "3/5 Writing all-CSS next-level animations, buttons & logo styles in src/index.css..."
cat << 'OPX_EOF' > src/index.css
@tailwind base;
@tailwind components;
@tailwind utilities;

@property --holo-angle {
  syntax: '<angle>';
  initial-value: 0deg;
  inherits: false;
}

@layer base {
  html,
  body {
    background-color: #0a0a0a;
    color: #f7f7f1;
    font-family: 'Plus Jakarta Sans', 'Inter', 'Hind Siliguri', system-ui, sans-serif;
    overflow-x: hidden;
    scroll-behavior: smooth;
  }

  /* Tactile spring response on every interactive button across all 8 views */
  button:not(:disabled) {
    transition:
      transform 0.24s cubic-bezier(0.34, 1.56, 0.64, 1),
      background-color 0.24s ease,
      border-color 0.24s ease,
      box-shadow 0.28s ease,
      color 0.2s ease,
      opacity 0.2s ease;
  }
  button:not(:disabled):active {
    transform: scale(0.955);
  }
}

/* =========================================================
   KEYFRAMES (pure CSS — works immediately without rebuild quirks)
   ========================================================= */
@keyframes opxGradientFlow {
  0%, 100% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
}

@keyframes opxShimmerSweep {
  0% { transform: translateX(-160%) skewX(-22deg); }
  52%, 100% { transform: translateX(260%) skewX(-22deg); }
}

@keyframes opxSpin {
  to { transform: rotate(360deg); }
}

@keyframes opxSpinHolo {
  to { --holo-angle: 360deg; }
}

@keyframes opxFloatY {
  0%, 100% { transform: translate3d(0, 0, 0); }
  50% { transform: translate3d(0, -11px, 0); }
}

@keyframes opxFloatYAlt {
  0%, 100% { transform: translate3d(0, 0, 0) rotate(0deg); }
  50% { transform: translate3d(0, 9px, 0) rotate(1.4deg); }
}

@keyframes opxOrbDrift1 {
  0%, 100% { transform: translate3d(0, 0, 0) scale(1); }
  33% { transform: translate3d(95px, 65px, 0) scale(1.16); }
  66% { transform: translate3d(-55px, 95px, 0) scale(0.9); }
}

@keyframes opxOrbDrift2 {
  0%, 100% { transform: translate3d(0, 0, 0) scale(1); }
  33% { transform: translate3d(-90px, 75px, 0) scale(1.14); }
  66% { transform: translate3d(50px, -55px, 0) scale(0.92); }
}

@keyframes opxOrbDrift3 {
  0%, 100% { transform: translate3d(0, 0, 0) scale(0.96); }
  50% { transform: translate3d(110px, -70px, 0) scale(1.22); }
}

@keyframes opxOrbDrift4 {
  0%, 100% { transform: translate3d(0, 0, 0) scale(0.94); }
  50% { transform: translate3d(-85px, -80px, 0) scale(1.18); }
}

@keyframes opxBeamSweep {
  0% { transform: translateX(-140%) skewX(-24deg); opacity: 0; }
  25%, 75% { opacity: 0.7; }
  100% { transform: translateX(460%) skewX(-24deg); opacity: 0; }
}

@keyframes opxDashFlow {
  to { stroke-dashoffset: -104; }
}

@keyframes opxGridPulse {
  0%, 100% { opacity: 0.55; }
  50% { opacity: 0.95; }
}

@keyframes opxDotsDrift {
  0% { background-position: 0 0; }
  100% { background-position: 36px 36px; }
}

@keyframes opxViewEnter {
  0% { opacity: 0; transform: translate3d(0, 14px, 0) scale(0.99); filter: blur(5px); }
  100% { opacity: 1; transform: translate3d(0, 0, 0) scale(1); filter: blur(0); }
}

@keyframes opxCardIn {
  0% { opacity: 0; transform: translate3d(0, 16px, 0) scale(0.985); }
  100% { opacity: 1; transform: translate3d(0, 0, 0) scale(1); }
}

@keyframes opxSlideInRight {
  0% { opacity: 0; transform: translate3d(26px, 0, 0) scale(0.96); }
  100% { opacity: 1; transform: translate3d(0, 0, 0) scale(1); }
}

@keyframes opxPingSlow {
  0% { transform: scale(1); opacity: 0.85; }
  75%, 100% { transform: scale(2.4); opacity: 0; }
}

@keyframes opxScanline {
  0% { transform: translateY(-100%); opacity: 0; }
  18%, 82% { opacity: 0.65; }
  100% { transform: translateY(420px); opacity: 0; }
}

@keyframes opxSparkPulse {
  0%, 100% { transform: scale(1) rotate(0deg); filter: drop-shadow(0 0 4px rgba(199, 255, 46, 0.7)); }
  50% { transform: scale(1.16) rotate(90deg); filter: drop-shadow(0 0 10px rgba(199, 255, 46, 1)); }
}

@keyframes opxNodeBlink {
  0%, 100% { opacity: 0.35; transform: scale(0.85); }
  50% { opacity: 1; transform: scale(1.25); }
}

@keyframes opxBorderBreathe {
  0%, 100% { border-color: rgba(201, 208, 214, 0.18); box-shadow: inset 0 1px 0 0 rgba(247, 247, 241, 0.22), 0 22px 54px -24px rgba(0, 0, 0, 0.9); }
  50% { border-color: rgba(199, 255, 46, 0.28); box-shadow: inset 0 1px 0 0 rgba(247, 247, 241, 0.28), 0 26px 64px -24px rgba(0, 0, 0, 0.92), 0 0 28px -18px rgba(199, 255, 46, 0.28); }
}

@keyframes opxStripeMove {
  0% { background-position: 0 0; }
  100% { background-position: 32px 0; }
}

/* =========================================================
   BACKGROUND ANIMATION CLASSES
   ========================================================= */
.bg-orb-1 { animation: opxOrbDrift1 16s ease-in-out infinite; }
.bg-orb-2 { animation: opxOrbDrift2 20s ease-in-out infinite; }
.bg-orb-3 { animation: opxOrbDrift3 24s ease-in-out infinite; }
.bg-orb-4 { animation: opxOrbDrift4 18s ease-in-out infinite; }

.bg-light-beam-a {
  background: linear-gradient(90deg, transparent, rgba(199, 255, 46, 0.06), transparent);
  animation: opxBeamSweep 11s ease-in-out infinite;
}
.bg-light-beam-b {
  background: linear-gradient(90deg, transparent, rgba(247, 247, 241, 0.055), transparent);
  animation: opxBeamSweep 15s ease-in-out 4s infinite;
}

.svg-float-a { animation: opxFloatY 12s ease-in-out infinite; }
.svg-float-b { animation: opxFloatYAlt 14s ease-in-out infinite; }
.svg-dash-flow { animation: opxDashFlow 8s linear infinite; }
.svg-dash-flow-reverse { animation: opxDashFlow 10s linear infinite reverse; }
.svg-ring-cw { animation: opxSpin 26s linear infinite; }
.svg-ring-ccw { animation: opxSpin 38s linear infinite reverse; }
.bg-grid-pulse { animation: opxGridPulse 6s ease-in-out infinite; }
.bg-dots-drift { animation: opxDotsDrift 14s linear infinite; }

/* =========================================================
   NEXT-LEVEL ANIMATED LOGO
   ========================================================= */
.logo-ring {
  position: relative;
  padding: 1.8px;
  background: conic-gradient(
    from var(--holo-angle),
    #c7ff2e 0deg,
    #f7f7f1 95deg,
    #6f7780 185deg,
    rgba(10, 10, 10, 0.4) 260deg,
    #c7ff2e 360deg
  );
  animation: opxSpinHolo 4.2s linear infinite;
  box-shadow: 0 0 24px -6px rgba(199, 255, 46, 0.65);
  transition: transform 0.35s cubic-bezier(0.34, 1.56, 0.64, 1), box-shadow 0.35s ease;
}
.logo-root:hover .logo-ring {
  transform: scale(1.09) rotate(-4deg);
  box-shadow: 0 0 34px -2px rgba(199, 255, 46, 0.85);
}
.logo-aura { animation: opxGridPulse 2.8s ease-in-out infinite; }
.logo-orbit { animation: opxSpin 9s linear infinite; }
.logo-spark { animation: opxSparkPulse 3.2s ease-in-out infinite; }
.logo-node { animation: opxNodeBlink 1.8s ease-in-out infinite; }

.live-ping { animation: opxPingSlow 2.2s cubic-bezier(0, 0, 0.2, 1) infinite; }

/* =========================================================
   VIEW, CARD & ELEMENT ANIMATIONS
   ========================================================= */
.animate-view-enter { animation: opxViewEnter 0.45s cubic-bezier(0.16, 1, 0.3, 1) both; }
.animate-fade-in-up { animation: opxCardIn 0.55s cubic-bezier(0.16, 1, 0.3, 1) both; }
.animate-slide-in-right { animation: opxSlideInRight 0.36s cubic-bezier(0.16, 1, 0.3, 1) both; }
.animate-float { animation: opxFloatY 5s ease-in-out infinite; }
.animate-float-slow { animation: opxFloatY 7.5s ease-in-out infinite; }
.animate-float-reverse { animation: opxFloatYAlt 6.8s ease-in-out infinite; }
.animate-spin-slow { animation: opxSpin 16s linear infinite; }
.animate-spin-slower { animation: opxSpin 26s linear infinite reverse; }
.animate-scanline { animation: opxScanline 4.6s linear infinite; }
.animate-ping-slow { animation: opxPingSlow 2.2s cubic-bezier(0, 0, 0.2, 1) infinite; }

/* Liquid Glass Cards (subtle breathing rim + smooth entrance; sticky-safe!) */
.glass-card {
  background: linear-gradient(
    145deg,
    rgba(247, 247, 241, 0.085) 0%,
    rgba(201, 208, 214, 0.036) 45%,
    rgba(16, 18, 16, 0.58) 100%
  );
  backdrop-filter: blur(22px) saturate(160%);
  -webkit-backdrop-filter: blur(22px) saturate(160%);
  border: 1px solid rgba(201, 208, 214, 0.18);
  animation: opxBorderBreathe 6.5s ease-in-out infinite;
  transition: transform 0.34s cubic-bezier(0.34, 1.56, 0.64, 1), border-color 0.28s ease, box-shadow 0.32s ease;
}

.glass-card-hover {
  position: relative;
  overflow: hidden;
  animation: opxCardIn 0.55s cubic-bezier(0.16, 1, 0.3, 1) both, opxBorderBreathe 6.5s ease-in-out infinite;
}
.glass-card-hover::before {
  content: '';
  position: absolute;
  inset: 0;
  background: linear-gradient(
    115deg,
    transparent 18%,
    rgba(247, 247, 241, 0.14) 44%,
    rgba(199, 255, 46, 0.16) 52%,
    transparent 74%
  );
  transform: translateX(-150%) skewX(-20deg);
  transition: transform 0.72s cubic-bezier(0.16, 1, 0.3, 1);
  pointer-events: none;
}
.glass-card-hover:hover {
  transform: translateY(-6px) scale(1.015);
  border-color: rgba(199, 255, 46, 0.62);
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.34),
    0 30px 72px -20px rgba(0, 0, 0, 0.94),
    0 0 42px -12px rgba(199, 255, 46, 0.42);
}
.glass-card-hover:hover::before {
  transform: translateX(155%) skewX(-20deg);
}

/* Floating Glass Dock Navbar */
.liquid-dock {
  background: rgba(12, 13, 12, 0.72);
  backdrop-filter: blur(28px) saturate(175%);
  -webkit-backdrop-filter: blur(28px) saturate(175%);
  border: 1px solid rgba(201, 208, 214, 0.2);
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.24),
    0 18px 48px -20px rgba(0, 0, 0, 0.92),
    0 0 36px -22px rgba(199, 255, 46, 0.4);
}

/* Animated active nav tab sheen */
.nav-tab-active {
  position: relative;
  overflow: hidden;
  color: #0a0a0a;
  background: linear-gradient(125deg, #d6ff5a 0%, #c7ff2e 55%, #b2ed17 100%);
  background-size: 180% 180%;
  animation: opxGradientFlow 4s ease infinite;
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.78),
    0 8px 24px -6px rgba(199, 255, 46, 0.65);
}
.nav-tab-active::after {
  content: '';
  position: absolute;
  inset: 0;
  width: 45%;
  background: linear-gradient(90deg, transparent, rgba(247, 247, 241, 0.55), transparent);
  animation: opxShimmerSweep 4.2s ease-in-out infinite;
  pointer-events: none;
}

/* NEXT-LEVEL Primary Liquid Lime Button */
.btn-liquid {
  position: relative;
  overflow: hidden;
  color: #0a0a0a !important;
  background: linear-gradient(120deg, #e1ff85 0%, #c7ff2e 45%, #aeea0f 75%, #d6ff5a 100%);
  background-size: 240% 240%;
  animation: opxGradientFlow 3.8s ease infinite;
  border: 1px solid rgba(247, 247, 241, 0.45);
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.9),
    inset 0 -3px 8px 0 rgba(10, 10, 10, 0.16),
    0 14px 36px -10px rgba(199, 255, 46, 0.62);
}
.btn-liquid::after {
  content: '';
  position: absolute;
  top: -10%;
  left: 0;
  width: 46%;
  height: 120%;
  background: linear-gradient(90deg, transparent, rgba(247, 247, 241, 0.68), transparent);
  animation: opxShimmerSweep 3s ease-in-out infinite;
  pointer-events: none;
}
.btn-liquid:hover {
  transform: translateY(-3px) scale(1.03);
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 1),
    0 22px 50px -8px rgba(199, 255, 46, 0.85),
    0 0 32px -4px rgba(199, 255, 46, 0.55);
}

/* NEXT-LEVEL Secondary Glass Button with liquid hover trace */
.btn-glass-pro {
  position: relative;
  overflow: hidden;
  background: linear-gradient(135deg, rgba(247, 247, 241, 0.1), rgba(201, 208, 214, 0.04));
  backdrop-filter: blur(18px);
  -webkit-backdrop-filter: blur(18px);
  border: 1px solid rgba(201, 208, 214, 0.28);
  box-shadow: inset 0 1px 0 0 rgba(247, 247, 241, 0.24);
}
.btn-glass-pro::before {
  content: '';
  position: absolute;
  inset: 0;
  background: linear-gradient(105deg, transparent 25%, rgba(199, 255, 46, 0.22) 50%, transparent 75%);
  transform: translateX(-140%);
  transition: transform 0.6s cubic-bezier(0.16, 1, 0.3, 1);
  pointer-events: none;
}
.btn-glass-pro:hover {
  transform: translateY(-2px) scale(1.02);
  border-color: rgba(199, 255, 46, 0.65);
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.35),
    0 16px 38px -12px rgba(199, 255, 46, 0.35);
}
.btn-glass-pro:hover::before {
  transform: translateX(140%);
}

/* Automatic next-level hover glow on solid Acid Lime buttons across all views */
button.bg-\[\#C7FF2E\]:not(:disabled) {
  position: relative;
  overflow: hidden;
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.65),
    0 10px 26px -10px rgba(199, 255, 46, 0.55);
}
button.bg-\[\#C7FF2E\]:not(:disabled)::after {
  content: '';
  position: absolute;
  inset: 0;
  width: 40%;
  background: linear-gradient(90deg, transparent, rgba(247, 247, 241, 0.55), transparent);
  animation: opxShimmerSweep 4.4s ease-in-out infinite;
  pointer-events: none;
}
button.bg-\[\#C7FF2E\]:not(:disabled):hover {
  transform: translateY(-2px);
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.85),
    0 16px 34px -8px rgba(199, 255, 46, 0.78);
}

/* Rotating Holographic Conic Border for Flagship Pricing Card */
.holo-border {
  border-radius: 1.3rem;
  padding: 2px;
  background: conic-gradient(
    from var(--holo-angle),
    #c7ff2e 0deg,
    #f7f7f1 80deg,
    #6f7780 165deg,
    #c9d0d6 245deg,
    rgba(10, 10, 10, 0.45) 310deg,
    #c7ff2e 360deg
  );
  animation: opxSpinHolo 5.5s linear infinite;
  box-shadow:
    0 0 60px -18px rgba(199, 255, 46, 0.55),
    0 0 40px -24px rgba(247, 247, 241, 0.35);
}
.holo-inner {
  border-radius: calc(1.3rem - 2px);
  background: rgba(14, 15, 14, 0.86);
  backdrop-filter: blur(26px) saturate(165%);
  -webkit-backdrop-filter: blur(26px) saturate(165%);
  box-shadow: inset 0 1px 0 0 rgba(247, 247, 241, 0.2);
}

/* Animated luxury gradient headlines */
.text-aurora {
  background: linear-gradient(90deg, #c7ff2e 0%, #f7f7f1 30%, #c9d0d6 55%, #c7ff2e 82%, #f7f7f1 100%);
  background-size: 220% auto;
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
  animation: opxGradientFlow 5.5s linear infinite;
}
.text-aurora-fast {
  background: linear-gradient(90deg, #f7f7f1 0%, #c7ff2e 45%, #f7f7f1 100%);
  background-size: 200% auto;
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
  animation: opxGradientFlow 3.6s linear infinite;
}

/* Animated progress stripes in Dashboard / Reports */
div[style*="width:"].rounded-full {
  background-image: repeating-linear-gradient(
    -45deg,
    rgba(247, 247, 241, 0.22) 0px,
    rgba(247, 247, 241, 0.22) 8px,
    transparent 8px,
    transparent 16px
  );
  background-size: 32px 32px;
  animation: opxStripeMove 1.4s linear infinite;
}

/* Translucent dark chat area */
.wa-wallpaper {
  background:
    radial-gradient(circle at 20% 20%, rgba(199, 255, 46, 0.08), transparent 45%),
    radial-gradient(circle at 80% 80%, rgba(201, 208, 214, 0.06), transparent 45%),
    rgba(10, 11, 10, 0.72);
}

/* Animated laser beam under Navbar */
.header-beam {
  height: 1.5px;
  background: linear-gradient(
    90deg,
    transparent 0%,
    rgba(111, 119, 128, 0.5) 20%,
    #c7ff2e 50%,
    #f7f7f1 68%,
    transparent 100%
  );
  background-size: 220% 100%;
  animation: opxGradientFlow 3.8s linear infinite;
}

.no-scrollbar::-webkit-scrollbar { display: none; }
.no-scrollbar { -ms-overflow-style: none; scrollbar-width: none; }

::-webkit-scrollbar { width: 6px; height: 6px; }
::-webkit-scrollbar-track { background: #0a0a0a; }
::-webkit-scrollbar-thumb {
  background: linear-gradient(180deg, #c7ff2e, #6f7780);
  border-radius: 999px;
}
OPX_EOF

echo "4/5 Upgrading Navbar & LandingView to use animated BrandLogo + next-level buttons..."
cat << 'OPX_EOF' > src/components/Navbar.tsx
import {
  Bot,
  CalendarCheck,
  Globe,
  Inbox,
  LayoutDashboard,
  PieChart,
  RotateCcw,
  ShoppingBag,
  Sparkles,
} from 'lucide-react';
import type { ViewTab } from '../types';
import { BrandLogo } from './BrandLogo';

interface NavbarProps {
  activeTab: ViewTab;
  onSelect: (tab: ViewTab) => void;
  attentionCount: number;
  queuedCount: number;
  onReset: () => void;
}

const NAV_ITEMS: { id: ViewTab; label: string; icon: typeof Sparkles }[] = [
  { id: 'landing', label: 'Overview', icon: Sparkles },
  { id: 'dashboard', label: 'Dashboard', icon: LayoutDashboard },
  { id: 'inbox', label: 'Inbox/CRM', icon: Inbox },
  { id: 'booking', label: 'Booking', icon: CalendarCheck },
  { id: 'orders', label: 'Orders', icon: ShoppingBag },
  { id: 'agent', label: 'Agent Setup', icon: Bot },
  { id: 'website', label: 'Website/QR', icon: Globe },
  { id: 'reports', label: 'Reports', icon: PieChart },
];

export function Navbar({
  activeTab,
  onSelect,
  attentionCount,
  queuedCount,
  onReset,
}: NavbarProps) {
  return (
    <header className="sticky top-0 z-40 px-2 pt-2.5 sm:px-4">
      <div className="liquid-dock mx-auto max-w-[1440px] overflow-hidden rounded-2xl">
        <div className="flex items-center justify-between gap-3 px-3 py-2 sm:px-4">
          <button onClick={() => onSelect('landing')} className="shrink-0 text-left">
            <BrandLogo />
          </button>

          <nav className="no-scrollbar flex items-center gap-1 overflow-x-auto rounded-xl border border-[#C9D0D6]/15 bg-[#0A0A0A]/55 p-1 backdrop-blur-xl">
            {NAV_ITEMS.map((item) => {
              const Icon = item.icon;
              const active = activeTab === item.id;
              const badge =
                item.id === 'inbox'
                  ? attentionCount
                  : item.id === 'booking'
                    ? queuedCount
                    : 0;
              return (
                <button
                  key={item.id}
                  onClick={() => onSelect(item.id)}
                  className={`relative flex shrink-0 items-center gap-1.5 rounded-lg px-2.5 py-1.5 text-xs font-semibold sm:px-3 sm:py-2 ${
                    active
                      ? 'nav-tab-active font-extrabold'
                      : 'text-[#C9D0D6] hover:bg-[#F7F7F1]/[0.08] hover:text-[#F7F7F1]'
                  }`}
                >
                  <Icon className="h-3.5 w-3.5 shrink-0" />
                  <span>{item.label}</span>
                  {badge > 0 && (
                    <span
                      className={`inline-flex min-w-[18px] items-center justify-center rounded-full px-1 py-0.5 text-[10px] font-bold leading-none ${
                        active
                          ? 'bg-[#0A0A0A] text-[#C7FF2E]'
                          : item.id === 'inbox'
                            ? 'bg-[#F7F7F1] text-[#0A0A0A]'
                            : 'bg-[#C7FF2E] text-[#0A0A0A]'
                      }`}
                    >
                      {badge}
                    </span>
                  )}
                </button>
              );
            })}
          </nav>

          <button
            onClick={onReset}
            title="Reset demo data"
            className="btn-glass-pro hidden shrink-0 items-center gap-1.5 rounded-xl px-3 py-2 text-xs font-semibold text-[#F7F7F1] lg:flex"
          >
            <RotateCcw className="h-3.5 w-3.5 text-[#C7FF2E]" />
            Reset
          </button>
        </div>
        <div className="header-beam" />
      </div>
    </header>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/LandingView.tsx
import { useState } from 'react';
import {
  ArrowRight,
  Bot,
  CalendarCheck,
  Check,
  CheckCheck,
  ChevronDown,
  CreditCard,
  Dumbbell,
  ExternalLink,
  GraduationCap,
  Inbox,
  MessageCircle,
  RefreshCcw,
  Scissors,
  ShieldCheck,
  ShoppingBag,
  Sparkles,
  Stethoscope,
  UserCheck,
  Utensils,
  Zap,
} from 'lucide-react';
import type { ViewTab } from '../types';
import { FAQ_ITEMS } from '../data/seed';
import { BrandLogo } from './BrandLogo';

interface LandingViewProps {
  onNavigate: (tab: ViewTab) => void;
  onFreeDemo: () => void;
}

const FEATURES = [
  { icon: Bot, title: '24/7 AI Replies', desc: 'Replies automatically on WhatsApp, Instagram DM & Website chat in Bangla, Banglish, or English.' },
  { icon: CalendarCheck, title: 'Zero Double Booking', desc: 'Offers free slot buttons tied to services, staff & hours. Locks slots in one tap.' },
  { icon: ShoppingBag, title: 'Order Taking & Read-back', desc: 'Collects item, variant & address, reads the order back before confirming, and logs it cleanly.' },
  { icon: CreditCard, title: 'bKash / Nagad Advance Links', desc: 'Sends instant advance payment instructions to cut fake bookings and no-shows.' },
  { icon: RefreshCcw, title: 'Smart Reminders & Follow-up', desc: 'Confirm, 1-day before, 2-hour before, due alerts, and post-service Google review requests.' },
  { icon: Inbox, title: 'Unified CRM Inbox', desc: 'Every chat, booking, order, tag & customer note inside one calm owner screen.' },
  { icon: UserCheck, title: 'Safe Human Handoff', desc: 'Complaints, medical questions, or payment disputes pause AI and notify your team with a summary.' },
  { icon: Sparkles, title: 'Voice Note & Photo Ready', desc: 'Handles voice/screenshot messages politely and flags human verification whenever unsure.' },
];

const INDUSTRIES = [
  { icon: Scissors, name: 'Salon & Parlour', note: 'Bridal slots, staff & bKash advance' },
  { icon: Stethoscope, name: 'Dental & Clinic', note: 'Serials, reminders & doctor handoff' },
  { icon: GraduationCap, name: 'Coaching Center', note: 'Batch inquiry, fee dues & notices' },
  { icon: Utensils, name: 'Restaurant & Cafe', note: 'QR table menu & WhatsApp orders' },
  { icon: ShoppingBag, name: 'Online Shop', note: 'Size/variant orders & payment links' },
  { icon: Dumbbell, name: 'Gym & Fitness', note: 'Trial bookings & renewal reminders' },
];

export function LandingView({ onNavigate, onFreeDemo }: LandingViewProps) {
  const [openFaq, setOpenFaq] = useState<number | null>(0);
  const [demoStep, setDemoStep] = useState<number>(3);

  return (
    <div className="relative overflow-hidden">
      {/* HERO */}
      <section className="relative mx-auto max-w-7xl px-4 pb-16 pt-12 sm:px-6 lg:pb-24 lg:pt-16">
        <div className="grid items-center gap-14 lg:grid-cols-12">
          <div className="animate-fade-in-up lg:col-span-7">
            <div className="inline-flex items-center gap-2 rounded-full border border-[#C7FF2E]/40 bg-[#C7FF2E]/10 px-4 py-1.5 text-xs font-semibold text-[#C7FF2E] backdrop-blur-xl">
              <span className="relative flex h-2 w-2">
                <span className="live-ping absolute inline-flex h-full w-full rounded-full bg-[#C7FF2E]" />
                <span className="relative inline-flex h-2 w-2 rounded-full bg-[#C7FF2E]" />
              </span>
              Opareex • Next-Gen WhatsApp AI Platform
            </div>

            <h1 className="mt-6 text-4xl font-extrabold leading-[1.07] tracking-tight text-[#F7F7F1] sm:text-5xl lg:text-6xl">
              Your AI employee on WhatsApp.{' '}
              <span className="text-aurora">Booking, order, reminder — automatic, 24/7.</span>
            </h1>

            <p className="mt-5 max-w-2xl text-base leading-relaxed text-[#C9D0D6] sm:text-lg">
              Built for salons, clinics, coaching centers, restaurants & online shops. Understands
              Bangla, Banglish & English, collects bKash/Nagad advances, never invents prices, and
              hands sensitive chats straight to your team.
            </p>

            <div className="mt-8 flex flex-wrap items-center gap-3.5">
              <button
                onClick={onFreeDemo}
                className="btn-liquid group inline-flex items-center gap-2 rounded-2xl px-7 py-3.5 text-sm font-extrabold text-[#0A0A0A]"
              >
                <Zap className="h-4 w-4 transition-transform duration-300 group-hover:rotate-12 group-hover:scale-110" />
                Free Demo First
                <ArrowRight className="h-4 w-4 transition-transform duration-300 group-hover:translate-x-1" />
              </button>
              <button
                onClick={() => onNavigate('dashboard')}
                className="btn-glass-pro inline-flex items-center gap-2 rounded-2xl px-6 py-3.5 text-sm font-semibold text-[#F7F7F1]"
              >
                Explore App Dashboard
              </button>
              <button
                onClick={() => onNavigate('agent')}
                className="inline-flex items-center gap-1.5 rounded-xl px-3 py-2 text-sm font-semibold text-[#C7FF2E] hover:text-[#F7F7F1]"
              >
                Test AI Chat Live →
              </button>
            </div>

            <div className="mt-8 flex flex-wrap gap-x-3 gap-y-2.5 text-xs font-medium text-[#C9D0D6]">
              {['Bangla/Banglish + EN', 'Done-for-you setup', 'Meta WhatsApp API ready'].map((tag) => (
                <span
                  key={tag}
                  className="inline-flex items-center gap-1.5 rounded-full border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] px-3 py-1 backdrop-blur-md"
                >
                  <Check className="h-3.5 w-3.5 text-[#C7FF2E]" /> {tag}
                </span>
              ))}
            </div>
          </div>

          {/* Animated Floating Phone Mockup */}
          <div className="relative lg:col-span-5">
            <div className="animate-spin-slow pointer-events-none absolute left-1/2 top-1/2 h-[420px] w-[420px] -translate-x-1/2 -translate-y-1/2 rounded-full border border-dashed border-[#C7FF2E]/30" />
            <div className="animate-spin-slower pointer-events-none absolute left-1/2 top-1/2 h-[485px] w-[485px] -translate-x-1/2 -translate-y-1/2 rounded-full border border-[#C9D0D6]/18" />

            <div className="glass-card animate-float pointer-events-none absolute -left-2 top-8 z-20 hidden rounded-2xl px-3.5 py-2 text-[11px] font-bold text-[#C7FF2E] sm:block">
              <span className="mr-1.5 inline-block h-1.5 w-1.5 rounded-full bg-[#C7FF2E]" />
              AI Latency • 1.8s
            </div>
            <div className="glass-card animate-float-reverse pointer-events-none absolute -right-2 bottom-16 z-20 hidden rounded-2xl px-3.5 py-2 text-[11px] font-bold text-[#F7F7F1] sm:block">
              bKash Auto-Link Active ✅
            </div>

            <div className="animate-float-slow relative z-10 mx-auto max-w-[365px] overflow-hidden rounded-[2.2rem] border border-[#C9D0D6]/28 bg-[#0A0A0A]/75 p-1.5 shadow-[0_40px_100px_-20px_rgba(0,0,0,0.95),0_0_65px_-20px_rgba(199,255,46,0.35)] backdrop-blur-2xl">
              <div className="relative overflow-hidden rounded-[1.85rem] border border-[#C9D0D6]/15 bg-[#0A0A0A]/92">
                <div className="animate-scanline pointer-events-none absolute inset-x-0 top-0 z-20 h-20 bg-gradient-to-b from-transparent via-[#C7FF2E]/12 to-transparent" />

                <div className="flex items-center justify-between border-b border-[#C9D0D6]/15 bg-[#F7F7F1]/[0.05] px-4 py-3 backdrop-blur-xl">
                  <div className="flex items-center gap-2.5">
                    <BrandLogo compact showWordmark={false} />
                    <div>
                      <div className="flex items-center gap-1">
                        <p className="text-xs font-bold text-[#F7F7F1]">Sparkle Studio AI</p>
                        <ShieldCheck className="h-3.5 w-3.5 text-[#C7FF2E]" />
                      </div>
                      <p className="text-[10px] text-[#C9D0D6]">24/7 • Replies in 2 sec</p>
                    </div>
                  </div>
                  <MessageCircle className="h-4 w-4 text-[#C9D0D6]" />
                </div>

                <div className="wa-wallpaper flex min-h-[305px] flex-col justify-end gap-2.5 p-3.5 text-[12px]">
                  <div className="animate-fade-in-up max-w-[85%] self-end rounded-2xl rounded-tr-sm border border-[#C7FF2E]/30 bg-[#1B2410] px-3 py-2 text-[#F7F7F1] shadow-lg">
                    <p>Apu party makeup er price koto? Ajke slot ache?</p>
                    <div className="mt-1 flex justify-end gap-1 text-[9px] text-[#C9D0D6]/80">
                      <span>02:14 PM</span>
                      <CheckCheck className="h-3 w-3 text-[#C7FF2E]" />
                    </div>
                  </div>

                  {demoStep >= 1 && (
                    <div className="animate-fade-in-up max-w-[92%] self-start rounded-2xl rounded-tl-sm border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.08] px-3 py-2 text-[#F7F7F1] shadow-lg backdrop-blur-xl">
                      <p>
                        Party Makeup <strong className="text-[#C7FF2E]">৳3,500</strong> (60 min). Ajker free slot gulo:
                      </p>
                      <div className="mt-2 flex flex-wrap gap-1.5">
                        <button
                          onClick={() => setDemoStep(2)}
                          className="rounded-lg border border-[#C7FF2E]/50 bg-[#C7FF2E]/15 px-2.5 py-1 text-[11px] font-semibold text-[#C7FF2E] hover:bg-[#C7FF2E] hover:text-[#0A0A0A]"
                        >
                          Today • 04:00 PM
                        </button>
                        <button
                          onClick={() => setDemoStep(2)}
                          className="btn-glass-pro rounded-lg px-2.5 py-1 text-[11px] font-semibold text-[#C9D0D6]"
                        >
                          Today • 06:00 PM
                        </button>
                      </div>
                    </div>
                  )}

                  {demoStep >= 2 && (
                    <div className="animate-fade-in-up max-w-[75%] self-end rounded-2xl rounded-tr-sm border border-[#C7FF2E]/30 bg-[#1B2410] px-3 py-1.5 text-[#F7F7F1] shadow">
                      Today • 04:00 PM book korun
                    </div>
                  )}

                  {demoStep >= 3 && (
                    <div className="animate-fade-in-up max-w-[94%] self-start rounded-2xl rounded-tl-sm border border-[#C7FF2E]/35 bg-gradient-to-br from-[#C7FF2E]/15 to-[#F7F7F1]/[0.06] px-3 py-2.5 text-[#F7F7F1] shadow-xl backdrop-blur-xl">
                      <p>
                        Booking confirm hoyeche ✅ Party Makeup, Today 04:00 PM, Dhanmondi. Advance{' '}
                        <strong className="text-[#C7FF2E]">৳1,000</strong> pathate bKash link:
                      </p>
                      <p className="mt-1 font-semibold text-[#C7FF2E] underline">
                        opareex.pay/sparkle/bk-408
                      </p>
                      <p className="mt-1 text-[10px] text-[#C9D0D6]">
                        1-day & 2-hour reminders auto-queued!
                      </p>
                    </div>
                  )}
                </div>

                <div className="flex items-center justify-between border-t border-[#C9D0D6]/15 bg-[#F7F7F1]/[0.04] px-3 py-2 text-[11px] text-[#C9D0D6] backdrop-blur-xl">
                  <span>Interactive preview</span>
                  <button
                    onClick={() => setDemoStep((s) => (s >= 3 ? 1 : s + 1))}
                    className="btn-liquid rounded-lg px-2.5 py-1 text-[10px] font-extrabold text-[#0A0A0A]"
                  >
                    {demoStep >= 3 ? 'Replay Steps' : 'Next Reply →'}
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* FEATURES */}
      <section className="relative border-y border-[#C9D0D6]/12 bg-[#F7F7F1]/[0.018] backdrop-blur-md">
        <div className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
          <div className="max-w-2xl">
            <p className="text-xs font-bold uppercase tracking-widest text-[#C7FF2E]">
              Platform Capabilities
            </p>
            <h2 className="mt-2 text-2xl font-bold text-[#F7F7F1] sm:text-3xl">
              Everything a modern front-desk employee handles — without missing a message
            </h2>
          </div>

          <div className="mt-10 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
            {FEATURES.map((f, i) => {
              const Icon = f.icon;
              return (
                <div
                  key={f.title}
                  className="glass-card glass-card-hover group rounded-2xl p-5"
                  style={{ animationDelay: `${i * 55}ms` }}
                >
                  <div className="flex h-11 w-11 items-center justify-center rounded-xl border border-[#C7FF2E]/35 bg-[#C7FF2E]/12 text-[#C7FF2E] transition-transform duration-300 group-hover:scale-110 group-hover:rotate-6">
                    <Icon className="h-5 w-5" />
                  </div>
                  <h3 className="mt-4 text-base font-bold text-[#F7F7F1]">{f.title}</h3>
                  <p className="mt-1.5 text-sm leading-relaxed text-[#C9D0D6]/85">{f.desc}</p>
                </div>
              );
            })}
          </div>
        </div>
      </section>

      {/* INDUSTRIES */}
      <section className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
        <div className="flex flex-col justify-between gap-3 sm:flex-row sm:items-end">
          <div>
            <p className="text-xs font-bold uppercase tracking-widest text-[#C9D0D6]">
              Built For Local Businesses
            </p>
            <h2 className="mt-2 text-2xl font-bold text-[#F7F7F1] sm:text-3xl">
              Ready modules for 6 high-volume industries
            </h2>
          </div>
          <button
            onClick={() => onNavigate('website')}
            className="text-sm font-semibold text-[#C7FF2E] hover:text-[#F7F7F1]"
          >
            Preview Booking Page & QR Menu →
          </button>
        </div>

        <div className="mt-8 grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
          {INDUSTRIES.map((ind, i) => {
            const Icon = ind.icon;
            return (
              <div
                key={ind.name}
                className="glass-card glass-card-hover group flex items-center gap-4 rounded-2xl p-5"
                style={{ animationDelay: `${i * 60}ms` }}
              >
                <div className="flex h-12 w-12 shrink-0 items-center justify-center rounded-2xl border border-[#C9D0D6]/25 bg-[#F7F7F1]/[0.06] text-[#C7FF2E] transition-transform duration-300 group-hover:scale-110 group-hover:-rotate-6">
                  <Icon className="h-6 w-6" />
                </div>
                <div>
                  <h3 className="font-bold text-[#F7F7F1]">{ind.name}</h3>
                  <p className="text-xs text-[#6F7780]">{ind.note}</p>
                </div>
              </div>
            );
          })}
        </div>
      </section>

      {/* PRICING */}
      <section className="border-y border-[#C9D0D6]/12 bg-[#F7F7F1]/[0.015] backdrop-blur-md">
        <div className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
          <div className="mx-auto max-w-2xl text-center">
            <p className="text-xs font-bold uppercase tracking-widest text-[#C7FF2E]">Pricing</p>
            <h2 className="mt-2 text-2xl font-bold text-[#F7F7F1] sm:text-3xl">
              Done-for-you setup. Per business, no hidden per-message fee.
            </h2>
            <p className="mt-2 text-sm text-[#C9D0D6]">
              Start with a free live demo. Official Meta WhatsApp charges (if applicable) are
              billed directly by Meta.
            </p>
          </div>

          <div className="mx-auto mt-10 grid max-w-4xl gap-6 md:grid-cols-2">
            <div className="holo-border">
              <div className="holo-inner flex h-full flex-col p-7">
                <div className="flex items-center justify-between gap-2">
                  <span className="rounded-full bg-[#C7FF2E] px-3 py-1 text-[11px] font-extrabold uppercase text-[#0A0A0A]">
                    Bangladesh Plan
                  </span>
                  <span className="text-[11px] font-semibold text-[#C9D0D6]">50% advance to start</span>
                </div>
                <div className="mt-5">
                  <div className="flex items-baseline gap-2">
                    <span className="text-4xl font-extrabold text-[#F7F7F1]">৳9,999</span>
                    <span className="text-sm text-[#6F7780]">one-time setup</span>
                  </div>
                  <p className="mt-1.5 text-lg font-bold text-[#C7FF2E]">
                    + ৳1,499 <span className="text-sm font-medium text-[#C9D0D6]">/ month</span>
                  </p>
                </div>
                <ul className="mt-6 flex-1 space-y-2.5 text-sm text-[#C9D0D6]">
                  {[
                    'Done-for-you setup with your services, staff & hours',
                    'Bangla, Banglish & English auto-detect AI',
                    'Booking, Order taking & QR menu store preview',
                    'bKash / Nagad advance payment links & due alerts',
                    'Confirm, 1-day, 2-hour & review templates',
                    'Unified CRM Inbox + Human handoff rules',
                  ].map((x) => (
                    <li key={x} className="flex items-start gap-2.5">
                      <Check className="mt-0.5 h-4 w-4 shrink-0 text-[#C7FF2E]" />
                      <span>{x}</span>
                    </li>
                  ))}
                </ul>
                <button
                  onClick={onFreeDemo}
                  className="btn-liquid mt-7 w-full rounded-xl py-3.5 text-sm font-extrabold text-[#0A0A0A]"
                >
                  Free Demo First
                </button>
              </div>
            </div>

            <div className="glass-card glass-card-hover flex flex-col rounded-2xl p-7">
              <span className="w-fit rounded-full border border-[#C9D0D6]/35 bg-[#F7F7F1]/[0.08] px-3 py-1 text-[11px] font-bold uppercase text-[#F7F7F1]">
                Global Plan
              </span>
              <div className="mt-5">
                <div className="flex items-baseline gap-2">
                  <span className="text-4xl font-extrabold text-[#F7F7F1]">$29</span>
                  <span className="text-sm text-[#6F7780]">/ month</span>
                </div>
                <p className="mt-1.5 text-sm text-[#C9D0D6]">
                  For international salons, clinics & e-commerce stores
                </p>
              </div>
              <ul className="mt-6 flex-1 space-y-2.5 text-sm text-[#C9D0D6]">
                {[
                  'WhatsApp, Instagram DM & Website AI replies',
                  'Appointment scheduling with conflict protection',
                  'Order read-back & payment link workflow',
                  'CRM, tags, notes & escalation rules',
                  '5,000 AI replies/month per business',
                ].map((x) => (
                  <li key={x} className="flex items-start gap-2.5">
                    <Check className="mt-0.5 h-4 w-4 shrink-0 text-[#C7FF2E]" />
                    <span>{x}</span>
                  </li>
                ))}
              </ul>
              <button
                onClick={onFreeDemo}
                className="btn-glass-pro mt-7 w-full rounded-xl py-3.5 text-sm font-bold text-[#F7F7F1]"
              >
                Free Demo First
              </button>
            </div>
          </div>
        </div>
      </section>

      {/* FAQ */}
      <section className="mx-auto max-w-4xl px-4 py-16 sm:px-6">
        <h2 className="text-center text-2xl font-bold text-[#F7F7F1] sm:text-3xl">
          Frequently asked questions
        </h2>
        <div className="mt-8 space-y-3">
          {FAQ_ITEMS.map((item, idx) => {
            const open = openFaq === idx;
            return (
              <div key={item.q} className="glass-card overflow-hidden rounded-2xl">
                <button
                  onClick={() => setOpenFaq(open ? null : idx)}
                  className="flex w-full items-center justify-between gap-4 px-5 py-4 text-left"
                >
                  <span className="text-sm font-semibold text-[#F7F7F1] sm:text-base">{item.q}</span>
                  <ChevronDown
                    className={`h-5 w-5 shrink-0 text-[#6F7780] transition-transform duration-300 ${
                      open ? 'rotate-180 text-[#C7FF2E]' : ''
                    }`}
                  />
                </button>
                {open && (
                  <div className="animate-fade-in-up border-t border-[#C9D0D6]/12 px-5 pb-4 pt-3 text-sm leading-relaxed text-[#C9D0D6]">
                    {item.a}
                  </div>
                )}
              </div>
            );
          })}
        </div>
      </section>

      {/* FOOTER */}
      <footer className="border-t border-[#C9D0D6]/12 bg-[#0A0A0A]/80 backdrop-blur-2xl">
        <div className="mx-auto flex max-w-7xl flex-col items-center justify-between gap-4 px-4 py-8 text-center sm:flex-row sm:px-6 sm:text-left">
          <div className="flex items-center gap-3">
            <BrandLogo compact showWordmark={false} />
            <div>
              <p className="text-sm font-bold text-[#F7F7F1]">Opareex WhatsApp AI Agent</p>
              <p className="text-xs text-[#6F7780]">
                Pure CSS Animated Edition • Meta WhatsApp API ready
              </p>
            </div>
          </div>
          <div className="flex items-center gap-4 text-xs text-[#C9D0D6]">
            <a
              href="https://opareex.vercel.app"
              target="_blank"
              rel="noreferrer"
              className="inline-flex items-center gap-1 font-semibold text-[#C7FF2E] hover:text-[#F7F7F1]"
            >
              opareex.vercel.app <ExternalLink className="h-3.5 w-3.5" />
            </a>
            <span>•</span>
            <span>© {new Date().getFullYear()} Opareex</span>
          </div>
        </div>
      </footer>
    </div>
  );
}
OPX_EOF

echo "5/5 Enabling animated tab transitions in src/App.tsx..."
python3 - << 'PY_EOF'
import re

with open("src/App.tsx", "r", encoding="utf-8") as f:
    code = f.read()

code = re.sub(
    r'<main[^>]*>',
    '<main key={activeTab} className="relative z-10 animate-view-enter pb-16">',
    code,
    count=1,
)

with open("src/App.tsx", "w", encoding="utf-8") as f:
    f.write(code)
PY_EOF

echo "Verifying TypeScript..."
npx tsc --noEmit

echo "Starting fully animated next-level Opareex AI app on port 5173..."
npm run dev
