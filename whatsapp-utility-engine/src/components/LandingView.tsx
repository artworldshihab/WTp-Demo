import { useState } from 'react';
import {
  ArrowRight,
  BellRing,
  CalendarCheck,
  Check,
  ChevronDown,
  LayoutDashboard,
  PhoneMissed,
  Star,
  UserX,
  Wallet,
  ExternalLink,
  MessageSquareMore,
  Sparkles,
} from 'lucide-react';
import type { ViewTab } from '../types';
import { FAQ_ITEMS } from '../data/seed';
import { buildWhatsAppMessage } from '../data/templates';
import { WhatsAppMockup } from './WhatsAppMockup';

interface LandingViewProps {
  onNavigate: (tab: ViewTab) => void;
  onDemoRequest: () => void;
}

const PROBLEMS = [
  {
    icon: PhoneMissed,
    title: 'Missed calls lose bookings',
    desc: 'While serving a client or teaching a batch, incoming calls go unanswered and customers move to the next shop.',
    stat: 'Lost leads',
  },
  {
    icon: UserX,
    title: 'Sudden no-shows waste slots',
    desc: 'Without timely reminders, clients forget appointments and prime evening slots stay empty.',
    stat: 'Empty chairs',
  },
  {
    icon: Wallet,
    title: 'Forgotten dues pile up',
    desc: 'Chasing partial payments awkwardly on phone calls eats hours every week and hurts cash flow.',
    stat: 'Unpaid balances',
  },
  {
    icon: Star,
    title: 'Zero Google reviews',
    desc: 'Happy clients leave without reviewing simply because nobody sends them the direct link at the right moment.',
    stat: 'Low local trust',
  },
];

const FEATURES = [
  {
    icon: CalendarCheck,
    title: 'Online Booking Page',
    desc: 'Branded 24/7 page with service prices, durations, live slot conflict protection, and mobile-first UX.',
    accent: 'from-[#FF7A1A]/20 to-orange-500/5 border-[#FF7A1A]/25 text-[#FF7A1A]',
  },
  {
    icon: BellRing,
    title: 'WhatsApp Reminders',
    desc: 'Automatic confirmation, 1-day before, and 2-hour before reminders sent in natural Bangla/Banglish.',
    accent: 'from-[#14B8A6]/20 to-teal-500/5 border-[#14B8A6]/25 text-[#14B8A6]',
  },
  {
    icon: Wallet,
    title: 'Due Collection',
    desc: 'Track overdue amounts and fire polite bKash payment reminders with one tap from the owner dashboard.',
    accent: 'from-amber-400/20 to-amber-500/5 border-amber-400/25 text-amber-300',
  },
  {
    icon: Star,
    title: 'Review Requests',
    desc: 'Mark a service as Done and automatically send your direct Google review link while satisfaction is highest.',
    accent: 'from-sky-400/20 to-sky-500/5 border-sky-400/25 text-sky-300',
  },
  {
    icon: LayoutDashboard,
    title: 'Owner Dashboard',
    desc: 'See today’s bookings, confirmed count, advance collected (৳), due remaining (৳), and no-shows at a glance.',
    accent: 'from-indigo-400/20 to-indigo-500/5 border-indigo-400/25 text-indigo-300',
  },
];

export function LandingView({ onNavigate, onDemoRequest }: LandingViewProps) {
  const [openFaq, setOpenFaq] = useState<number | null>(0);

  const sampleConfirm = buildWhatsAppMessage('confirmation', {
    name: 'Nusrat',
    service: 'Bridal Makeover',
    date: 'Tomorrow',
    time: '04:00 PM',
  });

  const sampleReminder = buildWhatsAppMessage('reminder_2h', {
    name: 'Nusrat',
    time: '04:00 PM',
  });

  return (
    <div className="relative overflow-hidden">
      <div className="pointer-events-none absolute -top-24 left-1/2 h-[420px] w-[760px] -translate-x-1/2 rounded-full bg-[#FF7A1A]/15 blur-[120px] animate-pulse-soft" />
      <div className="pointer-events-none absolute right-0 top-[360px] h-[340px] w-[420px] rounded-full bg-[#14B8A6]/12 blur-[120px]" />

      <section className="relative mx-auto max-w-7xl px-4 pb-16 pt-12 sm:px-6 lg:pb-24 lg:pt-16">
        <div className="grid items-center gap-12 lg:grid-cols-12">
          <div className="animate-fade-in-up lg:col-span-7">
            <div className="inline-flex items-center gap-2 rounded-full border border-[#14B8A6]/30 bg-[#14B8A6]/10 px-3.5 py-1.5 text-xs font-semibold text-[#14B8A6]">
              <Sparkles className="h-3.5 w-3.5" />
              Built for Bangladesh • Salons, Clinics & Coaching Centers
            </div>

            <h1 className="mt-5 text-4xl font-extrabold leading-[1.1] tracking-tight text-white sm:text-5xl lg:text-6xl">
              Booking, reminder, due —{' '}
              <span className="bg-gradient-to-r from-[#FF7A1A] via-orange-400 to-[#14B8A6] bg-clip-text text-transparent">
                sob WhatsApp e automatic.
              </span>
            </h1>

            <p className="mt-5 max-w-2xl text-base leading-relaxed text-slate-300 sm:text-lg">
              Stop losing appointments to missed calls, forgotten dues, and silent no-shows.
              Customers book online in 30 seconds — and WhatsApp automatically sends confirmations,
              reminders, bKash due alerts, and Google review requests.
            </p>

            <div className="mt-8 flex flex-wrap items-center gap-3.5">
              <button
                onClick={() => onNavigate('booking')}
                className="group inline-flex items-center gap-2 rounded-2xl bg-[#FF7A1A] px-6 py-3.5 text-sm font-bold text-white shadow-xl shadow-[#FF7A1A]/30 transition hover:bg-orange-500"
              >
                Try Live Booking Demo
                <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-0.5" />
              </button>
              <button
                onClick={() => onNavigate('dashboard')}
                className="inline-flex items-center gap-2 rounded-2xl border border-white/15 bg-white/[0.05] px-6 py-3.5 text-sm font-semibold text-white transition hover:border-[#14B8A6]/50 hover:bg-[#14B8A6]/10"
              >
                Open Owner Dashboard
              </button>
            </div>

            <div className="mt-8 flex flex-wrap items-center gap-x-6 gap-y-2 text-xs font-medium text-slate-400">
              <span className="inline-flex items-center gap-1.5">
                <Check className="h-4 w-4 text-[#14B8A6]" /> Bangla / Banglish templates
              </span>
              <span className="inline-flex items-center gap-1.5">
                <Check className="h-4 w-4 text-[#14B8A6]" /> bKash due reminders
              </span>
              <span className="inline-flex items-center gap-1.5">
                <Check className="h-4 w-4 text-[#14B8A6]" /> Slot conflict prevention
              </span>
            </div>
          </div>

          <div className="lg:col-span-5">
            <div className="relative">
              <div className="pointer-events-none absolute -inset-4 rounded-[2.5rem] bg-gradient-to-tr from-[#FF7A1A]/20 via-transparent to-[#14B8A6]/20 blur-2xl" />
              <div className="relative">
                <WhatsAppMockup
                  message={sampleConfirm}
                  secondaryMessage={sampleReminder}
                  timestamp="03:12 PM"
                />
                <div className="mt-3 flex items-center justify-center gap-2 text-xs text-slate-400">
                  <span className="h-2 w-2 rounded-full bg-[#14B8A6]" />
                  Live preview: Sparkle Studio, Dhanmondi
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      <section className="border-y border-white/10 bg-white/[0.015]">
        <div className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
          <div className="max-w-2xl">
            <p className="text-xs font-bold uppercase tracking-widest text-[#FF7A1A]">
              The Problem
            </p>
            <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
              Every missed follow-up quietly leaks revenue
            </h2>
            <p className="mt-2 text-sm text-slate-400 sm:text-base">
              Manual notebooks and Messenger chats cannot keep up during peak hours.
            </p>
          </div>

          <div className="mt-10 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
            {PROBLEMS.map((p) => {
              const Icon = p.icon;
              return (
                <div key={p.title} className="glass-card rounded-2xl p-5">
                  <div className="flex items-center justify-between">
                    <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-rose-500/15 text-rose-300">
                      <Icon className="h-5 w-5" />
                    </div>
                    <span className="rounded-full bg-white/[0.06] px-2.5 py-1 text-[10px] font-semibold uppercase tracking-wide text-slate-300">
                      {p.stat}
                    </span>
                  </div>
                  <h3 className="mt-4 text-base font-bold text-white">{p.title}</h3>
                  <p className="mt-1.5 text-sm leading-relaxed text-slate-400">{p.desc}</p>
                </div>
              );
            })}
          </div>
        </div>
      </section>

      <section className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
        <div className="flex flex-col items-start justify-between gap-4 sm:flex-row sm:items-end">
          <div className="max-w-2xl">
            <p className="text-xs font-bold uppercase tracking-widest text-[#14B8A6]">
              Everything Automated
            </p>
            <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
              One lightweight engine for bookings, reminders & dues
            </h2>
          </div>
          <button
            onClick={() => onNavigate('queue')}
            className="inline-flex items-center gap-1.5 text-sm font-semibold text-[#14B8A6] transition hover:text-teal-300"
          >
            Inspect WhatsApp Queue <ArrowRight className="h-4 w-4" />
          </button>
        </div>

        <div className="mt-10 grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
          {FEATURES.map((f) => {
            const Icon = f.icon;
            return (
              <div
                key={f.title}
                className="glass-card glass-card-hover flex flex-col rounded-2xl p-6"
              >
                <div
                  className={`flex h-11 w-11 items-center justify-center rounded-xl border bg-gradient-to-br ${f.accent}`}
                >
                  <Icon className="h-5 w-5" />
                </div>
                <h3 className="mt-4 text-lg font-bold text-white">{f.title}</h3>
                <p className="mt-2 text-sm leading-relaxed text-slate-400">{f.desc}</p>
              </div>
            );
          })}

          <button
            onClick={() => onNavigate('booking')}
            className="group flex flex-col items-start justify-between rounded-2xl border border-dashed border-[#FF7A1A]/40 bg-[#FF7A1A]/[0.06] p-6 text-left transition hover:bg-[#FF7A1A]/[0.11]"
          >
            <div>
              <span className="inline-flex items-center gap-1.5 rounded-full bg-[#FF7A1A]/20 px-2.5 py-1 text-[11px] font-semibold text-orange-200">
                <MessageSquareMore className="h-3.5 w-3.5" /> Interactive Walkthrough
              </span>
              <h3 className="mt-4 text-lg font-bold text-white">
                Test the full client flow now
              </h3>
              <p className="mt-1.5 text-sm text-slate-300">
                Book a service on Sparkle Studio, watch the slot lock, check your dashboard stats,
                and send queued WhatsApp messages.
              </p>
            </div>
            <span className="mt-5 inline-flex items-center gap-1.5 text-sm font-bold text-[#FF7A1A]">
              Start Walkthrough
              <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-1" />
            </span>
          </button>
        </div>
      </section>

      <section className="border-y border-white/10 bg-white/[0.015]">
        <div className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
          <div className="mx-auto max-w-2xl text-center">
            <p className="text-xs font-bold uppercase tracking-widest text-[#FF7A1A]">
              Transparent Pricing
            </p>
            <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
              Simple plans. No hidden contracts.
            </h2>
            <p className="mt-2 text-sm text-slate-400">
              See your own business running inside a live demo before you pay anything.
            </p>
          </div>

          <div className="mx-auto mt-10 grid max-w-4xl gap-6 md:grid-cols-2">
            <div className="glass-card relative flex flex-col rounded-2xl border-[#FF7A1A]/45 p-7 ring-1 ring-[#FF7A1A]/25">
              <div className="inline-flex w-fit items-center rounded-full bg-[#FF7A1A] px-3 py-1 text-[11px] font-bold uppercase tracking-wide text-white">
                Bangladesh Plan
              </div>
              <div className="mt-5">
                <div className="flex items-baseline gap-2">
                  <span className="text-4xl font-extrabold text-white">৳9,999</span>
                  <span className="text-sm font-medium text-slate-400">one-time setup</span>
                </div>
                <p className="mt-1.5 text-lg font-bold text-[#14B8A6]">
                  + ৳1,499 <span className="text-sm font-medium text-slate-300">/ month</span>
                </p>
              </div>
              <ul className="mt-6 flex-1 space-y-3 text-sm text-slate-300">
                {[
                  'Custom online booking page for your brand',
                  'Bangla / Banglish WhatsApp templates',
                  'Confirmation, 1-day & 2-hour reminders',
                  'bKash due reminder workflow',
                  'Google review automation + Owner Dashboard',
                  'Setup & onboarding support by Opareex',
                ].map((item) => (
                  <li key={item} className="flex items-start gap-2.5">
                    <Check className="mt-0.5 h-4 w-4 shrink-0 text-[#14B8A6]" />
                    <span>{item}</span>
                  </li>
                ))}
              </ul>
              <button
                onClick={onDemoRequest}
                className="mt-7 w-full rounded-xl bg-[#FF7A1A] py-3.5 text-sm font-bold text-white shadow-lg shadow-[#FF7A1A]/25 transition hover:bg-orange-500"
              >
                Free Demo First
              </button>
            </div>

            <div className="glass-card flex flex-col rounded-2xl p-7">
              <div className="inline-flex w-fit items-center rounded-full border border-[#14B8A6]/40 bg-[#14B8A6]/15 px-3 py-1 text-[11px] font-bold uppercase tracking-wide text-[#14B8A6]">
                International
              </div>
              <div className="mt-5">
                <div className="flex items-baseline gap-2">
                  <span className="text-4xl font-extrabold text-white">$29</span>
                  <span className="text-sm font-medium text-slate-400">/ month</span>
                </div>
                <p className="mt-1.5 text-sm text-slate-400">
                  For global salons, clinics & service studios
                </p>
              </div>
              <ul className="mt-6 flex-1 space-y-3 text-sm text-slate-300">
                {[
                  'Everything in the Bangladesh plan',
                  'English & multilingual WhatsApp templates',
                  'Local currency formatting & timezone support',
                  'Priority webhook & API integration option',
                  'Self-serve dashboard & review tracking',
                ].map((item) => (
                  <li key={item} className="flex items-start gap-2.5">
                    <Check className="mt-0.5 h-4 w-4 shrink-0 text-[#14B8A6]" />
                    <span>{item}</span>
                  </li>
                ))}
              </ul>
              <button
                onClick={onDemoRequest}
                className="mt-7 w-full rounded-xl border border-white/15 bg-white/[0.06] py-3.5 text-sm font-bold text-white transition hover:border-[#14B8A6]/50 hover:bg-[#14B8A6]/15"
              >
                Free Demo First
              </button>
            </div>
          </div>
        </div>
      </section>

      <section className="mx-auto max-w-4xl px-4 py-16 sm:px-6">
        <div className="text-center">
          <p className="text-xs font-bold uppercase tracking-widest text-[#14B8A6]">FAQ</p>
          <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
            Common questions from owners
          </h2>
        </div>

        <div className="mt-8 space-y-3">
          {FAQ_ITEMS.map((item, idx) => {
            const isOpen = openFaq === idx;
            return (
              <div key={item.q} className="glass-card overflow-hidden rounded-2xl">
                <button
                  onClick={() => setOpenFaq(isOpen ? null : idx)}
                  className="flex w-full items-center justify-between gap-4 px-5 py-4 text-left"
                >
                  <span className="text-sm font-semibold text-white sm:text-base">{item.q}</span>
                  <ChevronDown
                    className={`h-5 w-5 shrink-0 text-slate-400 transition-transform ${
                      isOpen ? 'rotate-180 text-[#FF7A1A]' : ''
                    }`}
                  />
                </button>
                {isOpen && (
                  <div className="border-t border-white/5 px-5 pb-4 pt-3 text-sm leading-relaxed text-slate-300">
                    {item.a}
                  </div>
                )}
              </div>
            );
          })}
        </div>
      </section>

      <footer className="border-t border-white/10 bg-[#080E1A]">
        <div className="mx-auto flex max-w-7xl flex-col items-center justify-between gap-4 px-4 py-8 text-center sm:flex-row sm:px-6 sm:text-left">
          <div>
            <p className="text-sm font-bold text-white">
              WhatsApp Utility Engine{' '}
              <span className="font-medium text-slate-400">by Opareex</span>
            </p>
            <p className="mt-0.5 text-xs text-slate-500">
              Booking, reminder, due — automated for service businesses in Bangladesh.
            </p>
          </div>
          <div className="flex flex-wrap items-center justify-center gap-4 text-xs text-slate-400">
            <a
              href="https://opareex.vercel.app"
              target="_blank"
              rel="noreferrer"
              className="inline-flex items-center gap-1 font-semibold text-[#14B8A6] transition hover:text-teal-300"
            >
              opareex.vercel.app <ExternalLink className="h-3.5 w-3.5" />
            </a>
            <span className="text-slate-600">•</span>
            <span>© {new Date().getFullYear()} Opareex</span>
          </div>
        </div>
      </footer>
    </div>
  );
}
