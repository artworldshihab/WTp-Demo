set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/4 Updating index.html & tailwind.config.js..."

cat << 'OPX_EOF' > index.html
<!doctype html>
<html lang="en" class="dark">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Opareex WhatsApp AI Agent — 24/7 AI Employee</title>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
      href="https://fonts.googleapis.com/css2?family=Hind+Siliguri:wght@400;500;600;700&family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@500;600;700;800&display=swap"
      rel="stylesheet"
    />
  </head>
  <body class="bg-[#0A0A0A] text-[#F7F7F1] antialiased selection:bg-[#C7FF2E] selection:text-[#0A0A0A]">
    <div id="root"></div>
    <script type="module" src="/src/main.tsx"></script>
  </body>
</html>
OPX_EOF

cat << 'OPX_EOF' > tailwind.config.js
/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{js,ts,jsx,tsx}'],
  theme: {
    extend: {
      fontFamily: {
        sans: ['"Plus Jakarta Sans"', 'Inter', '"Hind Siliguri"', 'system-ui', 'sans-serif'],
        bn: ['"Hind Siliguri"', '"Plus Jakarta Sans"', 'sans-serif'],
      },
      colors: {
        obsidian: '#0A0A0A',
        limevolt: '#C7FF2E',
        ivory: '#F7F7F1',
        mist: '#C9D0D6',
        steel: '#6F7780',
      },
      animation: {
        'fade-in-up': 'fadeInUp 0.55s cubic-bezier(0.16, 1, 0.3, 1) forwards',
        'view-enter': 'viewEnter 0.5s cubic-bezier(0.16, 1, 0.3, 1) forwards',
        'slide-in-right': 'slideInRight 0.38s cubic-bezier(0.16, 1, 0.3, 1) forwards',
        'float': 'floatY 6s ease-in-out infinite',
        'float-slow': 'floatY 9s ease-in-out infinite',
        'float-reverse': 'floatYReverse 8s ease-in-out infinite',
        'gradient-x': 'gradientX 6s ease infinite',
        'pulse-soft': 'pulseSoft 4s ease-in-out infinite',
        'orb-1': 'orbDrift1 18s ease-in-out infinite',
        'orb-2': 'orbDrift2 22s ease-in-out infinite',
        'orb-3': 'orbDrift3 26s ease-in-out infinite',
        'orb-4': 'orbDrift4 20s ease-in-out infinite',
        'spin-slow': 'spin 18s linear infinite',
        'spin-slower': 'spin 30s linear infinite reverse',
        'shimmer-sweep': 'shimmerSweep 3.8s ease-in-out infinite',
        'scanline': 'scanline 5.5s linear infinite',
        'ping-slow': 'pingSlow 2.6s cubic-bezier(0, 0, 0.2, 1) infinite',
      },
      keyframes: {
        fadeInUp: {
          '0%': { opacity: '0', transform: 'translateY(16px) scale(0.985)', filter: 'blur(4px)' },
          '100%': { opacity: '1', transform: 'translateY(0) scale(1)', filter: 'blur(0)' },
        },
        viewEnter: {
          '0%': { opacity: '0', transform: 'translateY(12px) scale(0.992)', filter: 'blur(6px)' },
          '100%': { opacity: '1', transform: 'translateY(0) scale(1)', filter: 'blur(0)' },
        },
        slideInRight: {
          '0%': { opacity: '0', transform: 'translateX(26px) scale(0.96)' },
          '100%': { opacity: '1', transform: 'translateX(0) scale(1)' },
        },
        floatY: {
          '0%, 100%': { transform: 'translateY(0px)' },
          '50%': { transform: 'translateY(-12px)' },
        },
        floatYReverse: {
          '0%, 100%': { transform: 'translateY(0px) rotate(0deg)' },
          '50%': { transform: 'translateY(10px) rotate(1.5deg)' },
        },
        gradientX: {
          '0%, 100%': { backgroundPosition: '0% 50%' },
          '50%': { backgroundPosition: '100% 50%' },
        },
        pulseSoft: {
          '0%, 100%': { opacity: '0.45' },
          '50%': { opacity: '0.9' },
        },
        orbDrift1: {
          '0%, 100%': { transform: 'translate3d(0, 0, 0) scale(1)' },
          '33%': { transform: 'translate3d(90px, -60px, 0) scale(1.12)' },
          '66%': { transform: 'translate3d(-60px, 70px, 0) scale(0.92)' },
        },
        orbDrift2: {
          '0%, 100%': { transform: 'translate3d(0, 0, 0) scale(1)' },
          '33%': { transform: 'translate3d(-80px, 80px, 0) scale(1.15)' },
          '66%': { transform: 'translate3d(70px, -50px, 0) scale(0.9)' },
        },
        orbDrift3: {
          '0%, 100%': { transform: 'translate3d(0, 0, 0) scale(1)' },
          '50%': { transform: 'translate3d(110px, 60px, 0) scale(1.18)' },
        },
        orbDrift4: {
          '0%, 100%': { transform: 'translate3d(0, 0, 0) scale(0.95)' },
          '50%': { transform: 'translate3d(-90px, -70px, 0) scale(1.15)' },
        },
        shimmerSweep: {
          '0%': { transform: 'translateX(-140%) skewX(-22deg)' },
          '55%, 100%': { transform: 'translateX(240%) skewX(-22deg)' },
        },
        scanline: {
          '0%': { transform: 'translateY(-100%)', opacity: '0' },
          '15%, 85%': { opacity: '0.55' },
          '100%': { transform: 'translateY(420px)', opacity: '0' },
        },
        pingSlow: {
          '75%, 100%': { transform: 'scale(2.2)', opacity: '0' },
        },
      },
    },
  },
  plugins: [],
};
OPX_EOF

echo "2/4 Writing Obsidian (#0A0A0A) + Acid Lime (#C7FF2E) Liquid Glass CSS..."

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
}

/* Futuristic architectural grid */
.cyber-grid {
  background-image:
    linear-gradient(to right, rgba(201, 208, 214, 0.045) 1px, transparent 1px),
    linear-gradient(to bottom, rgba(201, 208, 214, 0.045) 1px, transparent 1px);
  background-size: 56px 56px;
  mask-image: radial-gradient(ellipse 85% 65% at 50% 18%, #000 35%, transparent 100%);
  -webkit-mask-image: radial-gradient(ellipse 85% 65% at 50% 18%, #000 35%, transparent 100%);
}

.star-dots {
  background-image: radial-gradient(rgba(199, 255, 46, 0.28) 1px, transparent 1px);
  background-size: 48px 48px;
  opacity: 0.2;
}

/* Ultra-Luxury Frosted Obsidian Liquid Glass */
.glass-card {
  background: linear-gradient(
    142deg,
    rgba(247, 247, 241, 0.075) 0%,
    rgba(201, 208, 214, 0.032) 40%,
    rgba(10, 10, 10, 0.56) 100%
  );
  backdrop-filter: blur(28px) saturate(165%) brightness(1.04);
  -webkit-backdrop-filter: blur(28px) saturate(165%) brightness(1.04);
  border: 1px solid rgba(201, 208, 214, 0.16);
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.22),
    inset 0 -1px 0 0 rgba(111, 119, 128, 0.1),
    0 24px 60px -24px rgba(0, 0, 0, 0.9);
  transition: border-color 0.32s ease, box-shadow 0.32s ease, background 0.32s ease, transform 0.32s cubic-bezier(0.16, 1, 0.3, 1);
}

/* Hover with Acid Lime refractive shimmer sweep */
.glass-card-hover {
  position: relative;
  overflow: hidden;
  transition: transform 0.36s cubic-bezier(0.16, 1, 0.3, 1), border-color 0.32s ease, box-shadow 0.36s ease;
}
.glass-card-hover::before {
  content: '';
  position: absolute;
  inset: 0;
  background: linear-gradient(
    115deg,
    transparent 20%,
    rgba(247, 247, 241, 0.11) 46%,
    rgba(199, 255, 46, 0.12) 54%,
    transparent 72%
  );
  transform: translateX(-140%) skewX(-18deg);
  transition: transform 0.72s cubic-bezier(0.16, 1, 0.3, 1);
  pointer-events: none;
}
.glass-card-hover:hover {
  transform: translateY(-5px) scale(1.012);
  border-color: rgba(199, 255, 46, 0.48);
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.3),
    0 28px 70px -22px rgba(0, 0, 0, 0.92),
    0 0 36px -14px rgba(199, 255, 46, 0.35);
}
.glass-card-hover:hover::before {
  transform: translateX(150%) skewX(-18deg);
}

/* Floating Liquid Glass Dock Navbar */
.liquid-dock {
  background: linear-gradient(
    135deg,
    rgba(20, 22, 22, 0.72) 0%,
    rgba(10, 10, 10, 0.58) 100%
  );
  backdrop-filter: blur(32px) saturate(185%);
  -webkit-backdrop-filter: blur(32px) saturate(185%);
  border: 1px solid rgba(201, 208, 214, 0.18);
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.22),
    inset 0 -1px 0 0 rgba(199, 255, 46, 0.1),
    0 20px 55px -20px rgba(0, 0, 0, 0.95);
}

/* Glossy Acid Lime CTA Button (Crisp Obsidian text!) */
.btn-liquid {
  position: relative;
  overflow: hidden;
  color: #0a0a0a !important;
  background: linear-gradient(125deg, #d7ff62 0%, #c7ff2e 50%, #b4ef18 100%);
  background-size: 200% 200%;
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.8),
    inset 0 -2px 6px 0 rgba(10, 10, 10, 0.16),
    0 16px 40px -10px rgba(199, 255, 46, 0.52);
  transition: transform 0.28s cubic-bezier(0.16, 1, 0.3, 1), box-shadow 0.28s ease;
  animation: gradientX 5s ease infinite;
}
.btn-liquid::after {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  width: 48%;
  height: 100%;
  background: linear-gradient(
    90deg,
    transparent,
    rgba(247, 247, 241, 0.58),
    transparent
  );
  animation: shimmerSweep 3.8s ease-in-out infinite;
  pointer-events: none;
}
.btn-liquid:hover {
  transform: translateY(-2px) scale(1.02);
  box-shadow:
    inset 0 1px 0 0 rgba(247, 247, 241, 0.95),
    0 22px 52px -8px rgba(199, 255, 46, 0.7),
    0 0 28px -8px rgba(247, 247, 241, 0.35);
}
.btn-liquid:active {
  transform: translateY(0) scale(0.985);
}

/* Rotating Acid Lime / Silver / Steel Holographic Border */
.holo-border {
  position: relative;
  border-radius: 1.25rem;
  padding: 1.5px;
  background: conic-gradient(
    from var(--holo-angle),
    #c7ff2e,
    #f7f7f1,
    #6f7780,
    #c9d0d6,
    rgba(10, 10, 10, 0.5),
    #c7ff2e
  );
  animation: spinHolo 7s linear infinite;
  box-shadow:
    0 0 58px -18px rgba(199, 255, 46, 0.45),
    0 0 42px -24px rgba(201, 208, 214, 0.35);
}
@keyframes spinHolo {
  to {
    --holo-angle: 360deg;
  }
}

.holo-inner {
  border-radius: calc(1.25rem - 1.5px);
  background: linear-gradient(
    145deg,
    rgba(22, 24, 22, 0.88) 0%,
    rgba(10, 10, 10, 0.94) 100%
  );
  backdrop-filter: blur(28px) saturate(165%);
  -webkit-backdrop-filter: blur(28px) saturate(165%);
  box-shadow: inset 0 1px 0 0 rgba(247, 247, 241, 0.22);
}

/* Animated luxury gradient headline using exact palette */
.text-aurora {
  background: linear-gradient(
    90deg,
    #c7ff2e 0%,
    #f7f7f1 32%,
    #c9d0d6 55%,
    #c7ff2e 82%,
    #f7f7f1 100%
  );
  background-size: 220% auto;
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
  animation: gradientX 6.5s linear infinite;
}

/* Obsidian Liquid Glass Chat Wallpaper */
.wa-wallpaper {
  background:
    radial-gradient(circle at 20% 20%, rgba(199, 255, 46, 0.065), transparent 45%),
    radial-gradient(circle at 82% 78%, rgba(201, 208, 214, 0.06), transparent 45%),
    radial-gradient(rgba(201, 208, 214, 0.055) 1px, transparent 1px),
    rgba(10, 10, 10, 0.78);
  background-size: 100% 100%, 100% 100%, 24px 24px, 100% 100%;
  backdrop-filter: blur(18px);
  -webkit-backdrop-filter: blur(18px);
}

/* Animated lime-silver laser line under Navbar */
.header-beam {
  height: 1px;
  background: linear-gradient(
    90deg,
    transparent 0%,
    rgba(111, 119, 128, 0.5) 20%,
    rgba(199, 255, 46, 0.85) 50%,
    rgba(247, 247, 241, 0.7) 70%,
    transparent 100%
  );
  background-size: 200% 100%;
  animation: gradientX 5s linear infinite;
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
  background: linear-gradient(180deg, rgba(199, 255, 46, 0.65), rgba(111, 119, 128, 0.65));
  border-radius: 999px;
}

@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
  }
}
OPX_EOF

echo "3/4 Applying exact palette across Navbar, LandingView, App & all 7 screens..."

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
          <button
            onClick={() => onSelect('landing')}
            className="group flex shrink-0 items-center gap-2.5 text-left"
          >
            <div className="relative flex h-9 w-9 items-center justify-center rounded-xl bg-[#C7FF2E] shadow-[0_0_24px_-4px_rgba(199,255,46,0.55)] transition-transform duration-300 group-hover:scale-105 group-hover:rotate-3">
              <Bot className="h-5 w-5 text-[#0A0A0A]" />
              <span className="absolute -right-0.5 -top-0.5 flex h-2.5 w-2.5">
                <span className="absolute inline-flex h-full w-full animate-ping-slow rounded-full bg-[#C7FF2E] opacity-80" />
                <span className="relative inline-flex h-2.5 w-2.5 rounded-full border border-[#0A0A0A] bg-[#F7F7F1]" />
              </span>
            </div>
            <div className="hidden xl:block">
              <p className="text-sm font-bold leading-none tracking-tight text-[#F7F7F1]">
                Opareex WhatsApp AI
              </p>
              <p className="mt-1 text-[11px] font-medium leading-none text-[#6F7780]">
                24/7 AI Employee • <span className="text-[#C7FF2E]">Live Demo</span>
              </p>
            </div>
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
                  className={`relative flex shrink-0 items-center gap-1.5 rounded-lg px-2.5 py-1.5 text-xs font-semibold transition-all duration-300 sm:px-3 sm:py-2 ${
                    active
                      ? 'bg-[#C7FF2E] text-[#0A0A0A] shadow-[0_6px_22px_-4px_rgba(199,255,46,0.6),inset_0_1px_0_rgba(247,247,241,0.7)]'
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
                            ? 'bg-[#F7F7F1] text-[#0A0A0A] shadow-[0_0_12px_rgba(247,247,241,0.65)]'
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
            className="hidden shrink-0 items-center gap-1.5 rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] px-3 py-2 text-xs font-medium text-[#C9D0D6] backdrop-blur-md transition hover:border-[#C7FF2E]/60 hover:bg-[#C7FF2E]/10 hover:text-[#F7F7F1] lg:flex"
          >
            <RotateCcw className="h-3.5 w-3.5" />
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

interface LandingViewProps {
  onNavigate: (tab: ViewTab) => void;
  onFreeDemo: () => void;
}

const FEATURES = [
  {
    icon: Bot,
    title: '24/7 AI Replies',
    desc: 'Replies automatically on WhatsApp, Instagram DM & Website chat in Bangla, Banglish, or English.',
  },
  {
    icon: CalendarCheck,
    title: 'Zero Double Booking',
    desc: 'Offers free slot buttons tied to services, staff & hours. Locks slots in one tap.',
  },
  {
    icon: ShoppingBag,
    title: 'Order Taking & Read-back',
    desc: 'Collects item, variant & address, reads the order back before confirming, and logs it cleanly.',
  },
  {
    icon: CreditCard,
    title: 'bKash / Nagad Advance Links',
    desc: 'Sends instant advance payment instructions to cut fake bookings and no-shows.',
  },
  {
    icon: RefreshCcw,
    title: 'Smart Reminders & Follow-up',
    desc: 'Confirm, 1-day before, 2-hour before, due alerts, and post-service Google review requests.',
  },
  {
    icon: Inbox,
    title: 'Unified CRM Inbox',
    desc: 'Every chat, booking, order, tag & customer note inside one calm owner screen.',
  },
  {
    icon: UserCheck,
    title: 'Safe Human Handoff',
    desc: 'Complaints, medical questions, or payment disputes pause AI and notify your team with a summary.',
  },
  {
    icon: Sparkles,
    title: 'Voice Note & Photo Ready',
    desc: 'Handles voice/screenshot messages politely and flags human verification whenever unsure.',
  },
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
            <div className="inline-flex items-center gap-2 rounded-full border border-[#C7FF2E]/35 bg-[#C7FF2E]/10 px-4 py-1.5 text-xs font-semibold text-[#C7FF2E] shadow-[0_0_24px_-8px_rgba(199,255,46,0.5)] backdrop-blur-xl">
              <span className="relative flex h-2 w-2">
                <span className="absolute inline-flex h-full w-full animate-ping-slow rounded-full bg-[#C7FF2E]" />
                <span className="relative inline-flex h-2 w-2 rounded-full bg-[#C7FF2E]" />
              </span>
              Opareex • Next-Gen WhatsApp AI Platform
            </div>

            <h1 className="mt-6 text-4xl font-extrabold leading-[1.07] tracking-tight text-[#F7F7F1] sm:text-5xl lg:text-6xl">
              Your AI employee on WhatsApp.{' '}
              <span className="text-aurora">
                Booking, order, reminder — automatic, 24/7.
              </span>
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
                <Zap className="h-4 w-4" />
                Free Demo First
                <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-1" />
              </button>
              <button
                onClick={() => onNavigate('dashboard')}
                className="glass-card inline-flex items-center gap-2 rounded-2xl px-6 py-3.5 text-sm font-semibold text-[#F7F7F1] transition hover:border-[#C7FF2E]/55 hover:bg-[#C7FF2E]/10"
              >
                Explore App Dashboard
              </button>
              <button
                onClick={() => onNavigate('agent')}
                className="inline-flex items-center gap-1.5 px-3 py-2 text-sm font-semibold text-[#C7FF2E] transition hover:text-[#F7F7F1]"
              >
                Test AI Chat Live →
              </button>
            </div>

            <div className="mt-8 flex flex-wrap gap-x-3 gap-y-2.5 text-xs font-medium text-[#C9D0D6]">
              <span className="inline-flex items-center gap-1.5 rounded-full border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-1 backdrop-blur-md">
                <Check className="h-3.5 w-3.5 text-[#C7FF2E]" /> Bangla/Banglish + EN
              </span>
              <span className="inline-flex items-center gap-1.5 rounded-full border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-1 backdrop-blur-md">
                <Check className="h-3.5 w-3.5 text-[#C7FF2E]" /> Done-for-you setup
              </span>
              <span className="inline-flex items-center gap-1.5 rounded-full border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-1 backdrop-blur-md">
                <Check className="h-3.5 w-3.5 text-[#C7FF2E]" /> Meta WhatsApp API ready
              </span>
            </div>
          </div>

          {/* Floating Obsidian & Acid Lime Phone Mockup */}
          <div className="relative lg:col-span-5">
            <div className="pointer-events-none absolute left-1/2 top-1/2 h-[420px] w-[420px] -translate-x-1/2 -translate-y-1/2 rounded-full border border-dashed border-[#C7FF2E]/25 animate-spin-slow" />
            <div className="pointer-events-none absolute left-1/2 top-1/2 h-[480px] w-[480px] -translate-x-1/2 -translate-y-1/2 rounded-full border border-[#C9D0D6]/15 animate-spin-slower" />

            <div className="glass-card pointer-events-none absolute -left-2 top-8 z-20 hidden rounded-2xl px-3.5 py-2 text-[11px] font-bold text-[#C7FF2E] animate-float sm:block">
              <span className="mr-1.5 inline-block h-1.5 w-1.5 rounded-full bg-[#C7FF2E]" />
              AI Latency • 1.8s
            </div>
            <div className="glass-card pointer-events-none absolute -right-2 bottom-16 z-20 hidden rounded-2xl px-3.5 py-2 text-[11px] font-bold text-[#F7F7F1] animate-float-reverse sm:block">
              bKash Auto-Link Active ✅
            </div>

            <div className="relative z-10 mx-auto max-w-[365px] animate-float-slow overflow-hidden rounded-[2.2rem] border border-[#C9D0D6]/25 bg-[#0A0A0A]/70 p-1.5 shadow-[0_40px_100px_-20px_rgba(0,0,0,0.95),0_0_60px_-20px_rgba(199,255,46,0.3)] backdrop-blur-2xl">
              <div className="relative overflow-hidden rounded-[1.85rem] border border-[#C9D0D6]/15 bg-[#0A0A0A]/92">
                <div className="pointer-events-none absolute inset-x-0 top-0 z-20 h-20 bg-gradient-to-b from-transparent via-[#C7FF2E]/10 to-transparent animate-scanline" />

                <div className="flex items-center justify-between border-b border-[#C9D0D6]/15 bg-[#F7F7F1]/[0.05] px-4 py-3 backdrop-blur-xl">
                  <div className="flex items-center gap-2.5">
                    <div className="flex h-8 w-8 items-center justify-center rounded-full bg-[#C7FF2E] text-xs font-extrabold text-[#0A0A0A] shadow-[0_0_16px_rgba(199,255,46,0.45)]">
                      SS
                    </div>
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
                  <div className="max-w-[85%] self-end rounded-2xl rounded-tr-sm border border-[#C7FF2E]/30 bg-[#1B2410] px-3 py-2 text-[#F7F7F1] shadow-lg backdrop-blur-md">
                    <p>Apu party makeup er price koto? Ajke slot ache?</p>
                    <div className="mt-1 flex justify-end gap-1 text-[9px] text-[#C9D0D6]/80">
                      <span>02:14 PM</span>
                      <CheckCheck className="h-3 w-3 text-[#C7FF2E]" />
                    </div>
                  </div>

                  {demoStep >= 1 && (
                    <div className="max-w-[92%] self-start rounded-2xl rounded-tl-sm border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.08] px-3 py-2 text-[#F7F7F1] shadow-lg backdrop-blur-xl animate-fade-in-up">
                      <p>
                        Party Makeup <strong className="text-[#C7FF2E]">৳3,500</strong> (60 min). Ajker free slot gulo:
                      </p>
                      <div className="mt-2 flex flex-wrap gap-1.5">
                        <button
                          onClick={() => setDemoStep(2)}
                          className="rounded-lg border border-[#C7FF2E]/50 bg-[#C7FF2E]/15 px-2.5 py-1 text-[11px] font-semibold text-[#C7FF2E] transition hover:bg-[#C7FF2E] hover:text-[#0A0A0A]"
                        >
                          Today • 04:00 PM
                        </button>
                        <button
                          onClick={() => setDemoStep(2)}
                          className="rounded-lg border border-[#C9D0D6]/25 bg-[#F7F7F1]/[0.06] px-2.5 py-1 text-[11px] font-semibold text-[#C9D0D6] hover:border-[#C7FF2E]/50 hover:text-[#F7F7F1]"
                        >
                          Today • 06:00 PM
                        </button>
                      </div>
                    </div>
                  )}

                  {demoStep >= 2 && (
                    <div className="max-w-[75%] self-end rounded-2xl rounded-tr-sm border border-[#C7FF2E]/30 bg-[#1B2410] px-3 py-1.5 text-[#F7F7F1] shadow animate-fade-in-up">
                      Today • 04:00 PM book korun
                    </div>
                  )}

                  {demoStep >= 3 && (
                    <div className="max-w-[94%] self-start rounded-2xl rounded-tl-sm border border-[#C7FF2E]/35 bg-gradient-to-br from-[#C7FF2E]/15 to-[#F7F7F1]/[0.06] px-3 py-2.5 text-[#F7F7F1] shadow-xl backdrop-blur-xl animate-fade-in-up">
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
            {FEATURES.map((f) => {
              const Icon = f.icon;
              return (
                <div key={f.title} className="glass-card glass-card-hover rounded-2xl p-5">
                  <div className="flex h-11 w-11 items-center justify-center rounded-xl border border-[#C7FF2E]/30 bg-[#C7FF2E]/12 text-[#C7FF2E]">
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
          {INDUSTRIES.map((ind) => {
            const Icon = ind.icon;
            return (
              <div key={ind.name} className="glass-card glass-card-hover flex items-center gap-4 rounded-2xl p-5">
                <div className="flex h-12 w-12 shrink-0 items-center justify-center rounded-2xl border border-[#C9D0D6]/25 bg-[#F7F7F1]/[0.06] text-[#C7FF2E]">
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
            {/* Rotating Acid-Lime & Silver Holographic Border Card */}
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
                className="mt-7 w-full rounded-xl border border-[#C9D0D6]/30 bg-[#F7F7F1]/[0.08] py-3.5 text-sm font-bold text-[#F7F7F1] backdrop-blur-md transition hover:border-[#C7FF2E] hover:bg-[#C7FF2E] hover:text-[#0A0A0A]"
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
                  <div className="border-t border-[#C9D0D6]/12 px-5 pb-4 pt-3 text-sm leading-relaxed text-[#C9D0D6] animate-fade-in-up">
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
        <div className="mx-auto flex max-w-7xl flex-col items-center justify-between gap-3 px-4 py-8 text-center sm:flex-row sm:px-6 sm:text-left">
          <div>
            <p className="text-sm font-bold text-[#F7F7F1]">Opareex WhatsApp AI Agent</p>
            <p className="text-xs text-[#6F7780]">
              Obsidian & Acid Lime Liquid Glass Edition • Meta WhatsApp API ready
            </p>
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

echo "4/4 Remapping all app screens & ambient orbs to exact 5-color palette..."

python3 - << 'PY_EOF'
import glob, re

# First update App.tsx ambient canvas strictly to #0A0A0A, #C7FF2E, #C9D0D6, #6F7780
with open("src/App.tsx", "r", encoding="utf-8") as f:
    app_code = f.read()

old_orbs = re.search(
    r'<div className="pointer-events-none fixed inset-0 -z-10 overflow-hidden bg-\[#[^\]]+\]">.*?</div>\s*\n\s*<Navbar',
    app_code,
    flags=re.S,
)
if old_orbs:
    new_orbs = '''<div className="pointer-events-none fixed inset-0 -z-10 overflow-hidden bg-[#0A0A0A]">
        <div className="cyber-grid absolute inset-0" />
        <div className="star-dots absolute inset-0" />
        <div className="absolute -left-24 -top-24 h-[520px] w-[520px] rounded-full bg-[#C7FF2E]/16 blur-[140px] mix-blend-screen animate-orb-1" />
        <div className="absolute -right-28 top-[12%] h-[560px] w-[560px] rounded-full bg-[#C9D0D6]/14 blur-[150px] mix-blend-screen animate-orb-2" />
        <div className="absolute bottom-[-120px] left-[22%] h-[480px] w-[620px] rounded-full bg-[#6F7780]/18 blur-[150px] mix-blend-screen animate-orb-3" />
        <div className="absolute bottom-[16%] right-[18%] h-[340px] w-[340px] rounded-full bg-[#C7FF2E]/10 blur-[130px] mix-blend-screen animate-orb-4" />
        <div className="absolute inset-0 bg-gradient-to-b from-transparent via-[#0A0A0A]/25 to-[#0A0A0A]/80" />
      </div>

      <Navbar'''
    app_code = app_code[:old_orbs.start()] + new_orbs + app_code[old_orbs.end():]
    with open("src/App.tsx", "w", encoding="utf-8") as f:
        f.write(app_code)

targets = [
    "src/App.tsx",
    "src/data/templates.ts",
    "src/components/DashboardView.tsx",
    "src/components/InboxCrmView.tsx",
    "src/components/BookingView.tsx",
    "src/components/OrdersView.tsx",
    "src/components/AgentSetupView.tsx",
    "src/components/WebsiteQrView.tsx",
    "src/components/ReportsView.tsx",
    "src/components/ToastContainer.tsx",
]

replacements = [
    # Base dark backgrounds
    ("#0B1220", "#0A0A0A"),
    ("#050814", "#0A0A0A"),
    ("#080E1A", "#0A0A0A"),
    ("#060C18", "#0A0A0A"),
    ("#0B141A", "#0A0A0A"),
    ("#0F182B", "#121414"),
    ("#1F2C34", "#151717"),
    ("#202C33", "#161818"),
    ("#2A2230", "#1E201D"),
    ("#005C4B", "#1B2410"),
    ("#E9EDEF", "#F7F7F1"),

    # Brand primary: Orange -> Acid Lime #C7FF2E
    ("#FF7A1A", "#C7FF2E"),
    ("hover:bg-orange-500", "hover:bg-[#b5eb1d]"),
    ("hover:text-orange-300", "hover:text-[#F7F7F1]"),
    ("bg-orange-500/", "bg-[#C7FF2E]/"),
    ("text-orange-200", "text-[#C7FF2E]"),
    ("text-orange-300", "text-[#C7FF2E]"),
    ("text-orange-50", "text-[#F7F7F1]"),
    ("border-orange-400/", "border-[#C7FF2E]/"),

    # Secondary accents -> Cool Silver #C9D0D6 / Acid Lime #C7FF2E
    ("hover:bg-teal-400", "hover:bg-[#d6dde3]"),
    ("hover:text-teal-300", "hover:text-[#F7F7F1]"),
    ("hover:text-teal-200", "hover:text-[#F7F7F1]"),
    ("#14B8A6", "#C7FF2E"),
    ("#2dd4bf", "#C7FF2E"),
    ("#5eead4", "#C9D0D6"),
    ("bg-teal-500/", "bg-[#C9D0D6]/"),
    ("text-teal-300", "text-[#C9D0D6]"),
    ("text-teal-200", "text-[#C9D0D6]"),
    ("text-teal-100", "text-[#F7F7F1]"),
    ("border-teal-500/", "border-[#C9D0D6]/"),

    # Neutral cool silver / steel harmony
    ("bg-sky-500/", "bg-[#C9D0D6]/"),
    ("bg-sky-400", "bg-[#C9D0D6]"),
    ("text-sky-400", "text-[#C9D0D6]"),
    ("text-sky-300", "text-[#C9D0D6]"),
    ("text-sky-200", "text-[#C9D0D6]"),
    ("border-sky-400/", "border-[#C9D0D6]/"),

    ("bg-indigo-500/", "bg-[#6F7780]/"),
    ("text-indigo-300", "text-[#C9D0D6]"),
    ("border-indigo-500/", "border-[#6F7780]/"),

    ("bg-pink-500/", "bg-[#C9D0D6]/"),
    ("text-pink-300", "text-[#F7F7F1]"),

    ("bg-emerald-500/", "bg-[#C7FF2E]/"),
    ("text-emerald-300", "text-[#C7FF2E]"),
    ("text-emerald-200", "text-[#C7FF2E]"),
    ("text-emerald-50", "text-[#F7F7F1]"),
    ("border-emerald-400/", "border-[#C7FF2E]/"),

    ("bg-amber-400/", "bg-[#C7FF2E]/"),
    ("bg-amber-400", "bg-[#C7FF2E]"),
    ("text-amber-300", "text-[#C7FF2E]"),
    ("text-amber-200", "text-[#C7FF2E]"),
    ("border-amber-400/", "border-[#C7FF2E]/"),

    # Slate -> Mist Silver #C9D0D6 & Steel #6F7780
    ("text-slate-200", "text-[#C9D0D6]"),
    ("text-slate-300", "text-[#C9D0D6]"),
    ("text-slate-400", "text-[#6F7780]"),
    ("text-slate-500", "text-[#6F7780]"),
    ("text-slate-800", "text-[#0A0A0A]"),
    ("placeholder-slate-500", "placeholder-[#6F7780]"),
    ("bg-slate-400", "bg-[#6F7780]"),
    ("bg-slate-500/", "bg-[#6F7780]/"),
    ("border-slate-400/", "border-[#6F7780]/"),

    # Pure white -> Warm Ivory #F7F7F1
    ("bg-white/[", "bg-[#F7F7F1]/["),
    ("bg-white/10", "bg-[#C9D0D6]/12"),
    ("bg-white/5", "bg-[#F7F7F1]/[0.05]"),
    ("border-white/15", "border-[#C9D0D6]/20"),
    ("border-white/10", "border-[#C9D0D6]/14"),
    ("border-white/20", "border-[#C9D0D6]/25"),
    ("border-white/25", "border-[#C9D0D6]/30"),
    ("bg-gradient-to-r from-[#14B8A6] to-[#FF7A1A]", "bg-gradient-to-r from-[#C9D0D6] to-[#C7FF2E]"),
]

for path in targets:
    try:
        with open(path, "r", encoding="utf-8") as f:
            code = f.read()
    except FileNotFoundError:
        continue

    # Contrast safety BEFORE replacing #FF7A1A -> #C7FF2E:
    # Any solid orange button/badge with text-white gets crisp #0A0A0A text on lime!
    code = re.sub(r'(bg-\[#FF7A1A\][^"\'`]*?)text-white', r'\1text-[#0A0A0A]', code)
    code = re.sub(r'text-white([^"\'`]*?bg-\[#FF7A1A\])', r'text-[#0A0A0A]\1', code)

    for old, new in replacements:
        code = code.replace(old, new)

    # Remap remaining text-white to warm ivory #F7F7F1
    code = code.replace("text-white", "text-[#F7F7F1]")

    # Keep crisp contrast on any solid #C7FF2E badge/button that might still have ivory text
    code = re.sub(r'(bg-\[#C7FF2E\](?![/])[^"\'`]*?)text-\[#F7F7F1\]', r'\1text-[#0A0A0A]', code)

    # Fix WebsiteQrView QR plate to Ivory #F7F7F1
    if "WebsiteQrView" in path:
        code = code.replace("bg-white p-3.5", "bg-[#F7F7F1] p-3.5")

    with open(path, "w", encoding="utf-8") as f:
        f.write(code)

print("All files re-themed to exact 5-color palette!")
PY_EOF

echo "Verifying TypeScript..."
npx tsc --noEmit

echo "Starting Obsidian & Acid Lime Liquid Glass app on port 5173..."
npm run dev
