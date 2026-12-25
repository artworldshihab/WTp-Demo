set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/3 Creating static src/components/LuxuryBackground.tsx..."
cat << 'OPX_EOF' > src/components/LuxuryBackground.tsx
/**
 * Static luxury architectural background matching the exact palette:
 * #0A0A0A (Obsidian), #C7FF2E (Acid Lime), #F7F7F1 (Ivory),
 * #C9D0D6 (Mist Silver), #6F7780 (Slate Steel).
 * Rendered at z-0 (never -z-10) so it is always visible beneath glass cards.
 */
export function LuxuryBackground() {
  return (
    <div
      aria-hidden="true"
      className="pointer-events-none fixed inset-0 z-0 overflow-hidden bg-[#0A0A0A]"
    >
      {/* Large soft radial lighting pools for real glass refraction */}
      <div
        className="absolute -left-[12%] -top-[14%] h-[680px] w-[680px] rounded-full"
        style={{
          background:
            'radial-gradient(circle, rgba(199,255,46,0.20) 0%, rgba(199,255,46,0.06) 38%, transparent 72%)',
        }}
      />
      <div
        className="absolute -right-[10%] top-[6%] h-[640px] w-[640px] rounded-full"
        style={{
          background:
            'radial-gradient(circle, rgba(201,208,214,0.18) 0%, rgba(111,119,128,0.07) 42%, transparent 74%)',
        }}
      />
      <div
        className="absolute bottom-[-18%] left-[24%] h-[620px] w-[820px] rounded-full"
        style={{
          background:
            'radial-gradient(circle, rgba(199,255,46,0.11) 0%, rgba(247,247,241,0.04) 40%, transparent 72%)',
        }}
      />
      <div
        className="absolute bottom-[4%] right-[-6%] h-[500px] w-[500px] rounded-full"
        style={{
          background:
            'radial-gradient(circle, rgba(111,119,128,0.24) 0%, rgba(111,119,128,0.05) 45%, transparent 74%)',
        }}
      />

      {/* Sculptural curved geometric ribbons inspired by the palette card */}
      <svg
        className="absolute inset-0 h-full w-full"
        viewBox="0 0 1440 900"
        fill="none"
        preserveAspectRatio="xMidYMid slice"
      >
        <defs>
          <linearGradient id="limeWave" x1="0%" y1="0%" x2="100%" y2="100%">
            <stop offset="0%" stopColor="#C7FF2E" stopOpacity="0.13" />
            <stop offset="48%" stopColor="#C9D0D6" stopOpacity="0.06" />
            <stop offset="100%" stopColor="#0A0A0A" stopOpacity="0" />
          </linearGradient>
          <linearGradient id="ivoryWave" x1="100%" y1="0%" x2="0%" y2="100%">
            <stop offset="0%" stopColor="#F7F7F1" stopOpacity="0.09" />
            <stop offset="55%" stopColor="#6F7780" stopOpacity="0.06" />
            <stop offset="100%" stopColor="#0A0A0A" stopOpacity="0" />
          </linearGradient>
        </defs>

        {/* Soft large rounded organic diagonal shape */}
        <path
          d="M-80 260 C 260 40, 560 420, 860 220 C 1140 30, 1340 160, 1540 40 L 1540 620 C 1220 760, 960 500, 620 690 C 310 860, 60 640, -80 780 Z"
          fill="url(#limeWave)"
        />

        {/* Secondary cool silver frosted curve */}
        <path
          d="M-120 620 C 180 480, 440 760, 760 560 C 1060 370, 1280 510, 1560 350 L 1560 980 L -120 980 Z"
          fill="url(#ivoryWave)"
        />

        {/* Architectural hairline contour strokes */}
        <path
          d="M-80 260 C 260 40, 560 420, 860 220 C 1140 30, 1340 160, 1540 40"
          stroke="#C7FF2E"
          strokeOpacity="0.22"
          strokeWidth="1.2"
        />
        <path
          d="M-100 620 C 180 480, 440 760, 760 560 C 1060 370, 1280 510, 1560 350"
          stroke="#C9D0D6"
          strokeOpacity="0.18"
          strokeWidth="1"
        />
        <path
          d="M-60 430 C 280 240, 590 610, 910 380 C 1190 180, 1360 320, 1540 200"
          stroke="#F7F7F1"
          strokeOpacity="0.09"
          strokeWidth="1"
        />

        {/* Sculptural corner ring outline */}
        <circle
          cx="1240"
          cy="170"
          r="240"
          stroke="#C9D0D6"
          strokeOpacity="0.08"
          strokeWidth="1"
        />
        <circle
          cx="1240"
          cy="170"
          r="330"
          stroke="#C7FF2E"
          strokeOpacity="0.08"
          strokeWidth="1"
        />
      </svg>

      {/* Architectural grid */}
      <div
        className="absolute inset-0"
        style={{
          backgroundImage:
            'linear-gradient(to right, rgba(201,208,214,0.065) 1px, transparent 1px), linear-gradient(to bottom, rgba(201,208,214,0.065) 1px, transparent 1px)',
          backgroundSize: '64px 64px',
          maskImage:
            'radial-gradient(ellipse 92% 85% at 50% 42%, rgba(0,0,0,0.85) 35%, transparent 100%)',
          WebkitMaskImage:
            'radial-gradient(ellipse 92% 85% at 50% 42%, rgba(0,0,0,0.85) 35%, transparent 100%)',
        }}
      />

      {/* Fine static frosted dot texture */}
      <div
        className="absolute inset-0"
        style={{
          backgroundImage: 'radial-gradient(rgba(247,247,241,0.16) 1px, transparent 1px)',
          backgroundSize: '32px 32px',
          opacity: 0.22,
        }}
      />

      {/* Soft dark vignette around edges for high readability */}
      <div
        className="absolute inset-0"
        style={{
          background:
            'radial-gradient(ellipse 85% 75% at 50% 45%, transparent 45%, rgba(10,10,10,0.68) 100%)',
        }}
      />
    </div>
  );
}
OPX_EOF

echo "2/3 Tuning glass transparency in src/index.css so the background shines cleanly through..."
cat << 'OPX_EOF' > src/index.css
@tailwind base;
@tailwind components;
@tailwind utilities;

@layer base {
  html,
  body {
    background-color: #0a0a0a;
    color: #f7f7f1;
    font-family: 'Plus Jakarta Sans', 'Inter', 'Hind Siliguri', system-ui, sans-serif;
    overflow-x: hidden;
    scroll-behavior: smooth;
  }
}

/* Truly translucent static Liquid Glass Card over the luxury backdrop */
.glass-card {
  background: linear-gradient(
    145deg,
    rgba(247, 247, 241, 0.085) 0%,
    rgba(201, 208, 214, 0.038) 45%,
    rgba(16, 18, 16, 0.56) 100%
  );
  backdrop-filter: blur(22px) saturate(155%);
  -webkit-backdrop-filter: blur(22px) saturate(155%);
  border: 1px solid rgba(201, 208, 214, 0.18);
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.22),
    inset 0 -1px 0 0 rgba(111, 119, 128, 0.1),
    0 20px 50px -24px rgba(0, 0, 0, 0.85);
  transition: border-color 0.25s ease, box-shadow 0.25s ease;
}

.glass-card-hover:hover {
  border-color: rgba(199, 255, 46, 0.52);
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.28),
    0 24px 60px -24px rgba(0, 0, 0, 0.92),
    0 0 28px -16px rgba(199, 255, 46, 0.35);
}

/* Frosted Glass Dock Navbar */
.liquid-dock {
  background: rgba(12, 13, 12, 0.68);
  backdrop-filter: blur(26px) saturate(165%);
  -webkit-backdrop-filter: blur(26px) saturate(165%);
  border: 1px solid rgba(201, 208, 214, 0.18);
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.22),
    0 18px 45px -20px rgba(0, 0, 0, 0.9);
}

/* Crisp Solid Acid Lime CTA Button */
.btn-liquid {
  color: #0a0a0a !important;
  background: #c7ff2e;
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.68),
    0 14px 32px -12px rgba(199, 255, 46, 0.48);
  transition: background-color 0.2s ease, transform 0.2s ease, box-shadow 0.2s ease;
}
.btn-liquid:hover {
  background: #d5ff61;
  transform: translateY(-1px);
  box-shadow: 0 18px 38px -10px rgba(199, 255, 46, 0.6);
}
.btn-liquid:active {
  transform: translateY(0);
}

/* Static lime-silver border for flagship pricing card */
.holo-border {
  border-radius: 1.25rem;
  padding: 1.5px;
  background: linear-gradient(145deg, #c7ff2e 0%, rgba(201, 208, 214, 0.48) 55%, rgba(111, 119, 128, 0.3) 100%);
  box-shadow: 0 24px 60px -28px rgba(199, 255, 46, 0.35);
}
.holo-inner {
  border-radius: calc(1.25rem - 1.5px);
  background: rgba(16, 17, 16, 0.78);
  backdrop-filter: blur(24px) saturate(150%);
  -webkit-backdrop-filter: blur(24px) saturate(150%);
  box-shadow: inset 0 1px 0 0 rgba(247, 247, 241, 0.18);
}

/* Static gradient headline */
.text-aurora {
  background: linear-gradient(90deg, #c7ff2e 0%, #e6ff9e 55%, #f7f7f1 100%);
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
}

/* Translucent dark chat area */
.wa-wallpaper {
  background:
    radial-gradient(circle at 20% 20%, rgba(199, 255, 46, 0.06), transparent 45%),
    rgba(10, 11, 10, 0.72);
}

/* Subtle static divider under header */
.header-beam {
  height: 1px;
  background: linear-gradient(90deg, transparent, rgba(199, 255, 46, 0.55), rgba(201, 208, 214, 0.3), transparent);
}

.no-scrollbar::-webkit-scrollbar {
  display: none;
}
.no-scrollbar {
  -ms-overflow-style: none;
  scrollbar-width: none;
}

::-webkit-scrollbar {
  width: 6px;
  height: 6px;
}
::-webkit-scrollbar-track {
  background: #0a0a0a;
}
::-webkit-scrollbar-thumb {
  background: rgba(111, 119, 128, 0.55);
  border-radius: 999px;
}
::-webkit-scrollbar-thumb:hover {
  background: rgba(199, 255, 46, 0.7);
}
OPX_EOF

echo "3/3 Mounting LuxuryBackground at z-0 inside src/App.tsx..."
python3 - << 'PY_EOF'
import re

with open("src/App.tsx", "r", encoding="utf-8") as f:
    code = f.read()

# Add import if missing
imp_line = "import { LuxuryBackground } from './components/LuxuryBackground';"
if imp_line not in code:
    code = code.replace(
        "import { Navbar } from './components/Navbar';",
        f"import {{ Navbar }} from './components/Navbar';\n{imp_line}",
        1,
    )

# Replace the return wrapper up to <Navbar safely (works regardless of prior patches)
new_opening = """return (
    <div className="relative min-h-screen text-[#F7F7F1]">
      <LuxuryBackground />

      <Navbar"""

code, count = re.subn(
    r'return \(\s*<div className="[^"]*">.*?<Navbar',
    new_opening,
    code,
    count=1,
    flags=re.S,
)
if count == 0:
    raise RuntimeError("Could not locate return wrapper before <Navbar in src/App.tsx")

# Ensure <main> sits cleanly above the z-0 background
code = re.sub(
    r'<main[^>]*>',
    '<main className="relative z-10 pb-16">',
    code,
    count=1,
)

with open("src/App.tsx", "w", encoding="utf-8") as f:
    f.write(code)

print("src/App.tsx updated cleanly!")
PY_EOF

echo "Checking TypeScript..."
npx tsc --noEmit

echo "Starting app on port 5173..."
npm run dev
