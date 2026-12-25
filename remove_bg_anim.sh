set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/3 Removing animated background canvas from src/App.tsx..."
python3 - << 'PY_EOF'
import re

with open("src/App.tsx", "r", encoding="utf-8") as f:
    code = f.read()

# Replace the animated fixed background canvas with a clean solid #0A0A0A shell
code = re.sub(
    r'\s*\{/\* Living Futuristic Liquid-Glass Ambient Canvas.*?\*/\}\s*<div className="pointer-events-none fixed inset-0 -z-10[^>]*>.*?</div>\s*',
    '\n      ',
    code,
    flags=re.S,
)
code = code.replace(
    'className="relative min-h-screen text-[#F7F7F1]"',
    'className="min-h-screen bg-[#0A0A0A] text-[#F7F7F1]"',
)
# Also remove any residual view-enter blur animation on tab switch
code = code.replace('className="animate-view-enter pb-16"', 'className="pb-16"')

with open("src/App.tsx", "w", encoding="utf-8") as f:
    f.write(code)
print("App.tsx cleaned.")
PY_EOF

echo "2/3 Cleaning background/loop animations in src/index.css..."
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

/* Clean Liquid Glass Card (no background animation) */
.glass-card {
  background: linear-gradient(
    145deg,
    rgba(247, 247, 241, 0.065) 0%,
    rgba(201, 208, 214, 0.025) 45%,
    rgba(18, 18, 18, 0.78) 100%
  );
  backdrop-filter: blur(22px) saturate(140%);
  -webkit-backdrop-filter: blur(22px) saturate(140%);
  border: 1px solid rgba(201, 208, 214, 0.14);
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.16),
    0 20px 50px -24px rgba(0, 0, 0, 0.9);
  transition: border-color 0.25s ease, box-shadow 0.25s ease;
}

.glass-card-hover:hover {
  border-color: rgba(199, 255, 46, 0.45);
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.22),
    0 24px 60px -24px rgba(0, 0, 0, 0.95);
}

/* Clean Glass Dock Navbar */
.liquid-dock {
  background: rgba(14, 14, 14, 0.86);
  backdrop-filter: blur(24px) saturate(150%);
  -webkit-backdrop-filter: blur(24px) saturate(150%);
  border: 1px solid rgba(201, 208, 214, 0.16);
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.18),
    0 18px 45px -20px rgba(0, 0, 0, 0.95);
}

/* Solid Crisp Acid Lime CTA Button (no shimmer loop) */
.btn-liquid {
  color: #0a0a0a !important;
  background: #c7ff2e;
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.65),
    0 12px 30px -12px rgba(199, 255, 46, 0.42);
  transition: background-color 0.2s ease, transform 0.2s ease, box-shadow 0.2s ease;
}
.btn-liquid:hover {
  background: #d4ff5c;
  transform: translateY(-1px);
  box-shadow: 0 16px 36px -10px rgba(199, 255, 46, 0.52);
}
.btn-liquid:active {
  transform: translateY(0);
}

/* Static crisp lime-silver border for flagship pricing card */
.holo-border {
  border-radius: 1.25rem;
  padding: 1.5px;
  background: linear-gradient(145deg, #c7ff2e 0%, rgba(201, 208, 214, 0.4) 55%, rgba(111, 119, 128, 0.25) 100%);
}
.holo-inner {
  border-radius: calc(1.25rem - 1.5px);
  background: linear-gradient(145deg, #141414 0%, #0d0d0d 100%);
  box-shadow: inset 0 1px 0 0 rgba(247, 247, 241, 0.15);
}

/* Static gradient headline */
.text-aurora {
  background: linear-gradient(90deg, #c7ff2e 0%, #e6ff9e 55%, #f7f7f1 100%);
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
}

/* Clean WhatsApp dark chat background */
.wa-wallpaper {
  background-color: #0e0f0f;
}

/* Subtle static divider under header */
.header-beam {
  height: 1px;
  background: linear-gradient(90deg, transparent, rgba(199, 255, 46, 0.45), rgba(201, 208, 214, 0.25), transparent);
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
  background: rgba(199, 255, 46, 0.65);
}
OPX_EOF

echo "3/3 Removing background orbit rings, scanline, floating & ping animations in components..."
python3 - << 'PY_EOF'
import re

for path in ["src/components/LandingView.tsx", "src/components/Navbar.tsx"]:
    try:
        with open(path, "r", encoding="utf-8") as f:
            code = f.read()
    except FileNotFoundError:
        continue

    # Remove spinning dashed orbit rings & scanline beam divs
    code = re.sub(r'\s*<div[^>]*animate-spin-slow[^>]*/>\n?', '\n', code)
    code = re.sub(r'\s*<div[^>]*animate-spin-slower[^>]*/>\n?', '\n', code)
    code = re.sub(r'\s*<div[^>]*animate-scanline[^>]*/>\n?', '\n', code)

    # Remove ping / float / pulse looping animation utility classes
    for cls in [
        "animate-float-slow ",
        "animate-float-reverse ",
        "animate-float",
        "animate-ping-slow ",
        "animate-ping-slow",
        "animate-pulse-soft",
        "animate-fade-in-up ",
        "animate-fade-in-up",
    ]:
        code = code.replace(cls, "")

    with open(path, "w", encoding="utf-8") as f:
        f.write(code)

print("Components cleaned.")
PY_EOF

echo "Checking TypeScript..."
npx tsc --noEmit

echo "Done! Starting clean Obsidian & Acid Lime app on port 5173..."
npm run dev
