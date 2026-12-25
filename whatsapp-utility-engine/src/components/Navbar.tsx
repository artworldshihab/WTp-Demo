import {
  CalendarCheck,
  LayoutDashboard,
  MessageSquareMore,
  Sparkles,
  RotateCcw,
} from 'lucide-react';
import type { ViewTab } from '../types';

interface NavbarProps {
  activeTab: ViewTab;
  onSelectTab: (tab: ViewTab) => void;
  queuedCount: number;
  onResetDemo: () => void;
}

const TABS: {
  id: ViewTab;
  label: string;
  shortLabel: string;
  icon: typeof Sparkles;
}[] = [
  { id: 'landing', label: 'Overview', shortLabel: 'Home', icon: Sparkles },
  { id: 'booking', label: 'Public Booking', shortLabel: 'Book', icon: CalendarCheck },
  { id: 'dashboard', label: 'Owner Dashboard', shortLabel: 'Dashboard', icon: LayoutDashboard },
  { id: 'queue', label: 'Reminder Queue', shortLabel: 'Queue', icon: MessageSquareMore },
];

export function Navbar({ activeTab, onSelectTab, queuedCount, onResetDemo }: NavbarProps) {
  return (
    <header className="sticky top-0 z-40 border-b border-white/10 bg-[#0B1220]/80 backdrop-blur-xl">
      <div className="mx-auto flex max-w-7xl items-center justify-between gap-3 px-4 py-3 sm:px-6">
        <button
          onClick={() => onSelectTab('landing')}
          className="group flex shrink-0 items-center gap-2.5 text-left"
        >
          <div className="relative flex h-9 w-9 items-center justify-center rounded-xl bg-gradient-to-br from-[#FF7A1A] to-orange-600 shadow-lg shadow-[#FF7A1A]/25">
            <MessageSquareMore className="h-5 w-5 text-white" />
            <span className="absolute -right-0.5 -top-0.5 h-2.5 w-2.5 rounded-full border-2 border-[#0B1220] bg-[#14B8A6]" />
          </div>
          <div className="hidden sm:block">
            <p className="text-sm font-bold leading-none tracking-tight text-white group-hover:text-orange-100">
              WhatsApp Utility Engine
            </p>
            <p className="mt-1 text-[11px] font-medium leading-none text-slate-400">
              by <span className="text-[#14B8A6]">Opareex</span>
            </p>
          </div>
        </button>

        <nav
          aria-label="Primary"
          className="flex items-center gap-1 overflow-x-auto rounded-2xl border border-white/10 bg-white/[0.04] p-1"
        >
          {TABS.map((tab) => {
            const Icon = tab.icon;
            const active = activeTab === tab.id;
            return (
              <button
                key={tab.id}
                onClick={() => onSelectTab(tab.id)}
                className={`relative flex shrink-0 items-center gap-1.5 rounded-xl px-3 py-2 text-xs font-semibold transition-all sm:px-3.5 sm:text-sm ${
                  active
                    ? 'bg-[#FF7A1A] text-white shadow-md shadow-[#FF7A1A]/30'
                    : 'text-slate-300 hover:bg-white/[0.06] hover:text-white'
                }`}
              >
                <Icon className="h-4 w-4 shrink-0" />
                <span className="hidden md:inline">{tab.label}</span>
                <span className="md:hidden">{tab.shortLabel}</span>

                {tab.id === 'queue' && queuedCount > 0 && (
                  <span
                    className={`ml-0.5 inline-flex min-w-[20px] items-center justify-center rounded-full px-1.5 py-0.5 text-[10px] font-bold leading-none ${
                      active
                        ? 'bg-[#0B1220] text-[#14B8A6]'
                        : 'bg-[#14B8A6] text-[#0B1220]'
                    }`}
                  >
                    {queuedCount}
                  </span>
                )}
              </button>
            );
          })}
        </nav>

        <button
          onClick={onResetDemo}
          title="Reset demo seed data"
          className="hidden shrink-0 items-center gap-1.5 rounded-xl border border-white/10 bg-white/[0.04] px-3 py-2 text-xs font-medium text-slate-300 transition hover:border-white/25 hover:bg-white/[0.08] hover:text-white lg:flex"
        >
          <RotateCcw className="h-3.5 w-3.5" />
          Reset Demo
        </button>
      </div>
    </header>
  );
}
