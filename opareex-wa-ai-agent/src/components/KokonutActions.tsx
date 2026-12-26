import { useEffect, useState, type ReactNode } from 'react';
import { AnimatePresence, motion } from 'motion/react';
import {
  Bot,
  BookOpen,
  CalendarCheck,
  CheckSquare,
  Globe,
  Inbox,
  LayoutDashboard,
  PieChart,
  Printer,
  Search,
  ShoppingBag,
  Sparkles,
  User,
} from 'lucide-react';
import type { ViewTab } from '../types';

/**
 * Kokonut UI-inspired Particle Burst Button using motion/react springs.
 */
export function ParticleButton({
  children,
  onClick,
  className = '',
}: {
  children: ReactNode;
  onClick?: () => void;
  className?: string;
}) {
  const [burstId, setBurstId] = useState(0);

  const handleClick = () => {
    setBurstId((n) => n + 1);
    onClick?.();
  };

  return (
    <div className="relative inline-flex">
      <motion.button
        whileHover={{ scale: 1.03, y: -2 }}
        whileTap={{ scale: 0.96 }}
        transition={{ type: 'spring', stiffness: 420, damping: 24 }}
        onClick={handleClick}
        className={`btn-liquid gpu-layer ${className}`}
      >
        {children}
      </motion.button>
      <AnimatePresence>
        {burstId > 0 && (
          <div key={burstId} className="pointer-events-none absolute inset-0 flex items-center justify-center">
            {Array.from({ length: 8 }).map((_, i) => {
              const angle = (i / 8) * Math.PI * 2;
              const dist = 36 + (i % 2) * 14;
              return (
                <motion.span
                  key={i}
                  initial={{ x: 0, y: 0, opacity: 1, scale: 1 }}
                  animate={{
                    x: Math.cos(angle) * dist,
                    y: Math.sin(angle) * dist,
                    opacity: 0,
                    scale: 0.2,
                  }}
                  exit={{ opacity: 0 }}
                  transition={{ duration: 0.55, ease: [0.16, 1, 0.3, 1] }}
                  className="absolute h-2 w-2 rounded-full"
                  style={{ backgroundColor: 'var(--accent)' }}
                />
              );
            })}
          </div>
        )}
      </AnimatePresence>
    </div>
  );
}

/**
 * Kokonut UI-inspired Ctrl+K / ⌘+K Action Search Command Palette.
 */
export function CommandPalette({
  open,
  onClose,
  onNavigate,
  onOpenPrinter,
}: {
  open: boolean;
  onClose: () => void;
  onNavigate: (tab: ViewTab) => void;
  onOpenPrinter: () => void;
}) {
  const [query, setQuery] = useState('');

  useEffect(() => {
    if (!open) setQuery('');
  }, [open]);

  const actions = [
    { id: 'landing', label: 'Overview / Landing Page', hint: 'Home', icon: Sparkles, run: () => onNavigate('landing') },
    { id: 'dashboard', label: 'Owner Dashboard', hint: 'KPIs', icon: LayoutDashboard, run: () => onNavigate('dashboard') },
    { id: 'clients', label: 'Clients & 100K Hisab Ledger', hint: 'Accounting', icon: BookOpen, run: () => onNavigate('clients') },
    { id: 'tasks', label: 'Tasks & Team Board', hint: 'Work', icon: CheckSquare, run: () => onNavigate('tasks') },
    { id: 'inbox', label: 'Inbox / CRM Chats', hint: 'WhatsApp', icon: Inbox, run: () => onNavigate('inbox') },
    { id: 'booking', label: 'Bookings & Reminders', hint: 'Slots', icon: CalendarCheck, run: () => onNavigate('booking') },
    { id: 'orders', label: 'Numbered Orders', hint: 'Sales', icon: ShoppingBag, run: () => onNavigate('orders') },
    { id: 'agent', label: 'AI Setup & Auto-Detect API', hint: 'Models', icon: Bot, run: () => onNavigate('agent') },
    { id: 'website', label: 'Public Booking & QR Menu', hint: 'Store', icon: Globe, run: () => onNavigate('website') },
    { id: 'reports', label: 'Reports & Bklit Charts', hint: 'Analytics', icon: PieChart, run: () => onNavigate('reports') },
    { id: 'printer', label: 'Open OPX-T90X Thermal Printer', hint: 'POS', icon: Printer, run: onOpenPrinter },
    { id: 'auth', label: 'Login / Register Account', hint: 'Auth', icon: User, run: () => onNavigate('auth') },
  ];

  const q = query.trim().toLowerCase();
  const filtered = actions.filter(
    (a) => !q || a.label.toLowerCase().includes(q) || a.hint.toLowerCase().includes(q)
  );

  return (
    <AnimatePresence>
      {open && (
        <motion.div
          data-lenis-prevent
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          exit={{ opacity: 0 }}
          transition={{ duration: 0.18 }}
          className="fixed inset-0 z-[95] flex items-start justify-center bg-black/60 p-4 pt-[14vh] backdrop-blur-sm"
          onClick={onClose}
        >
          <motion.div
            initial={{ opacity: 0, scale: 0.94, y: -12 }}
            animate={{ opacity: 1, scale: 1, y: 0 }}
            exit={{ opacity: 0, scale: 0.95, y: -8 }}
            transition={{ duration: 0.24, ease: [0.16, 1, 0.3, 1] }}
            onClick={(e) => e.stopPropagation()}
            className="glass-card w-full max-w-lg overflow-hidden rounded-2xl shadow-2xl"
          >
            <div className="flex items-center gap-2.5 border-b px-4 py-3" style={{ borderColor: 'var(--border)' }}>
              <Search className="h-4 w-4 shrink-0" style={{ color: 'var(--accent)' }} />
              <input
                autoFocus
                value={query}
                onChange={(e) => setQuery(e.target.value)}
                placeholder="Jump to any screen or action (ESC to close)..."
                className="w-full bg-transparent text-sm outline-none"
                style={{ color: 'var(--text)' }}
              />
              <kbd className="rounded border px-1.5 py-0.5 font-mono text-[10px]" style={{ borderColor: 'var(--border)', color: 'var(--subtle)' }}>
                ESC
              </kbd>
            </div>
            <div className="max-h-72 space-y-0.5 overflow-y-auto p-2">
              {filtered.map((a) => {
                const Icon = a.icon;
                return (
                  <button
                    key={a.id}
                    onClick={() => {
                      a.run();
                      onClose();
                    }}
                    className="flex w-full items-center justify-between rounded-xl px-3 py-2.5 text-left text-xs font-semibold transition hover:bg-white/[0.07]"
                    style={{ color: 'var(--text)' }}
                  >
                    <span className="flex items-center gap-2.5">
                      <Icon className="h-4 w-4" style={{ color: 'var(--accent)' }} />
                      {a.label}
                    </span>
                    <span className="rounded-md px-1.5 py-0.5 text-[10px]" style={{ backgroundColor: 'color-mix(in srgb, var(--accent) 14%, transparent)', color: 'var(--accent)' }}>
                      {a.hint}
                    </span>
                  </button>
                );
              })}
            </div>
          </motion.div>
        </motion.div>
      )}
    </AnimatePresence>
  );
}
