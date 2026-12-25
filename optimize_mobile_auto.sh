set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/5 Updating index.html for native mobile app viewport & safe-area..."
cat << 'OPX_EOF' > index.html
<!doctype html>
<html lang="en" class="dark">
  <head>
    <meta charset="UTF-8" />
    <meta
      name="viewport"
      content="width=device-width, initial-scale=1.0, viewport-fit=cover"
    />
    <meta name="theme-color" content="#0A0A0A" />
    <meta name="apple-mobile-web-app-capable" content="yes" />
    <meta name="apple-mobile-web-app-status-bar-style" content="black-translucent" />
    <meta name="mobile-web-app-capable" content="yes" />
    <meta name="format-detection" content="telephone=no" />
    <title>Opareex WhatsApp AI Agent — 24/7 AI Employee</title>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
      href="https://fonts.googleapis.com/css2?family=Hind+Siliguri:wght@400;500;600;700&family=Inter:wght@400;500;600;700&family=Noto+Sans+Arabic:wght@400;600;700&family=Plus+Jakarta+Sans:wght@500;600;700;800&display=swap"
      rel="stylesheet"
    />
  </head>
  <body class="bg-[#0A0A0A] text-[#F7F7F1] antialiased selection:bg-[#C7FF2E] selection:text-[#0A0A0A]">
    <div id="root"></div>
    <script type="module" src="/src/main.tsx"></script>
  </body>
</html>
OPX_EOF

echo "2/5 Creating automatic phone detector hook (src/hooks/useDeviceMode.ts)..."
mkdir -p src/hooks
cat << 'OPX_EOF' > src/hooks/useDeviceMode.ts
import { useEffect } from 'react';

/**
 * Automatically detects phone/tablet viewport & touch input.
 * Sets data-device="mobile" | "desktop" and data-touch="true" | "false" on <html>
 * so dedicated mobile styles switch live without affecting desktop layout at all.
 */
export function useDeviceMode() {
  useEffect(() => {
    const mq = window.matchMedia('(max-width: 1023px)');
    const touchMq = window.matchMedia('(pointer: coarse)');

    const apply = () => {
      document.documentElement.dataset.device = mq.matches ? 'mobile' : 'desktop';
      document.documentElement.dataset.touch = touchMq.matches ? 'true' : 'false';
    };

    apply();
    mq.addEventListener('change', apply);
    touchMq.addEventListener('change', apply);

    return () => {
      mq.removeEventListener('change', apply);
      touchMq.removeEventListener('change', apply);
    };
  }, []);
}
OPX_EOF

echo "3/5 Wiring useDeviceMode() safely into src/App.tsx..."
python3 - << 'PY_EOF'
with open("src/App.tsx", "r", encoding="utf-8") as f:
    code = f.read()

if "useDeviceMode" not in code:
    code = code.replace(
        "import { useRevealOnScroll, useScrollProgress } from './hooks/useSmoothMotion';",
        "import { useRevealOnScroll, useScrollProgress } from './hooks/useSmoothMotion';\nimport { useDeviceMode } from './hooks/useDeviceMode';",
        1,
    )
    code = code.replace(
        "useScrollProgress(progressRef, activeTab);",
        "useDeviceMode();\n  useScrollProgress(progressRef, activeTab);",
        1,
    )
    with open("src/App.tsx", "w", encoding="utf-8") as f:
        f.write(code)
print("App.tsx wired with auto phone detection.")
PY_EOF

echo "4/5 Adding dedicated native-app Mobile Style System to src/index.css (PC untouched!)..."
python3 - << 'PY_EOF'
with open("src/index.css", "r", encoding="utf-8") as f:
    css = f.read()

marker = "/* === DEDICATED AUTO MOBILE APP THEME (PC UNTOUCHED) === */"
if marker not in css:
    mobile_css = """

/* === DEDICATED AUTO MOBILE APP THEME (PC UNTOUCHED) === */
@media (max-width: 1023px) {
  html,
  body,
  #root,
  main {
    max-width: 100vw !important;
    overflow-x: clip !important;
    -webkit-overflow-scrolling: touch;
  }

  /* Stop iOS focus zoom & eliminate 300ms tap delay / accidental double-tap zoom */
  input,
  select,
  textarea {
    font-size: 16px !important;
    touch-action: manipulation;
  }
  button,
  a,
  label {
    touch-action: manipulation;
  }

  /* Prevent long words/URLs/IDs from cutting off or stretching mobile viewport */
  p, h1, h2, h3, span, a, td, th {
    overflow-wrap: anywhere;
  }

  /* Smooth safe padding & zero edge clipping on mobile top header */
  header.sticky {
    padding-top: max(0.5rem, env(safe-area-inset-top)) !important;
    padding-left: max(0.6rem, env(safe-area-inset-left)) !important;
    padding-right: max(0.6rem, env(safe-area-inset-right)) !important;
  }

  /* Spacious, clean native app main clearance above floating bottom dock */
  main {
    padding-bottom: calc(5.8rem + env(safe-area-inset-bottom)) !important;
  }

  /* Sleek Floating Pill Bottom Navigation Dock (Native App Style) */
  .mobile-bottom-dock {
    left: max(0.6rem, env(safe-area-inset-left)) !important;
    right: max(0.6rem, env(safe-area-inset-right)) !important;
    bottom: max(0.6rem, env(safe-area-inset-bottom)) !important;
    border-radius: 1.5rem !important;
    border: 1px solid var(--border) !important;
    padding: 0.35rem 0.4rem !important;
    background: color-mix(in srgb, var(--surface-solid) 86%, transparent) !important;
    backdrop-filter: blur(16px) saturate(165%) !important;
    -webkit-backdrop-filter: blur(16px) saturate(165%) !important;
    box-shadow:
      0 14px 36px -8px rgba(0, 0, 0, 0.55),
      inset 0 1px 0 rgba(255, 255, 255, 0.16) !important;
  }
  [data-theme-mode="light"] .mobile-bottom-dock {
    background: rgba(255, 255, 255, 0.86) !important;
    border-color: rgba(15, 23, 42, 0.12) !important;
    box-shadow:
      0 12px 30px -10px rgba(15, 23, 42, 0.22),
      inset 0 1px 0 rgba(255, 255, 255, 0.95) !important;
  }
  .mobile-bottom-dock button {
    min-width: 52px !important;
    padding: 0.42rem 0.35rem !important;
    border-radius: 1rem !important;
    font-size: 9.5px !important;
    line-height: 1.2 !important;
  }

  /* Crisp Mobile Card Proportions + Battery-Friendly 60fps Glass */
  .glass-card {
    border-radius: 1.15rem !important;
    backdrop-filter: blur(10px) !important;
    -webkit-backdrop-filter: blur(10px) !important;
  }
  .glass-card-hover:hover {
    transform: none !important;
  }
  .glass-card-hover::after {
    display: none !important;
  }

  /* Remove heavy continuous idle glow/shimmer on phones for super smooth 60fps */
  .btn-liquid::after,
  .nav-tab-active::after {
    display: none !important;
  }
  .holo-border::before {
    animation-duration: 12s !important;
  }

  /* Native Mobile Bottom-Sheet style for Theme & Language modals */
  .fixed.inset-0.z-\\[70\\] {
    align-items: flex-end !important;
    padding: 0 !important;
  }
  .fixed.inset-0.z-\\[70\\] > .glass-card {
    width: 100% !important;
    max-width: 100% !important;
    max-height: 82dvh !important;
    border-radius: 1.75rem 1.75rem 0 0 !important;
    padding-bottom: calc(1.5rem + env(safe-area-inset-bottom)) !important;
    animation: opxSheetUp 0.28s cubic-bezier(0.22, 1, 0.36, 1) both !important;
  }

  /* Smooth horizontal swipe momentum on tables & pill strips */
  .overflow-x-auto,
  .no-scrollbar {
    -webkit-overflow-scrolling: touch;
    overscroll-behavior-x: contain;
  }

  /* Comfortable toast placement above floating mobile bottom dock */
  div[class*="fixed bottom-4 right-4 z-50"] {
    bottom: calc(5.2rem + env(safe-area-inset-bottom)) !important;
    right: 0.75rem !important;
    left: 0.75rem !important;
    width: auto !important;
    max-width: none !important;
  }

  /* Perfect phone fit for OPX-T90X Thermal Printer (even on 320px–375px!) */
  .thermal-modal-overlay {
    padding: max(0.75rem, env(safe-area-inset-top)) 0.5rem calc(5rem + env(safe-area-inset-bottom)) !important;
  }
  .thermal-modal-overlay .printable-receipt > div.px-6 {
    padding-left: 1rem !important;
    padding-right: 1rem !important;
  }
  .thermal-modal-overlay .printable-receipt h2 {
    font-size: 1.05rem !important;
    letter-spacing: 0.08em !important;
  }
  .thermal-modal-overlay .no-print button {
    font-size: 11px !important;
    padding: 0.5rem 0.85rem !important;
  }

  /* Tighter hero/section typography on small phones so nothing wraps awkwardly */
  h1 {
    font-size: clamp(1.65rem, 6.4vw, 2.5rem) !important;
    line-height: 1.14 !important;
  }
  h2 {
    font-size: clamp(1.25rem, 4.8vw, 1.85rem) !important;
    line-height: 1.22 !important;
  }
}

@media (max-width: 380px) {
  .mobile-bottom-dock button {
    min-width: 46px !important;
    font-size: 8.5px !important;
  }
}

@keyframes opxSheetUp {
  0% { transform: translate3d(0, 100%, 0); opacity: 0.7; }
  100% { transform: translate3d(0, 0, 0); opacity: 1; }
}
"""
    with open("src/index.css", "w", encoding="utf-8") as f:
        f.write(css + mobile_css)
print("Dedicated mobile-only design system added.")
PY_EOF

echo "5/5 Running strict TypeScript check + Production Vite build..."
npx tsc --noEmit
npm run build

echo "DONE! Mobile optimized (PC untouched) & build verified!"
echo "Deploy to Vercel with:"
echo "  cd /workspaces/WTp-Demo && git add . && git commit -m 'auto mobile-app responsive style optimization' && git push"
