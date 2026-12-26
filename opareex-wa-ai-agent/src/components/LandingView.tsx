import { useState } from 'react';
import { motion } from 'motion/react';
import {
  ArrowRight,
  Bot,
  CalendarCheck,
  Check,
  CheckCheck,
  ChevronDown,
  Command,
  CreditCard,
  Dumbbell,
  ExternalLink,
  GraduationCap,
  Inbox,
  MessageCircle,
  Printer,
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
import { useLanguage } from '../data/i18n';
import { BrandLogo } from './BrandLogo';
import { LottieAiOrb } from './LottieAiOrb';
import { SmartImage } from './SmartImage';
import { ParticleButton } from './KokonutActions';

interface LandingViewProps {
  onNavigate: (tab: ViewTab) => void;
  onFreeDemo: () => void;
}

const CAPABILITY_PILLS = [
  { val: '24/7', label: 'Instant AI Replies' },
  { val: '12', label: 'Auto Languages' },
  { val: '100K+', label: 'Client Ledger Ready' },
  { val: '0', label: 'Double Bookings' },
  { val: 'OPX-T90X', label: 'Thermal POS Built-in' },
];

const STEPS = [
  {
    no: '01',
    title: 'Connect Services & Any AI Key',
    desc: 'Paste Gemini, OpenAI, Claude, Groq or OpenRouter key — auto-detected in 1 second with your prices & hours.',
  },
  {
    no: '02',
    title: 'AI Replies, Books & Takes Orders',
    desc: 'Customers chat in Bangla, Banglish or English, tap free slots, get bKash/Nagad links, and print thermal receipts.',
  },
  {
    no: '03',
    title: 'Reminders, Hisab & Zero Missed Taka',
    desc: 'Auto confirm, 1-day & 2-hour alerts, due follow-ups, Google review links, and live reconciled Cashbook.',
  },
];

const FEATURES = [
  { icon: Bot, title: '24/7 AI Replies', desc: 'WhatsApp, Instagram DM & Website chat in Bangla, Banglish & English.', wide: true },
  { icon: CalendarCheck, title: 'Zero Double Booking', desc: 'Real-time slot buttons tied to services, staff & hours.', wide: false },
  { icon: ShoppingBag, title: 'Order Read-back', desc: 'Variant, qty, address read-back + numbered orders.', wide: false },
  { icon: CreditCard, title: 'bKash / Nagad Links', desc: 'Instant advance payment links to stop fake bookings.', wide: false },
  { icon: RefreshCcw, title: 'Smart Reminders', desc: 'Confirm, 1-day, 2-hour, dues & Google review links.', wide: false },
  { icon: Inbox, title: 'Unified CRM + 100K Hisab', desc: 'Chats, bookings, orders, dues & Cashbook reconciled to ৳0 missing.', wide: true },
  { icon: UserCheck, title: 'Safe Human Handoff', desc: 'Complaints & medical queries escalate automatically with summary.', wide: false },
  { icon: Sparkles, title: 'Voice & Photo Ready', desc: 'Flags voice notes & bKash screenshots for quick verification.', wide: false },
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
  const { t } = useLanguage();
  const [openFaq, setOpenFaq] = useState<number | null>(0);
  const [demoStep, setDemoStep] = useState<number>(3);

  const openPalette = () => {
    window.dispatchEvent(new KeyboardEvent('keydown', { key: 'k', ctrlKey: true }));
  };

  return (
    <div className="relative overflow-x-clip">
      {/* HERO */}
      <section className="relative mx-auto max-w-7xl px-4 pb-12 pt-8 sm:px-6 sm:pt-12 lg:pb-20 lg:pt-14">
        <div className="grid items-center gap-10 lg:grid-cols-12 lg:gap-12">
          <div className="lg:col-span-7">
            <motion.div
              initial={{ opacity: 0, y: 12 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.45 }}
              className="inline-flex max-w-full items-center gap-2 rounded-full border px-3.5 py-1.5 text-[11px] font-bold sm:text-xs"
              style={{
                borderColor: 'color-mix(in srgb, var(--accent) 45%, transparent)',
                backgroundColor: 'color-mix(in srgb, var(--accent) 10%, var(--surface))',
                color: 'var(--accent)',
              }}
            >
              <LottieAiOrb size={20} />
              <span className="truncate">{t.heroBadge}</span>
            </motion.div>

            <h1
              data-split-title
              className="gpu-layer mt-5 text-[2rem] font-extrabold leading-[1.07] tracking-tight sm:text-5xl lg:text-[3.75rem]"
              style={{ color: 'var(--text)' }}
            >
              {t.heroTitleStart}{' '}
              <span className="text-aurora">{t.heroTitleHighlight}</span>
            </h1>

            <p className="mt-4 max-w-2xl text-sm leading-relaxed sm:mt-5 sm:text-lg" style={{ color: 'var(--muted)' }}>
              {t.heroDesc}
            </p>

            <div className="mt-7 flex flex-col gap-3 sm:mt-8 sm:flex-row sm:flex-wrap sm:items-center">
              <ParticleButton
                onClick={onFreeDemo}
                className="group inline-flex w-full items-center justify-center gap-2 rounded-2xl px-7 py-3.5 text-sm font-extrabold sm:w-auto"
              >
                <Zap className="h-4 w-4" />
                {t.ctaDemo}
                <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-1" />
              </ParticleButton>

              <button
                onClick={() => onNavigate('dashboard')}
                className="btn-glass-pro inline-flex w-full items-center justify-center gap-2 rounded-2xl px-6 py-3.5 text-sm font-semibold sm:w-auto"
              >
                {t.ctaDashboard}
              </button>

              <button
                onClick={openPalette}
                className="hidden items-center gap-1.5 rounded-xl border px-3 py-2 text-xs font-semibold transition hover:border-[#C7FF2E] sm:inline-flex"
                style={{ borderColor: 'var(--border)', color: 'var(--muted)' }}
              >
                <Command className="h-3.5 w-3.5" style={{ color: 'var(--accent)' }} />
                Ctrl + K
              </button>
            </div>

            {/* Honest Capability Showcase Strip */}
            <div className="mt-8 grid grid-cols-2 gap-2.5 sm:grid-cols-3 lg:grid-cols-5">
              {CAPABILITY_PILLS.map((p) => (
                <div
                  key={p.label}
                  data-anime-chip
                  className="glass-card rounded-xl px-3 py-2.5 text-center transition-transform duration-200 hover:-translate-y-0.5"
                >
                  <p className="text-sm font-extrabold" style={{ color: 'var(--accent)' }}>{p.val}</p>
                  <p className="mt-0.5 text-[10px] font-medium" style={{ color: 'var(--subtle)' }}>{p.label}</p>
                </div>
              ))}
            </div>
          </div>

          {/* Floating Interactive WhatsApp Phone Preview */}
          <div className="relative mx-auto w-full max-w-[365px] lg:col-span-5 lg:max-w-none">
            <div className="animate-spin-slow pointer-events-none absolute left-1/2 top-1/2 hidden h-[400px] w-[400px] -translate-x-1/2 -translate-y-1/2 rounded-full border border-dashed border-[#C7FF2E]/28 sm:block" />
            <div className="animate-spin-slower pointer-events-none absolute left-1/2 top-1/2 hidden h-[465px] w-[465px] -translate-x-1/2 -translate-y-1/2 rounded-full border border-[#C9D0D6]/16 sm:block" />

            <div className="animate-float-slow relative z-10 mx-auto w-full max-w-[360px] overflow-hidden rounded-[2rem] border border-[#C9D0D6]/28 bg-[#0A0A0A]/75 p-1.5 shadow-[0_32px_90px_-20px_rgba(0,0,0,0.92),0_0_55px_-18px_rgba(199,255,46,0.3)] backdrop-blur-xl">
              <div className="relative overflow-hidden rounded-[1.65rem] border border-[#C9D0D6]/15 bg-[#0A0A0A]/92">
                <div className="animate-scanline pointer-events-none absolute inset-x-0 top-0 z-20 h-20 bg-gradient-to-b from-transparent via-[#C7FF2E]/14 to-transparent" />

                <div className="flex items-center justify-between border-b border-[#C9D0D6]/15 bg-[#F7F7F1]/[0.05] px-4 py-3">
                  <div className="flex items-center gap-2.5">
                    <BrandLogo compact showWordmark={false} />
                    <div>
                      <div className="flex items-center gap-1">
                        <p className="text-xs font-bold" style={{ color: 'var(--text)' }}>Sparkle Studio AI</p>
                        <ShieldCheck className="h-3.5 w-3.5" style={{ color: 'var(--accent)' }} />
                      </div>
                      <p className="text-[10px]" style={{ color: 'var(--muted)' }}>24/7 • Replies in 2 sec</p>
                    </div>
                  </div>
                  <MessageCircle className="h-4 w-4" style={{ color: 'var(--muted)' }} />
                </div>

                <div className="wa-wallpaper flex min-h-[265px] flex-col justify-end gap-2.5 p-3.5 text-[12px]">
                  <div className="max-w-[88%] self-end rounded-2xl rounded-tr-sm border border-[#C7FF2E]/30 bg-[#1B2410] px-3 py-2 text-[#F7F7F1]">
                    <p>Apu party makeup er price koto? Ajke slot ache?</p>
                    <div className="mt-1 flex justify-end gap-1 text-[9px] opacity-80">
                      <span>02:14 PM</span>
                      <CheckCheck className="h-3 w-3" style={{ color: 'var(--accent)' }} />
                    </div>
                  </div>

                  {demoStep >= 1 && (
                    <motion.div
                      initial={{ opacity: 0, y: 8 }}
                      animate={{ opacity: 1, y: 0 }}
                      className="max-w-[92%] self-start rounded-2xl rounded-tl-sm border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.08] px-3 py-2"
                      style={{ color: 'var(--text)' }}
                    >
                      <p>
                        Party Makeup <strong style={{ color: 'var(--accent)' }}>৳3,500</strong> (60 min). Free slots:
                      </p>
                      <div className="mt-2 flex flex-wrap gap-1.5">
                        <button onClick={() => setDemoStep(2)} className="rounded-lg border px-2.5 py-1 text-[11px] font-bold" style={{ borderColor: 'var(--accent)', color: 'var(--accent)' }}>
                          Today • 04:00 PM
                        </button>
                        <button onClick={() => setDemoStep(2)} className="btn-glass-pro rounded-lg px-2.5 py-1 text-[11px] font-semibold">
                          Today • 06:00 PM
                        </button>
                      </div>
                    </motion.div>
                  )}

                  {demoStep >= 2 && (
                    <motion.div
                      initial={{ opacity: 0, y: 8 }}
                      animate={{ opacity: 1, y: 0 }}
                      className="max-w-[78%] self-end rounded-2xl rounded-tr-sm border border-[#C7FF2E]/30 bg-[#1B2410] px-3 py-1.5 text-[#F7F7F1]"
                    >
                      Today • 04:00 PM book korun
                    </motion.div>
                  )}

                  {demoStep >= 3 && (
                    <motion.div
                      initial={{ opacity: 0, y: 8 }}
                      animate={{ opacity: 1, y: 0 }}
                      className="max-w-[94%] self-start rounded-2xl rounded-tl-sm border p-3"
                      style={{
                        borderColor: 'var(--accent)',
                        backgroundColor: 'color-mix(in srgb, var(--accent) 12%, var(--surface))',
                        color: 'var(--text)',
                      }}
                    >
                      <p>
                        Booking confirm ✅ Party Makeup, Today 04:00 PM. Advance{' '}
                        <strong style={{ color: 'var(--accent)' }}>৳1,000</strong> link:
                      </p>
                      <p className="mt-1 break-all font-mono text-[11px] font-bold underline" style={{ color: 'var(--accent)' }}>
                        opareex.pay/sparkle/bk-408
                      </p>
                    </motion.div>
                  )}
                </div>

                <div className="flex items-center justify-between border-t px-3 py-2 text-[11px]" style={{ borderColor: 'var(--border)', color: 'var(--muted)' }}>
                  <span>Interactive preview</span>
                  <button
                    onClick={() => setDemoStep((s) => (s >= 3 ? 1 : s + 1))}
                    className="btn-liquid rounded-lg px-2.5 py-1 text-[10px] font-extrabold"
                  >
                    {demoStep >= 3 ? 'Replay' : 'Next →'}
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* 3-STEP HOW IT WORKS */}
      <section className="cv-auto mx-auto max-w-7xl px-4 pb-12 sm:px-6">
        <div className="grid gap-4 md:grid-cols-3">
          {STEPS.map((step) => (
            <div key={step.no} data-gsap-card className="glass-card glass-card-hover rounded-2xl p-5 sm:p-6">
              <span className="font-mono text-2xl font-black" style={{ color: 'var(--accent)' }}>
                {step.no}
              </span>
              <h3 className="mt-2 text-base font-extrabold" style={{ color: 'var(--text)' }}>{step.title}</h3>
              <p className="mt-1.5 text-sm leading-relaxed" style={{ color: 'var(--muted)' }}>{step.desc}</p>
            </div>
          ))}
        </div>
      </section>

      {/* BENTO FEATURES */}
      <section className="cv-auto relative border-y py-14 sm:py-16" style={{ borderColor: 'var(--border)' }}>
        <div className="mx-auto max-w-7xl px-4 sm:px-6">
          <div data-reveal className="flex flex-wrap items-end justify-between gap-4">
            <div className="max-w-2xl">
              <p className="text-xs font-bold uppercase tracking-widest" style={{ color: 'var(--accent)' }}>
                {t.featuresLabel}
              </p>
              <h2 className="mt-2 text-2xl font-extrabold sm:text-3xl" style={{ color: 'var(--text)' }}>
                {t.featuresHeading}
              </h2>
            </div>
            <button
              onClick={() => onNavigate('orders')}
              className="btn-glass-pro inline-flex items-center gap-1.5 rounded-xl px-4 py-2 text-xs font-bold"
            >
              <Printer className="h-3.5 w-3.5" style={{ color: 'var(--accent)' }} />
              Try OPX-T90X POS Printer
            </button>
          </div>

          <div className="mt-8 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
            {FEATURES.map((f) => {
              const Icon = f.icon;
              return (
                <div
                  key={f.title}
                  data-gsap-card
                  className={`glass-card glass-card-hover group rounded-2xl p-5 ${f.wide ? 'sm:col-span-2' : ''}`}
                >
                  <div
                    className="flex h-10 w-10 items-center justify-center rounded-xl border transition-transform duration-300 group-hover:scale-110 group-hover:rotate-6"
                    style={{
                      borderColor: 'color-mix(in srgb, var(--accent) 40%, transparent)',
                      backgroundColor: 'color-mix(in srgb, var(--accent) 12%, transparent)',
                      color: 'var(--accent)',
                    }}
                  >
                    <Icon className="h-5 w-5" />
                  </div>
                  <h3 className="mt-3.5 text-base font-extrabold" style={{ color: 'var(--text)' }}>{f.title}</h3>
                  <p className="mt-1.5 text-sm leading-relaxed" style={{ color: 'var(--muted)' }}>{f.desc}</p>
                </div>
              );
            })}
          </div>
        </div>
      </section>

      {/* INDUSTRIES */}
      <section className="cv-auto mx-auto max-w-7xl px-4 py-14 sm:px-6">
        <div data-reveal className="flex flex-col justify-between gap-3 sm:flex-row sm:items-end">
          <div>
            <p className="text-xs font-bold uppercase tracking-widest" style={{ color: 'var(--muted)' }}>
              {t.industriesLabel}
            </p>
            <h2 className="mt-2 text-2xl font-extrabold sm:text-3xl" style={{ color: 'var(--text)' }}>
              {t.industriesHeading}
            </h2>
          </div>
          <button
            onClick={() => onNavigate('website')}
            className="w-fit text-sm font-bold hover:underline"
            style={{ color: 'var(--accent)' }}
          >
            Preview Booking Page &amp; QR →
          </button>
        </div>

        <div className="mt-7 grid gap-3.5 sm:grid-cols-2 lg:grid-cols-3">
          {INDUSTRIES.map((ind) => {
            const Icon = ind.icon;
            return (
              <div key={ind.name} data-gsap-card className="glass-card glass-card-hover group flex items-center gap-4 rounded-2xl p-4 sm:p-5">
                <div className="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl border transition-transform duration-300 group-hover:scale-110" style={{ borderColor: 'var(--border)', color: 'var(--accent)', backgroundColor: 'color-mix(in srgb, var(--accent) 10%, transparent)' }}>
                  <Icon className="h-5 w-5" />
                </div>
                <div className="min-w-0">
                  <h3 className="truncate font-extrabold" style={{ color: 'var(--text)' }}>{ind.name}</h3>
                  <p className="text-xs" style={{ color: 'var(--subtle)' }}>{ind.note}</p>
                </div>
              </div>
            );
          })}
        </div>
      </section>

      {/* PRICING */}
      <section className="cv-auto border-y py-14 sm:py-16" style={{ borderColor: 'var(--border)' }}>
        <div className="mx-auto max-w-7xl px-4 sm:px-6">
          <div data-reveal className="mx-auto max-w-2xl text-center">
            <p className="text-xs font-bold uppercase tracking-widest" style={{ color: 'var(--accent)' }}>
              {t.pricingLabel}
            </p>
            <h2 className="mt-2 text-2xl font-extrabold sm:text-3xl" style={{ color: 'var(--text)' }}>
              {t.pricingHeading}
            </h2>
            <p className="mt-2 text-sm" style={{ color: 'var(--muted)' }}>{t.pricingSub}</p>
          </div>

          <div className="mx-auto mt-9 grid max-w-4xl gap-5 md:grid-cols-2 md:gap-6">
            <div data-gsap-card className="holo-border">
              <div className="holo-inner flex h-full flex-col p-6 sm:p-7">
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <span className="rounded-full px-3 py-1 text-[11px] font-extrabold uppercase" style={{ backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' }}>
                    Bangladesh Plan
                  </span>
                  <span className="text-[11px] font-semibold" style={{ color: 'var(--muted)' }}>50% advance to start</span>
                </div>
                <div className="mt-5">
                  <div className="flex flex-wrap items-baseline gap-2">
                    <span className="text-3xl font-extrabold sm:text-4xl" style={{ color: 'var(--text)' }}>৳9,999</span>
                    <span className="text-sm" style={{ color: 'var(--subtle)' }}>one-time setup</span>
                  </div>
                  <p className="mt-1.5 text-lg font-extrabold" style={{ color: 'var(--accent)' }}>
                    + ৳1,499 <span className="text-sm font-medium" style={{ color: 'var(--muted)' }}>/ month</span>
                  </p>
                </div>
                <ul className="mt-5 flex-1 space-y-2.5 text-sm" style={{ color: 'var(--muted)' }}>
                  {[
                    'Done-for-you setup with services, staff & hours',
                    'Bangla, Banglish & English + 12 full languages',
                    'Booking, Orders, 100K Hisab Ledger & QR Menu',
                    'bKash / Nagad links + OPX-T90X Thermal POS',
                    'Auto-detect ANY AI provider key',
                  ].map((x) => (
                    <li key={x} className="flex items-start gap-2.5">
                      <Check className="mt-0.5 h-4 w-4 shrink-0" style={{ color: 'var(--accent)' }} />
                      <span>{x}</span>
                    </li>
                  ))}
                </ul>
                <button onClick={onFreeDemo} className="btn-liquid mt-6 w-full rounded-xl py-3.5 text-sm font-extrabold">
                  {t.ctaDemo}
                </button>
              </div>
            </div>

            <div data-gsap-card className="glass-card glass-card-hover flex flex-col rounded-2xl p-6 sm:p-7">
              <span className="w-fit rounded-full border px-3 py-1 text-[11px] font-bold uppercase" style={{ borderColor: 'var(--border)', color: 'var(--text)' }}>
                Global Plan
              </span>
              <div className="mt-5">
                <div className="flex items-baseline gap-2">
                  <span className="text-3xl font-extrabold sm:text-4xl" style={{ color: 'var(--text)' }}>$29</span>
                  <span className="text-sm" style={{ color: 'var(--subtle)' }}>/ month</span>
                </div>
                <p className="mt-1.5 text-sm" style={{ color: 'var(--muted)' }}>
                  For international salons, clinics &amp; e-commerce stores
                </p>
              </div>
              <ul className="mt-5 flex-1 space-y-2.5 text-sm" style={{ color: 'var(--muted)' }}>
                {[
                  'WhatsApp, Instagram DM & Website AI replies',
                  'Appointment scheduling with conflict protection',
                  'Order read-back & payment link workflow',
                  'CRM, tags, notes & escalation rules',
                  '5,000 AI replies/month per business',
                ].map((x) => (
                  <li key={x} className="flex items-start gap-2.5">
                    <Check className="mt-0.5 h-4 w-4 shrink-0" style={{ color: 'var(--accent)' }} />
                    <span>{x}</span>
                  </li>
                ))}
              </ul>
              <button onClick={onFreeDemo} className="btn-glass-pro mt-6 w-full rounded-xl py-3.5 text-sm font-bold">
                {t.ctaDemo}
              </button>
            </div>
          </div>
        </div>
      </section>

      {/* FAQ */}
      <section className="cv-auto mx-auto max-w-4xl px-4 py-14 sm:px-6">
        <h2 data-reveal className="text-center text-2xl font-extrabold sm:text-3xl" style={{ color: 'var(--text)' }}>
          {t.faqHeading}
        </h2>
        <div className="mt-7 space-y-3">
          {FAQ_ITEMS.map((item, idx) => {
            const open = openFaq === idx;
            return (
              <div key={item.q} className="glass-card overflow-hidden rounded-2xl">
                <button
                  onClick={() => setOpenFaq(open ? null : idx)}
                  className="flex w-full items-center justify-between gap-4 px-4 py-4 text-left sm:px-5"
                >
                  <span className="text-sm font-semibold sm:text-base" style={{ color: 'var(--text)' }}>{item.q}</span>
                  <ChevronDown
                    className={`h-5 w-5 shrink-0 transition-transform duration-300 ${open ? 'rotate-180' : ''}`}
                    style={{ color: open ? 'var(--accent)' : 'var(--subtle)' }}
                  />
                </button>
                {open && (
                  <motion.div
                    initial={{ opacity: 0, height: 0 }}
                    animate={{ opacity: 1, height: 'auto' }}
                    transition={{ duration: 0.28, ease: [0.16, 1, 0.3, 1] }}
                    className="overflow-hidden border-t px-4 pb-4 pt-3 text-sm leading-relaxed sm:px-5"
                    style={{ borderColor: 'var(--border)', color: 'var(--muted)' }}
                  >
                    {item.a}
                  </motion.div>
                )}
              </div>
            );
          })}
        </div>
      </section>

      {/* FOOTER */}
      <footer className="border-t backdrop-blur-xl" style={{ borderColor: 'var(--border)', backgroundColor: 'color-mix(in srgb, var(--bg) 72%, transparent)' }}>
        <div className="mx-auto max-w-2xl px-4 pt-8">
          <SmartImage
            src="/opx-showcase.svg"
            alt="Opareex 120fps Motion Engine Showcase"
            width={640}
            height={200}
            className="mx-auto w-full rounded-2xl opacity-95 shadow-lg"
          />
        </div>
        <div className="mx-auto flex max-w-7xl flex-col items-center justify-between gap-4 px-4 py-8 text-center sm:flex-row sm:px-6 sm:text-left">
          <div className="flex items-center gap-3">
            <BrandLogo compact showWordmark={false} />
            <div>
              <p className="text-sm font-bold" style={{ color: 'var(--text)' }}>Opareex WhatsApp AI Agent</p>
              <p className="text-xs" style={{ color: 'var(--subtle)' }}>{t.footerNote}</p>
            </div>
          </div>
          <div className="flex flex-wrap items-center justify-center gap-4 text-xs" style={{ color: 'var(--muted)' }}>
            <a href="https://opareex.vercel.app" target="_blank" rel="noreferrer" className="inline-flex items-center gap-1 font-bold hover:underline" style={{ color: 'var(--accent)' }}>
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
