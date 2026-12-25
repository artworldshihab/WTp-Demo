set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run this from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/5 Checking TypeScript dueId safety..."
grep -q "dueId?: string;" src/types.ts || sed -i 's/orderId?: string;/orderId?: string;\n  dueId?: string;/' src/types.ts

echo "2/5 Upgrading tailwind.config.js with futuristic animations..."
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
        navy: '#050814',
        brand: {
          orange: '#FF7A1A',
          teal: '#14B8A6',
        },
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
        'glow-breathe': 'glowBreathe 4.5s ease-in-out infinite',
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
          '0%, 100%': { opacity: '0.5' },
          '50%': { opacity: '0.95' },
        },
        orbDrift1: {
          '0%, 100%': { transform: 'translate3d(0, 0, 0) scale(1)' },
          '33%': { transform: 'translate3d(90px, -60px, 0) scale(1.12)' },
          '66%': { transform: 'translate3d(-60px, 70px, 0) scale(0.92)' },
        },
        orbDrift2: {
          '0%, 100%': { transform: 'translate3d(0, 0, 0) scale(1)' },
          '33%': { transform: 'translate3d(-80px, 80px, 0) scale(1.16)' },
          '66%': { transform: 'translate3d(70px, -50px, 0) scale(0.9)' },
        },
        orbDrift3: {
          '0%, 100%': { transform: 'translate3d(0, 0, 0) scale(1)' },
          '50%': { transform: 'translate3d(110px, 60px, 0) scale(1.2)' },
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
          '15%, 85%': { opacity: '0.5' },
          '100%': { transform: 'translateY(420px)', opacity: '0' },
        },
        pingSlow: {
          '75%, 100%': { transform: 'scale(2.2)', opacity: '0' },
        },
        glowBreathe: {
          '0%, 100%': { boxShadow: '0 0 28px -8px rgba(255,122,26,0.35), inset 0 1px 0 rgba(255,255,255,0.22)' },
          '50%': { boxShadow: '0 0 46px -4px rgba(20,184,166,0.45), inset 0 1px 0 rgba(255,255,255,0.34)' },
        },
      },
    },
  },
  plugins: [],
};
OPX_EOF

echo "3/5 Upgrading src/index.css with ultra-luxury Liquid Glass system..."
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
  html {
    background-color: #050814;
    scroll-behavior: smooth;
  }
  body {
    background-color: #050814;
    color: #ffffff;
    font-family: 'Plus Jakarta Sans', 'Inter', 'Hind Siliguri', system-ui, sans-serif;
    overflow-x: hidden;
  }
}

/* Futuristic subtle cyber grid backdrop */
.cyber-grid {
  background-image:
    linear-gradient(to right, rgba(255, 255, 255, 0.032) 1px, transparent 1px),
    linear-gradient(to bottom, rgba(255, 255, 255, 0.032) 1px, transparent 1px);
  background-size: 56px 56px;
  mask-image: radial-gradient(ellipse 85% 65% at 50% 20%, #000 40%, transparent 100%);
  -webkit-mask-image: radial-gradient(ellipse 85% 65% at 50% 20%, #000 40%, transparent 100%);
}

/* Starlight micro-grain shimmer */
.star-dots {
  background-image: radial-gradient(rgba(255, 255, 255, 0.14) 1px, transparent 1px);
  background-size: 42px 42px;
  opacity: 0.25;
}

/* Ultra-Luxury Liquid Glass Surface (keeps sticky positioning intact!) */
.glass-card {
  background:
    linear-gradient(
      140deg,
      rgba(255, 255, 255, 0.095) 0%,
      rgba(255, 255, 255, 0.035) 38%,
      rgba(10, 18, 36, 0.42) 100%
    );
  backdrop-filter: blur(28px) saturate(185%) brightness(1.06);
  -webkit-backdrop-filter: blur(28px) saturate(185%) brightness(1.06);
  border: 1px solid rgba(255, 255, 255, 0.13);
  box-shadow:
    inset 0 1px 0 0 rgba(255, 255, 255, 0.24),
    inset 0 -1px 0 0 rgba(255, 255, 255, 0.05),
    inset 1px 0 0 0 rgba(255, 255, 255, 0.07),
    0 24px 60px -24px rgba(0, 0, 0, 0.78),
    0 0 0 1px rgba(20, 184, 166, 0.03);
  transition: border-color 0.35s ease, box-shadow 0.35s ease, background 0.35s ease, transform 0.35s cubic-bezier(0.16, 1, 0.3, 1);
}

/* Interactive Liquid Glass Hover with reflective elevation */
.glass-card-hover {
  position: relative;
  overflow: hidden;
  transition: transform 0.38s cubic-bezier(0.16, 1, 0.3, 1), border-color 0.35s ease, box-shadow 0.38s ease;
}
.glass-card-hover::before {
  content: '';
  position: absolute;
  inset: 0;
  background: linear-gradient(
    115deg,
    transparent 20%,
    rgba(255, 255, 255, 0.12) 45%,
    rgba(20, 184, 166, 0.08) 52%,
    transparent 70%
  );
  transform: translateX(-140%) skewX(-18deg);
  transition: transform 0.75s cubic-bezier(0.16, 1, 0.3, 1);
  pointer-events: none;
}
.glass-card-hover:hover {
  transform: translateY(-5px) scale(1.012);
  border-color: rgba(255, 162, 92, 0.45);
  box-shadow:
    inset 0 1px 0 0 rgba(255, 255, 255, 0.35),
    0 30px 75px -20px rgba(255, 122, 26, 0.25),
    0 0 38px -12px rgba(20, 184, 166, 0.28);
}
.glass-card-hover:hover::before {
  transform: translateX(150%) skewX(-18deg);
}

/* Floating Liquid Glass Dock (Navbar) */
.liquid-dock {
  background: linear-gradient(
    135deg,
    rgba(18, 28, 52, 0.62) 0%,
    rgba(9, 15, 30, 0.48) 100%
  );
  backdrop-filter: blur(32px) saturate(210%);
  -webkit-backdrop-filter: blur(32px) saturate(210%);
  border: 1px solid rgba(255, 255, 255, 0.14);
  box-shadow:
    inset 0 1px 0 0 rgba(255, 255, 255, 0.26),
    inset 0 -1px 0 0 rgba(20, 184, 166, 0.12),
    0 20px 50px -20px rgba(0, 0, 0, 0.85);
}

/* Glossy Liquid CTA Button with continuous light sweep */
.btn-liquid {
  position: relative;
  overflow: hidden;
  background: linear-gradient(125deg, #ff8f3a 0%, #ff6a00 50%, #ff9345 100%);
  background-size: 200% 200%;
  box-shadow:
    inset 0 1px 0 0 rgba(255, 255, 255, 0.45),
    inset 0 -2px 6px 0 rgba(0, 0, 0, 0.22),
    0 16px 40px -10px rgba(255, 122, 26, 0.55);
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
    rgba(255, 255, 255, 0.38),
    transparent
  );
  animation: shimmerSweep 3.8s ease-in-out infinite;
  pointer-events: none;
}
.btn-liquid:hover {
  transform: translateY(-2px) scale(1.02);
  box-shadow:
    inset 0 1px 0 0 rgba(255, 255, 255, 0.55),
    0 22px 50px -8px rgba(255, 122, 26, 0.68),
    0 0 28px -6px rgba(20, 184, 166, 0.4);
}
.btn-liquid:active {
  transform: translateY(0) scale(0.985);
}

/* Rotating Holographic Conic Border for Flagship Pricing Card */
.holo-border {
  position: relative;
  border-radius: 1.25rem;
  padding: 1.5px;
  background: conic-gradient(
    from var(--holo-angle),
    rgba(255, 122, 26, 0.85),
    rgba(20, 184, 166, 0.75),
    rgba(139, 92, 246, 0.65),
    rgba(255, 122, 26, 0.15),
    rgba(255, 122, 26, 0.85)
  );
  animation: spinHolo 7s linear infinite;
  box-shadow:
    0 0 60px -18px rgba(255, 122, 26, 0.45),
    0 0 50px -22px rgba(20, 184, 166, 0.4);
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
    rgba(17, 25, 47, 0.82) 0%,
    rgba(7, 12, 26, 0.88) 100%
  );
  backdrop-filter: blur(28px) saturate(190%);
  -webkit-backdrop-filter: blur(28px) saturate(190%);
  box-shadow: inset 0 1px 0 0 rgba(255, 255, 255, 0.22);
}

/* Animated luxury gradient headline */
.text-aurora {
  background: linear-gradient(
    90deg,
    #ff8b33 0%,
    #ffd08a 28%,
    #2dd4bf 58%,
    #a78bfa 82%,
    #ff8b33 100%
  );
  background-size: 220% auto;
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
  animation: gradientX 6.5s linear infinite;
}

/* WhatsApp Liquid Glass Dark Wallpaper */
.wa-wallpaper {
  background:
    radial-gradient(circle at 20% 20%, rgba(20, 184, 166, 0.08), transparent 45%),
    radial-gradient(circle at 80% 80%, rgba(255, 122, 26, 0.07), transparent 45%),
    radial-gradient(rgba(255, 255, 255, 0.05) 1px, transparent 1px),
    rgba(6, 12, 22, 0.72);
  background-size: 100% 100%, 100% 100%, 24px 24px, 100% 100%;
  backdrop-filter: blur(18px);
  -webkit-backdrop-filter: blur(18px);
}

/* Top beam sweep under header */
.header-beam {
  height: 1px;
  background: linear-gradient(
    90deg,
    transparent 0%,
    rgba(255, 122, 26, 0.65) 30%,
    rgba(20, 184, 166, 0.85) 55%,
    rgba(139, 92, 246, 0.65) 75%,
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
  background: #050814;
}
::-webkit-scrollbar-thumb {
  background: linear-gradient(180deg, rgba(255, 122, 26, 0.5), rgba(20, 184, 166, 0.5));
  border-radius: 999px;
}

/* Smooth reduced motion safety */
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
  }
}
OPX_EOF

echo "4/5 Upgrading Navbar, LandingView & floating ambient canvas..."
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
            <div className="relative flex h-9 w-9 items-center justify-center rounded-xl bg-gradient-to-br from-[#FF7A1A] via-orange-500 to-[#14B8A6] shadow-lg shadow-[#FF7A1A]/30 transition-transform duration-300 group-hover:scale-105 group-hover:rotate-3">
              <Bot className="h-5 w-5 text-white drop-shadow" />
              <span className="absolute -right-0.5 -top-0.5 flex h-2.5 w-2.5">
                <span className="absolute inline-flex h-full w-full animate-ping-slow rounded-full bg-[#14B8A6] opacity-75" />
                <span className="relative inline-flex h-2.5 w-2.5 rounded-full border border-[#050814] bg-[#2dd4bf]" />
              </span>
            </div>
            <div className="hidden xl:block">
              <p className="text-sm font-bold leading-none tracking-tight text-white">
                Opareex WhatsApp AI
              </p>
              <p className="mt-1 text-[11px] font-medium leading-none text-slate-300/80">
                Liquid Glass • <span className="text-[#2dd4bf]">24/7 Neural Demo</span>
              </p>
            </div>
          </button>

          <nav className="no-scrollbar flex items-center gap-1 overflow-x-auto rounded-xl border border-white/10 bg-black/25 p-1 backdrop-blur-xl">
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
                      ? 'bg-gradient-to-r from-[#FF7A1A] to-orange-500 text-white shadow-[0_6px_22px_-4px_rgba(255,122,26,0.7),inset_0_1px_0_rgba(255,255,255,0.4)]'
                      : 'text-slate-300 hover:bg-white/[0.08] hover:text-white'
                  }`}
                >
                  <Icon className="h-3.5 w-3.5 shrink-0" />
                  <span>{item.label}</span>
                  {badge > 0 && (
                    <span
                      className={`inline-flex min-w-[18px] items-center justify-center rounded-full px-1 py-0.5 text-[10px] font-bold leading-none ${
                        active
                          ? 'bg-[#050814] text-[#2dd4bf]'
                          : item.id === 'inbox'
                            ? 'bg-rose-500 text-white shadow-[0_0_12px_rgba(244,63,94,0.8)]'
                            : 'bg-[#14B8A6] text-[#050814]'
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
            className="hidden shrink-0 items-center gap-1.5 rounded-xl border border-white/15 bg-white/[0.05] px-3 py-2 text-xs font-medium text-slate-200 backdrop-blur-md transition hover:border-[#14B8A6]/50 hover:bg-[#14B8A6]/15 hover:text-white lg:flex"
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
            <div className="inline-flex items-center gap-2 rounded-full border border-[#2dd4bf]/35 bg-[#14B8A6]/10 px-4 py-1.5 text-xs font-semibold text-[#5eead4] shadow-[0_0_24px_-6px_rgba(20,184,166,0.55)] backdrop-blur-xl">
              <span className="relative flex h-2 w-2">
                <span className="absolute inline-flex h-full w-full animate-ping-slow rounded-full bg-[#2dd4bf]" />
                <span className="relative inline-flex h-2 w-2 rounded-full bg-[#5eead4]" />
              </span>
              Opareex • Next-Gen WhatsApp AI Platform
            </div>

            <h1 className="mt-6 text-4xl font-extrabold leading-[1.07] tracking-tight text-white sm:text-5xl lg:text-6xl">
              Your AI employee on WhatsApp.{' '}
              <span className="text-aurora">
                Booking, order, reminder — automatic, 24/7.
              </span>
            </h1>

            <p className="mt-5 max-w-2xl text-base leading-relaxed text-slate-300 sm:text-lg">
              Built for salons, clinics, coaching centers, restaurants & online shops. Understands
              Bangla, Banglish & English, collects bKash/Nagad advances, never invents prices, and
              hands sensitive chats straight to your team.
            </p>

            <div className="mt-8 flex flex-wrap items-center gap-3.5">
              <button
                onClick={onFreeDemo}
                className="btn-liquid group inline-flex items-center gap-2 rounded-2xl px-7 py-3.5 text-sm font-bold text-white"
              >
                <Zap className="h-4 w-4" />
                Free Demo First
                <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-1" />
              </button>
              <button
                onClick={() => onNavigate('dashboard')}
                className="glass-card inline-flex items-center gap-2 rounded-2xl px-6 py-3.5 text-sm font-semibold text-white transition hover:border-[#2dd4bf]/55 hover:bg-[#14B8A6]/15"
              >
                Explore App Dashboard
              </button>
              <button
                onClick={() => onNavigate('agent')}
                className="inline-flex items-center gap-1.5 px-3 py-2 text-sm font-semibold text-[#2dd4bf] transition hover:text-teal-200"
              >
                Test AI Chat Live →
              </button>
            </div>

            <div className="mt-8 flex flex-wrap gap-x-5 gap-y-2.5 text-xs font-medium text-slate-300/90">
              <span className="inline-flex items-center gap-1.5 rounded-full border border-white/10 bg-white/[0.04] px-3 py-1 backdrop-blur-md">
                <Check className="h-3.5 w-3.5 text-[#2dd4bf]" /> Bangla/Banglish + EN
              </span>
              <span className="inline-flex items-center gap-1.5 rounded-full border border-white/10 bg-white/[0.04] px-3 py-1 backdrop-blur-md">
                <Check className="h-3.5 w-3.5 text-[#2dd4bf]" /> Done-for-you setup
              </span>
              <span className="inline-flex items-center gap-1.5 rounded-full border border-white/10 bg-white/[0.04] px-3 py-1 backdrop-blur-md">
                <Check className="h-3.5 w-3.5 text-[#2dd4bf]" /> Meta WhatsApp API ready
              </span>
            </div>
          </div>

          {/* Floating Futuristic Phone Mockup with Orbit Rings */}
          <div className="relative lg:col-span-5">
            {/* Orbiting holographic rings */}
            <div className="pointer-events-none absolute left-1/2 top-1/2 h-[420px] w-[420px] -translate-x-1/2 -translate-y-1/2 rounded-full border border-dashed border-[#14B8A6]/25 animate-spin-slow" />
            <div className="pointer-events-none absolute left-1/2 top-1/2 h-[480px] w-[480px] -translate-x-1/2 -translate-y-1/2 rounded-full border border-[#FF7A1A]/15 animate-spin-slower" />

            {/* Floating mini glass telemetry pills */}
            <div className="glass-card pointer-events-none absolute -left-2 top-8 z-20 hidden rounded-2xl px-3.5 py-2 text-[11px] font-bold text-[#5eead4] animate-float sm:block">
              <span className="mr-1.5 inline-block h-1.5 w-1.5 rounded-full bg-[#2dd4bf]" />
              AI Latency • 1.8s
            </div>
            <div className="glass-card pointer-events-none absolute -right-2 bottom-16 z-20 hidden rounded-2xl px-3.5 py-2 text-[11px] font-bold text-orange-200 animate-float-reverse sm:block">
              bKash Auto-Link Active ✅
            </div>

            <div className="relative z-10 mx-auto max-w-[365px] animate-float-slow overflow-hidden rounded-[2.2rem] border border-white/25 bg-black/45 p-1.5 shadow-[0_40px_100px_-20px_rgba(0,0,0,0.9),0_0_60px_-15px_rgba(20,184,166,0.35)] backdrop-blur-2xl">
              <div className="relative overflow-hidden rounded-[1.85rem] border border-white/10 bg-[#060C18]/90">
                {/* Subtle animated scan beam */}
                <div className="pointer-events-none absolute inset-x-0 top-0 z-20 h-20 bg-gradient-to-b from-transparent via-[#2dd4bf]/10 to-transparent animate-scanline" />

                <div className="flex items-center justify-between border-b border-white/10 bg-white/[0.06] px-4 py-3 backdrop-blur-xl">
                  <div className="flex items-center gap-2.5">
                    <div className="flex h-8 w-8 items-center justify-center rounded-full bg-gradient-to-br from-[#FF7A1A] to-orange-600 text-xs font-bold shadow-lg shadow-[#FF7A1A]/30">
                      SS
                    </div>
                    <div>
                      <div className="flex items-center gap-1">
                        <p className="text-xs font-bold text-white">Sparkle Studio AI</p>
                        <ShieldCheck className="h-3.5 w-3.5 text-[#2dd4bf]" />
                      </div>
                      <p className="text-[10px] text-emerald-300">24/7 • Liquid Neural Demo</p>
                    </div>
                  </div>
                  <MessageCircle className="h-4 w-4 text-slate-300" />
                </div>

                <div className="wa-wallpaper flex min-h-[305px] flex-col justify-end gap-2.5 p-3.5 text-[12px]">
                  <div className="max-w-[85%] self-end rounded-2xl rounded-tr-sm border border-emerald-300/20 bg-[#005C4B]/90 px-3 py-2 text-white shadow-lg backdrop-blur-md">
                    <p>Apu party makeup er price koto? Ajke slot ache?</p>
                    <div className="mt-1 flex justify-end gap-1 text-[9px] text-emerald-200/80">
                      <span>02:14 PM</span>
                      <CheckCheck className="h-3 w-3 text-sky-300" />
                    </div>
                  </div>

                  {demoStep >= 1 && (
                    <div className="max-w-[92%] self-start rounded-2xl rounded-tl-sm border border-white/15 bg-white/[0.08] px-3 py-2 text-[#E9EDEF] shadow-lg backdrop-blur-xl animate-fade-in-up">
                      <p>
                        Party Makeup <strong>৳3,500</strong> (60 min). Ajker free slot gulo:
                      </p>
                      <div className="mt-2 flex flex-wrap gap-1.5">
                        <button
                          onClick={() => setDemoStep(2)}
                          className="rounded-lg border border-[#2dd4bf]/45 bg-[#14B8A6]/20 px-2.5 py-1 text-[11px] font-semibold text-teal-100 transition hover:bg-[#14B8A6]/35"
                        >
                          Today • 04:00 PM
                        </button>
                        <button
                          onClick={() => setDemoStep(2)}
                          className="rounded-lg border border-white/15 bg-white/10 px-2.5 py-1 text-[11px] font-semibold text-slate-200 hover:border-[#2dd4bf]/40"
                        >
                          Today • 06:00 PM
                        </button>
                      </div>
                    </div>
                  )}

                  {demoStep >= 2 && (
                    <div className="max-w-[75%] self-end rounded-2xl rounded-tr-sm border border-emerald-300/20 bg-[#005C4B]/90 px-3 py-1.5 text-white shadow animate-fade-in-up">
                      Today • 04:00 PM book korun
                    </div>
                  )}

                  {demoStep >= 3 && (
                    <div className="max-w-[94%] self-start rounded-2xl rounded-tl-sm border border-[#2dd4bf]/35 bg-gradient-to-br from-[#14B8A6]/20 to-white/[0.07] px-3 py-2.5 text-[#E9EDEF] shadow-xl backdrop-blur-xl animate-fade-in-up">
                      <p>
                        Booking confirm hoyeche ✅ Party Makeup, Today 04:00 PM, Dhanmondi. Advance{' '}
                        <strong className="text-[#ff9c52]">৳1,000</strong> pathate bKash link:
                      </p>
                      <p className="mt-1 font-semibold text-[#5eead4] underline">
                        opareex.pay/sparkle/bk-408
                      </p>
                      <p className="mt-1 text-[10px] text-slate-300/80">
                        1-day & 2-hour reminders auto-queued!
                      </p>
                    </div>
                  )}
                </div>

                <div className="flex items-center justify-between border-t border-white/10 bg-white/[0.05] px-3 py-2 text-[11px] text-slate-300 backdrop-blur-xl">
                  <span>Interactive preview</span>
                  <button
                    onClick={() => setDemoStep((s) => (s >= 3 ? 1 : s + 1))}
                    className="btn-liquid rounded-lg px-2.5 py-1 text-[10px] font-bold text-white"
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
      <section className="relative border-y border-white/10 bg-white/[0.018] backdrop-blur-md">
        <div className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
          <div className="max-w-2xl">
            <p className="text-xs font-bold uppercase tracking-widest text-[#2dd4bf]">
              Platform Capabilities
            </p>
            <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
              Everything a modern front-desk employee handles — without missing a message
            </h2>
          </div>

          <div className="mt-10 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
            {FEATURES.map((f) => {
              const Icon = f.icon;
              return (
                <div key={f.title} className="glass-card glass-card-hover rounded-2xl p-5">
                  <div className="flex h-11 w-11 items-center justify-center rounded-xl border border-white/15 bg-gradient-to-br from-[#FF7A1A]/25 via-orange-500/10 to-[#14B8A6]/20 text-[#ff9c52] shadow-inner">
                    <Icon className="h-5 w-5" />
                  </div>
                  <h3 className="mt-4 text-base font-bold text-white">{f.title}</h3>
                  <p className="mt-1.5 text-sm leading-relaxed text-slate-300/80">{f.desc}</p>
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
            <p className="text-xs font-bold uppercase tracking-widest text-[#FF7A1A]">
              Built For Local Businesses
            </p>
            <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
              Ready modules for 6 high-volume industries
            </h2>
          </div>
          <button
            onClick={() => onNavigate('website')}
            className="text-sm font-semibold text-[#2dd4bf] hover:text-teal-200"
          >
            Preview Booking Page & QR Menu →
          </button>
        </div>

        <div className="mt-8 grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
          {INDUSTRIES.map((ind) => {
            const Icon = ind.icon;
            return (
              <div key={ind.name} className="glass-card glass-card-hover flex items-center gap-4 rounded-2xl p-5">
                <div className="flex h-12 w-12 shrink-0 items-center justify-center rounded-2xl border border-[#2dd4bf]/25 bg-[#14B8A6]/15 text-[#2dd4bf] shadow-[0_0_24px_-8px_rgba(20,184,166,0.6)]">
                  <Icon className="h-6 w-6" />
                </div>
                <div>
                  <h3 className="font-bold text-white">{ind.name}</h3>
                  <p className="text-xs text-slate-300/75">{ind.note}</p>
                </div>
              </div>
            );
          })}
        </div>
      </section>

      {/* PRICING */}
      <section className="border-y border-white/10 bg-white/[0.015] backdrop-blur-md">
        <div className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
          <div className="mx-auto max-w-2xl text-center">
            <p className="text-xs font-bold uppercase tracking-widest text-[#FF7A1A]">Pricing</p>
            <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
              Done-for-you setup. Per business, no hidden per-message fee.
            </h2>
            <p className="mt-2 text-sm text-slate-300/80">
              Start with a free live demo. Official Meta WhatsApp charges (if applicable) are
              billed directly by Meta.
            </p>
          </div>

          <div className="mx-auto mt-10 grid max-w-4xl gap-6 md:grid-cols-2">
            {/* Holographic Animated Border Flagship Plan */}
            <div className="holo-border">
              <div className="holo-inner flex h-full flex-col p-7">
                <div className="flex items-center justify-between gap-2">
                  <span className="rounded-full bg-gradient-to-r from-[#FF7A1A] to-orange-500 px-3 py-1 text-[11px] font-bold uppercase text-white shadow-lg shadow-[#FF7A1A]/30">
                    Bangladesh Plan
                  </span>
                  <span className="text-[11px] font-semibold text-[#5eead4]">50% advance to start</span>
                </div>
                <div className="mt-5">
                  <div className="flex items-baseline gap-2">
                    <span className="text-4xl font-extrabold text-white">৳9,999</span>
                    <span className="text-sm text-slate-400">one-time setup</span>
                  </div>
                  <p className="mt-1.5 text-lg font-bold text-[#2dd4bf]">
                    + ৳1,499 <span className="text-sm font-medium text-slate-300">/ month</span>
                  </p>
                </div>
                <ul className="mt-6 flex-1 space-y-2.5 text-sm text-slate-200">
                  {[
                    'Done-for-you setup with your services, staff & hours',
                    'Bangla, Banglish & English auto-detect AI',
                    'Booking, Order taking & QR menu store preview',
                    'bKash / Nagad advance payment links & due alerts',
                    'Confirm, 1-day, 2-hour & review templates',
                    'Unified CRM Inbox + Human handoff rules',
                  ].map((x) => (
                    <li key={x} className="flex items-start gap-2.5">
                      <Check className="mt-0.5 h-4 w-4 shrink-0 text-[#2dd4bf]" />
                      <span>{x}</span>
                    </li>
                  ))}
                </ul>
                <button
                  onClick={onFreeDemo}
                  className="btn-liquid mt-7 w-full rounded-xl py-3.5 text-sm font-bold text-white"
                >
                  Free Demo First
                </button>
              </div>
            </div>

            <div className="glass-card glass-card-hover flex flex-col rounded-2xl p-7">
              <span className="w-fit rounded-full border border-[#2dd4bf]/40 bg-[#14B8A6]/15 px-3 py-1 text-[11px] font-bold uppercase text-[#5eead4]">
                Global Plan
              </span>
              <div className="mt-5">
                <div className="flex items-baseline gap-2">
                  <span className="text-4xl font-extrabold text-white">$29</span>
                  <span className="text-sm text-slate-400">/ month</span>
                </div>
                <p className="mt-1.5 text-sm text-slate-300/80">
                  For international salons, clinics & e-commerce stores
                </p>
              </div>
              <ul className="mt-6 flex-1 space-y-2.5 text-sm text-slate-200">
                {[
                  'WhatsApp, Instagram DM & Website AI replies',
                  'Appointment scheduling with conflict protection',
                  'Order read-back & payment link workflow',
                  'CRM, tags, notes & escalation rules',
                  '5,000 AI replies/month per business',
                ].map((x) => (
                  <li key={x} className="flex items-start gap-2.5">
                    <Check className="mt-0.5 h-4 w-4 shrink-0 text-[#2dd4bf]" />
                    <span>{x}</span>
                  </li>
                ))}
              </ul>
              <button
                onClick={onFreeDemo}
                className="mt-7 w-full rounded-xl border border-white/20 bg-white/[0.08] py-3.5 text-sm font-bold text-white backdrop-blur-md transition hover:border-[#2dd4bf]/55 hover:bg-[#14B8A6]/20"
              >
                Free Demo First
              </button>
            </div>
          </div>
        </div>
      </section>

      {/* FAQ */}
      <section className="mx-auto max-w-4xl px-4 py-16 sm:px-6">
        <h2 className="text-center text-2xl font-bold text-white sm:text-3xl">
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
                  <span className="text-sm font-semibold text-white sm:text-base">{item.q}</span>
                  <ChevronDown
                    className={`h-5 w-5 shrink-0 text-slate-400 transition-transform duration-300 ${
                      open ? 'rotate-180 text-[#FF7A1A]' : ''
                    }`}
                  />
                </button>
                {open && (
                  <div className="border-t border-white/10 px-5 pb-4 pt-3 text-sm leading-relaxed text-slate-300 animate-fade-in-up">
                    {item.a}
                  </div>
                )}
              </div>
            );
          })}
        </div>
      </section>

      {/* FOOTER */}
      <footer className="border-t border-white/10 bg-black/35 backdrop-blur-2xl">
        <div className="mx-auto flex max-w-7xl flex-col items-center justify-between gap-3 px-4 py-8 text-center sm:flex-row sm:px-6 sm:text-left">
          <div>
            <p className="text-sm font-bold text-white">Opareex WhatsApp AI Agent</p>
            <p className="text-xs text-slate-400">
              Liquid Glass Edition • Mock sending mode • Meta WhatsApp Business API ready
            </p>
          </div>
          <div className="flex items-center gap-4 text-xs text-slate-300">
            <a
              href="https://opareex.vercel.app"
              target="_blank"
              rel="noreferrer"
              className="inline-flex items-center gap-1 font-semibold text-[#2dd4bf] hover:text-teal-200"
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

echo "5/5 Upgrading src/App.tsx with living aurora canvas & smooth view transitions..."
python3 - << 'PY_EOF'
with open("src/App.tsx", "r", encoding="utf-8") as f:
    code = f.read()

old_return = """  return (
    <div className="min-h-screen bg-[#0B1220] text-white">
      <Navbar
        activeTab={activeTab}
        onSelect={navigate}
        attentionCount={attentionCount}
        queuedCount={queuedCount}
        onReset={handleReset}
      />

      <main className="pb-14">"""

new_return = """  return (
    <div className="relative min-h-screen text-white">
      {/* Living Futuristic Liquid-Glass Ambient Canvas (stays fixed behind all views) */}
      <div className="pointer-events-none fixed inset-0 -z-10 overflow-hidden bg-[#050814]">
        <div className="cyber-grid absolute inset-0" />
        <div className="star-dots absolute inset-0" />
        <div className="absolute -left-24 -top-24 h-[520px] w-[520px] rounded-full bg-[#FF7A1A]/25 blur-[130px] mix-blend-screen animate-orb-1" />
        <div className="absolute -right-28 top-[10%] h-[560px] w-[560px] rounded-full bg-[#14B8A6]/22 blur-[140px] mix-blend-screen animate-orb-2" />
        <div className="absolute bottom-[-120px] left-[22%] h-[480px] w-[620px] rounded-full bg-violet-600/20 blur-[150px] mix-blend-screen animate-orb-3" />
        <div className="absolute bottom-[15%] right-[18%] h-[360px] w-[360px] rounded-full bg-cyan-500/18 blur-[120px] mix-blend-screen animate-orb-4" />
        <div className="absolute inset-0 bg-gradient-to-b from-transparent via-[#050814]/20 to-[#050814]/75" />
      </div>

      <Navbar
        activeTab={activeTab}
        onSelect={navigate}
        attentionCount={attentionCount}
        queuedCount={queuedCount}
        onReset={handleReset}
      />

      <main key={activeTab} className="animate-view-enter pb-16">"""

if old_return in code:
    code = code.replace(old_return, new_return, 1)
    with open("src/App.tsx", "w", encoding="utf-8") as f:
        f.write(code)
    print("App.tsx upgraded successfully!")
else:
    print("App.tsx already upgraded or structure differed — skipping patch.")
PY_EOF

echo "Verifying TypeScript..."
npx tsc --noEmit

echo "All done! Starting upgraded Liquid Glass app on port 5173..."
npm run dev
