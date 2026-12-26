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
import { useLanguage } from '../data/i18n';
import { BrandLogo } from './BrandLogo';
import { LottieAiOrb } from './LottieAiOrb';
import { SmartImage } from './SmartImage';
import { ParticleButton } from './KokonutActions';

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
  const { t } = useLanguage();
  const [openFaq, setOpenFaq] = useState<number | null>(0);
  const [demoStep, setDemoStep] = useState<number>(3);

  return (
    <div className="relative overflow-x-clip">
      {/* HERO */}
      <section className="relative mx-auto max-w-7xl px-4 pb-12 pt-8 sm:px-6 sm:pt-12 lg:pb-24 lg:pt-16">
        <div className="grid items-center gap-10 lg:grid-cols-12 lg:gap-14">
          <div className="lg:col-span-7">
            <div className="inline-flex max-w-full items-center gap-2 rounded-full border border-[#C7FF2E]/40 bg-[#C7FF2E]/10 px-3.5 py-1.5 text-[11px] font-semibold text-[#C7FF2E] backdrop-blur-xl sm:text-xs">
              <span className="relative flex h-2 w-2 shrink-0">
                <span className="live-ping absolute inline-flex h-full w-full rounded-full bg-[#C7FF2E]" />
                <span className="relative inline-flex h-2 w-2 rounded-full bg-[#C7FF2E]" />
              </span>
              <span className="truncate"><LottieAiOrb size={20} /> {t.heroBadge}</span>
            </div>

            <h1 data-split-title className="gpu-layer mt-5 text-[2rem] font-extrabold leading-[1.09] tracking-tight text-[#F7F7F1] sm:text-5xl lg:text-6xl">
              {t.heroTitleStart}{' '}
              <span className="text-aurora">{t.heroTitleHighlight}</span>
            </h1>

            <p className="mt-4 max-w-2xl text-sm leading-relaxed text-[#C9D0D6] sm:mt-5 sm:text-lg">
              {t.heroDesc}
            </p>

            <div className="mt-7 flex flex-col gap-3 sm:mt-8 sm:flex-row sm:flex-wrap sm:items-center">
              <button
                onClick={onFreeDemo}
                data-anime-chip className="btn-liquid group inline-flex w-full items-center justify-center gap-2 rounded-2xl px-6 py-3.5 text-sm font-extrabold text-[#0A0A0A] sm:w-auto sm:px-7"
              >
                <Zap className="h-4 w-4" />
                {t.ctaDemo}
                <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-1" />
              </button>
              <button
                onClick={() => onNavigate('dashboard')}
                className="btn-glass-pro inline-flex w-full items-center justify-center gap-2 rounded-2xl px-6 py-3.5 text-sm font-semibold text-[#F7F7F1] sm:w-auto"
              >
                {t.ctaDashboard}
              </button>
              <button
                onClick={() => onNavigate('auth')}
                className="inline-flex items-center justify-center gap-1.5 rounded-xl px-3 py-2 text-sm font-semibold text-[#C7FF2E] hover:text-[#F7F7F1]"
              >
                {t.login} / {t.register} →
              </button>
            </div>
          </div>

          {/* Animated Phone Mockup (responsive on narrow phones!) */}
          <div className="relative mx-auto w-full max-w-[360px] lg:col-span-5 lg:max-w-none">
            <div className="animate-spin-slow pointer-events-none absolute left-1/2 top-1/2 hidden h-[400px] w-[400px] -translate-x-1/2 -translate-y-1/2 rounded-full border border-dashed border-[#C7FF2E]/28 sm:block" />
            <div className="animate-spin-slower pointer-events-none absolute left-1/2 top-1/2 hidden h-[465px] w-[465px] -translate-x-1/2 -translate-y-1/2 rounded-full border border-[#C9D0D6]/16 sm:block" />

            <div className="animate-float-slow relative z-10 mx-auto w-full max-w-[360px] overflow-hidden rounded-[2rem] border border-[#C9D0D6]/28 bg-[#0A0A0A]/75 p-1.5 shadow-[0_32px_90px_-20px_rgba(0,0,0,0.95),0_0_55px_-20px_rgba(199,255,46,0.32)] backdrop-blur-2xl">
              <div className="relative overflow-hidden rounded-[1.65rem] border border-[#C9D0D6]/15 bg-[#0A0A0A]/92">
                <div className="animate-scanline pointer-events-none absolute inset-x-0 top-0 z-20 h-20 bg-gradient-to-b from-transparent via-[#C7FF2E]/12 to-transparent" />

                <div className="flex items-center justify-between border-b border-[#C9D0D6]/15 bg-[#F7F7F1]/[0.05] px-4 py-3">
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

                <div className="wa-wallpaper flex min-h-[260px] flex-col justify-end gap-2.5 p-3 text-[12px] sm:min-h-[300px] sm:p-3.5">
                  <div className="max-w-[88%] self-end rounded-2xl rounded-tr-sm border border-[#C7FF2E]/30 bg-[#1B2410] px-3 py-2 text-[#F7F7F1]">
                    <p>Apu party makeup er price koto? Ajke slot ache?</p>
                    <div className="mt-1 flex justify-end gap-1 text-[9px] text-[#C9D0D6]/80">
                      <span>02:14 PM</span>
                      <CheckCheck className="h-3 w-3 text-[#C7FF2E]" />
                    </div>
                  </div>

                  {demoStep >= 1 && (
                    <div className="animate-fade-in-up max-w-[92%] self-start rounded-2xl rounded-tl-sm border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.08] px-3 py-2 text-[#F7F7F1]">
                      <p>
                        Party Makeup <strong className="text-[#C7FF2E]">৳3,500</strong> (60 min). Free slots:
                      </p>
                      <div className="mt-2 flex flex-wrap gap-1.5">
                        <button
                          onClick={() => setDemoStep(2)}
                          className="rounded-lg border border-[#C7FF2E]/50 bg-[#C7FF2E]/15 px-2.5 py-1 text-[11px] font-semibold text-[#C7FF2E]"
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
                    <div className="animate-fade-in-up max-w-[78%] self-end rounded-2xl rounded-tr-sm border border-[#C7FF2E]/30 bg-[#1B2410] px-3 py-1.5 text-[#F7F7F1]">
                      Today • 04:00 PM book korun
                    </div>
                  )}

                  {demoStep >= 3 && (
                    <div className="animate-fade-in-up max-w-[94%] self-start rounded-2xl rounded-tl-sm border border-[#C7FF2E]/35 bg-gradient-to-br from-[#C7FF2E]/15 to-[#F7F7F1]/[0.06] px-3 py-2.5 text-[#F7F7F1]">
                      <p>
                        Booking confirm ✅ Party Makeup, Today 04:00 PM. Advance{' '}
                        <strong className="text-[#C7FF2E]">৳1,000</strong> link:
                      </p>
                      <p className="mt-1 break-all font-semibold text-[#C7FF2E] underline">
                        opareex.pay/sparkle/bk-408
                      </p>
                    </div>
                  )}
                </div>

                <div className="flex items-center justify-between border-t border-[#C9D0D6]/15 bg-[#F7F7F1]/[0.04] px-3 py-2 text-[11px] text-[#C9D0D6]">
                  <span>Interactive preview</span>
                  <button
                    onClick={() => setDemoStep((s) => (s >= 3 ? 1 : s + 1))}
                    className="btn-liquid rounded-lg px-2.5 py-1 text-[10px] font-extrabold text-[#0A0A0A]"
                  >
                    {demoStep >= 3 ? 'Replay' : 'Next →'}
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* FEATURES */}
      <section className="cv-auto relative border-y border-[#C9D0D6]/12 bg-[#F7F7F1]/[0.018] backdrop-blur-md">
        <div className="mx-auto max-w-7xl px-4 py-12 sm:px-6 sm:py-16">
          <div data-reveal className="max-w-2xl">
            <p className="text-xs font-bold uppercase tracking-widest text-[#C7FF2E]">
              {t.featuresLabel}
            </p>
            <h2 className="mt-2 text-2xl font-bold text-[#F7F7F1] sm:text-3xl">
              {t.featuresHeading}
            </h2>
          </div>

          <div className="mt-8 grid gap-3.5 sm:mt-10 sm:grid-cols-2 sm:gap-4 lg:grid-cols-4">
            {FEATURES.map((f) => {
              const Icon = f.icon;
              return (
                <div key={f.title} data-reveal className="glass-card glass-card-hover group rounded-2xl p-5">
                  <div className="flex h-10 w-10 items-center justify-center rounded-xl border border-[#C7FF2E]/35 bg-[#C7FF2E]/12 text-[#C7FF2E] transition-transform duration-300 group-hover:scale-110 group-hover:rotate-6">
                    <Icon className="h-5 w-5" />
                  </div>
                  <h3 className="mt-3.5 text-base font-bold text-[#F7F7F1]">{f.title}</h3>
                  <p className="mt-1.5 text-sm leading-relaxed text-[#C9D0D6]/85">{f.desc}</p>
                </div>
              );
            })}
          </div>
        </div>
      </section>

      {/* INDUSTRIES */}
      <section className="mx-auto max-w-7xl px-4 py-12 sm:px-6 sm:py-16">
        <div data-reveal className="flex flex-col justify-between gap-3 sm:flex-row sm:items-end">
          <div>
            <p className="text-xs font-bold uppercase tracking-widest text-[#C9D0D6]">
              {t.industriesLabel}
            </p>
            <h2 className="mt-2 text-2xl font-bold text-[#F7F7F1] sm:text-3xl">
              {t.industriesHeading}
            </h2>
          </div>
          <button
            onClick={() => onNavigate('website')}
            className="w-fit text-sm font-semibold text-[#C7FF2E] hover:text-[#F7F7F1]"
          >
            Preview Booking Page & QR →
          </button>
        </div>

        <div className="mt-7 grid gap-3.5 sm:mt-8 sm:grid-cols-2 sm:gap-4 lg:grid-cols-3">
          {INDUSTRIES.map((ind) => {
            const Icon = ind.icon;
            return (
              <div key={ind.name} data-reveal className="glass-card glass-card-hover group flex items-center gap-4 rounded-2xl p-4 sm:p-5">
                <div className="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl border border-[#C9D0D6]/25 bg-[#F7F7F1]/[0.06] text-[#C7FF2E] transition-transform duration-300 group-hover:scale-110">
                  <Icon className="h-5 w-5" />
                </div>
                <div className="min-w-0">
                  <h3 className="truncate font-bold text-[#F7F7F1]">{ind.name}</h3>
                  <p className="text-xs text-[#6F7780]">{ind.note}</p>
                </div>
              </div>
            );
          })}
        </div>
      </section>

      {/* PRICING */}
      <section className="cv-auto border-y border-[#C9D0D6]/12 bg-[#F7F7F1]/[0.015] backdrop-blur-md">
        <div className="mx-auto max-w-7xl px-4 py-12 sm:px-6 sm:py-16">
          <div data-reveal className="mx-auto max-w-2xl text-center">
            <p className="text-xs font-bold uppercase tracking-widest text-[#C7FF2E]">
              {t.pricingLabel}
            </p>
            <h2 className="mt-2 text-2xl font-bold text-[#F7F7F1] sm:text-3xl">
              {t.pricingHeading}
            </h2>
            <p className="mt-2 text-sm text-[#C9D0D6]">{t.pricingSub}</p>
          </div>

          <div className="mx-auto mt-8 grid max-w-4xl gap-5 sm:mt-10 md:grid-cols-2 md:gap-6">
            <div data-reveal className="holo-border">
              <div className="holo-inner flex h-full flex-col p-6 sm:p-7">
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <span className="rounded-full bg-[#C7FF2E] px-3 py-1 text-[11px] font-extrabold uppercase text-[#0A0A0A]">
                    Bangladesh Plan
                  </span>
                  <span className="text-[11px] font-semibold text-[#C9D0D6]">50% advance to start</span>
                </div>
                <div className="mt-5">
                  <div className="flex flex-wrap items-baseline gap-2">
                    <span className="text-3xl font-extrabold text-[#F7F7F1] sm:text-4xl">৳9,999</span>
                    <span className="text-sm text-[#6F7780]">one-time setup</span>
                  </div>
                  <p className="mt-1.5 text-lg font-bold text-[#C7FF2E]">
                    + ৳1,499 <span className="text-sm font-medium text-[#C9D0D6]">/ month</span>
                  </p>
                </div>
                <ul className="mt-5 flex-1 space-y-2.5 text-sm text-[#C9D0D6]">
                  {[
                    'Done-for-you setup with your services & hours',
                    'Bangla, Banglish & English auto-detect AI',
                    'Booking, Orders & QR menu store preview',
                    'bKash / Nagad advance links & due alerts',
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
                  className="btn-liquid mt-6 w-full rounded-xl py-3.5 text-sm font-extrabold text-[#0A0A0A]"
                >
                  {t.ctaDemo}
                </button>
              </div>
            </div>

            <div data-reveal className="glass-card glass-card-hover flex flex-col rounded-2xl p-6 sm:p-7">
              <span className="w-fit rounded-full border border-[#C9D0D6]/35 bg-[#F7F7F1]/[0.08] px-3 py-1 text-[11px] font-bold uppercase text-[#F7F7F1]">
                Global Plan
              </span>
              <div className="mt-5">
                <div className="flex items-baseline gap-2">
                  <span className="text-3xl font-extrabold text-[#F7F7F1] sm:text-4xl">$29</span>
                  <span className="text-sm text-[#6F7780]">/ month</span>
                </div>
                <p className="mt-1.5 text-sm text-[#C9D0D6]">
                  For international salons, clinics & e-commerce stores
                </p>
              </div>
              <ul className="mt-5 flex-1 space-y-2.5 text-sm text-[#C9D0D6]">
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
                className="btn-glass-pro mt-6 w-full rounded-xl py-3.5 text-sm font-bold text-[#F7F7F1]"
              >
                {t.ctaDemo}
              </button>
            </div>
          </div>
        </div>
      </section>

      {/* FAQ */}
      <section className="mx-auto max-w-4xl px-4 py-12 sm:px-6 sm:py-16">
        <h2 data-reveal className="text-center text-2xl font-bold text-[#F7F7F1] sm:text-3xl">
          {t.faqHeading}
        </h2>
        <div className="mt-7 space-y-3 sm:mt-8">
          {FAQ_ITEMS.map((item, idx) => {
            const open = openFaq === idx;
            return (
              <div key={item.q} data-reveal className="glass-card overflow-hidden rounded-2xl">
                <button
                  onClick={() => setOpenFaq(open ? null : idx)}
                  className="flex w-full items-center justify-between gap-4 px-4 py-4 text-left sm:px-5"
                >
                  <span className="text-sm font-semibold text-[#F7F7F1] sm:text-base">{item.q}</span>
                  <ChevronDown
                    className={`h-5 w-5 shrink-0 text-[#6F7780] transition-transform duration-300 ${
                      open ? 'rotate-180 text-[#C7FF2E]' : ''
                    }`}
                  />
                </button>
                {open && (
                  <div className="animate-fade-in-up border-t border-[#C9D0D6]/12 px-4 pb-4 pt-3 text-sm leading-relaxed text-[#C9D0D6] sm:px-5">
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
                {t.footerNote}
              </p>
            </div>
          </div>
          <div className="flex flex-wrap items-center justify-center gap-4 text-xs text-[#C9D0D6]">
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
        <div className="mx-auto max-w-2xl px-4 pb-8 pt-2">
          <SmartImage
            src="/opx-showcase.svg"
            alt="Opareex 120fps Motion Engine Showcase"
            width={640}
            height={200}
            className="mx-auto w-full rounded-2xl opacity-90 shadow-lg"
          />
        </div>
      </footer>
    </div>
  );
}
