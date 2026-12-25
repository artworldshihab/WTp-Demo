import { useState } from 'react';
import {
  BookOpen,
  Bot,
  CalendarCheck,
  Check,
  CheckSquare,
  ChevronLeft,
  ChevronRight,
  Globe,
  Inbox,
  Languages,
  LayoutDashboard,
  LogIn,
  LogOut,
  Menu,
  Palette,
  PieChart,
  Printer,
  RotateCcw,
  ShoppingBag,
  Sparkles,
  UserCircle2,
  X,
} from 'lucide-react';
import type { AuthUser, ViewTab } from '../types';
import { LANGUAGES, useLanguage } from '../data/i18n';
import { THEMES, useTheme } from '../data/themes';
import { BrandLogo } from './BrandLogo';

interface SidebarProps {
  activeTab: ViewTab;
  onSelect: (tab: ViewTab) => void;
  attentionCount: number;
  queuedCount: number;
  pendingTasksCount: number;
  collapsed: boolean;
  onToggleCollapse: () => void;
  onReset: () => void;
  onOpenPrinter: () => void;
  authUser: AuthUser | null;
  onLogout: () => void;
}

export function Sidebar({
  activeTab,
  onSelect,
  attentionCount,
  queuedCount,
  pendingTasksCount,
  collapsed,
  onToggleCollapse,
  onReset,
  onOpenPrinter,
  authUser,
  onLogout,
}: SidebarProps) {
  const { lang, meta, t, setLang } = useLanguage();
  const { theme, setThemeId } = useTheme();
  const [mobileOpen, setMobileOpen] = useState(false);
  const [themeOpen, setThemeOpen] = useState(false);
  const [langOpen, setLangOpen] = useState(false);

  const navItems: { id: ViewTab; label: string; icon: typeof Sparkles; badge?: number }[] = [
    { id: 'landing', label: t.navOverview, icon: Sparkles },
    { id: 'dashboard', label: t.navDashboard, icon: LayoutDashboard },
    { id: 'clients', label: t.navClients || 'Clients / Hisab', icon: BookOpen },
    { id: 'tasks', label: t.navTasks, icon: CheckSquare, badge: pendingTasksCount },
    { id: 'inbox', label: t.navInbox, icon: Inbox, badge: attentionCount },
    { id: 'booking', label: t.navBooking, icon: CalendarCheck, badge: queuedCount },
    { id: 'orders', label: t.navOrders, icon: ShoppingBag },
    { id: 'agent', label: t.navAgent, icon: Bot },
    { id: 'website', label: t.navWebsite, icon: Globe },
    { id: 'reports', label: t.navReports, icon: PieChart },
  ];

  const handleNav = (tab: ViewTab) => {
    onSelect(tab);
    setMobileOpen(false);
  };

  const renderControls = (isMini: boolean) => (
    <div className="space-y-2 border-t pt-3" style={{ borderColor: 'var(--border)' }}>
      <button
        onClick={() => { onOpenPrinter(); setMobileOpen(false); }}
        className={`btn-glass-pro flex w-full items-center gap-2.5 rounded-xl px-3 py-2 text-xs font-semibold ${
          isMini ? 'justify-center px-2' : 'justify-between'
        }`}
      >
        <span className="flex items-center gap-2">
          <Printer className="h-4 w-4 shrink-0" style={{ color: 'var(--accent)' }} />
          {!isMini && <span className="truncate leading-normal">OPX-T90X Printer</span>}
        </span>
        {!isMini && (
          <span className="rounded px-1.5 py-0.5 text-[9px] font-extrabold" style={{ backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' }}>
            POS
          </span>
        )}
      </button>

      <button
        onClick={() => setThemeOpen(true)}
        className={`btn-glass-pro flex w-full items-center gap-2.5 rounded-xl px-3 py-2 text-xs font-semibold ${
          isMini ? 'justify-center px-2' : 'justify-between'
        }`}
      >
        <span className="flex items-center gap-2">
          <Palette className="h-4 w-4 shrink-0" style={{ color: 'var(--accent)' }} />
          {!isMini && <span className="truncate leading-normal">{theme.name}</span>}
        </span>
        {!isMini && (
          <span className="h-3.5 w-3.5 shrink-0 rounded-full border border-black/15" style={{ backgroundColor: theme.accent }} />
        )}
      </button>

      <button
        onClick={() => setLangOpen(true)}
        className={`btn-glass-pro flex w-full items-center gap-2.5 rounded-xl px-3 py-2 text-xs font-semibold ${
          isMini ? 'justify-center px-2' : 'justify-between'
        }`}
      >
        <span className="flex items-center gap-2">
          <Languages className="h-4 w-4 shrink-0" style={{ color: 'var(--accent)' }} />
          {!isMini && <span className="truncate leading-normal">{meta.nativeName}</span>}
        </span>
        {!isMini && (
          <span
            className="rounded-md px-1.5 py-0.5 text-[10px] font-extrabold tracking-wide"
            style={{ backgroundColor: 'color-mix(in srgb, var(--accent) 16%, transparent)', color: 'var(--accent)' }}
          >
            {meta.iso}
          </span>
        )}
      </button>

      {authUser ? (
        <div
          className={`flex items-center gap-2 rounded-xl border px-2.5 py-2 ${isMini ? 'justify-center' : 'justify-between'}`}
          style={{ borderColor: 'var(--border)', backgroundColor: 'color-mix(in srgb, var(--text) 5%, transparent)' }}
        >
          <button onClick={() => handleNav('dashboard')} className="flex min-w-0 items-center gap-2 text-left">
            <UserCircle2 className="h-5 w-5 shrink-0" style={{ color: 'var(--accent)' }} />
            {!isMini && (
              <div className="min-w-0">
                <p className="truncate text-xs font-bold leading-normal" style={{ color: 'var(--text)' }}>{authUser.name}</p>
                <p className="truncate text-[10px] leading-normal" style={{ color: 'var(--subtle)' }}>{authUser.businessName}</p>
              </div>
            )}
          </button>
          {!isMini && (
            <button onClick={onLogout} title={t.logout} className="rounded-lg p-1.5 opacity-75 hover:opacity-100" style={{ color: 'var(--text)' }}>
              <LogOut className="h-3.5 w-3.5" />
            </button>
          )}
        </div>
      ) : (
        <button
          onClick={() => handleNav('auth')}
          className="btn-liquid flex w-full items-center justify-center gap-2 rounded-xl px-3 py-2.5 text-xs font-extrabold leading-normal"
        >
          <LogIn className="h-4 w-4 shrink-0" />
          {!isMini && <span>{t.loginRegister}</span>}
        </button>
      )}

      {!isMini && (
        <button
          onClick={onReset}
          className="flex w-full items-center justify-center gap-1.5 rounded-xl py-1.5 text-[11px] font-medium leading-normal opacity-75 hover:opacity-100"
          style={{ color: 'var(--subtle)' }}
        >
          <RotateCcw className="h-3 w-3" /> {t.resetDemo}
        </button>
      )}
    </div>
  );

  return (
    <>
      {/* LIQUID TRANSPARENT DESKTOP LEFT SIDEBAR */}
      <aside
        className={`liquid-dock sticky top-0 z-40 hidden h-[100dvh] shrink-0 flex-col border-y-0 border-l-0 p-3 transition-[width] duration-300 lg:flex ${
          collapsed ? 'w-[78px]' : 'w-[264px]'
        }`}
        style={{ transitionTimingFunction: 'cubic-bezier(0.22, 1, 0.36, 1)' }}
      >
        <div className={`mb-4 flex items-center ${collapsed ? 'justify-center' : 'justify-between'} gap-2 px-1 pt-1`}>
          <button onClick={() => handleNav('landing')} className="min-w-0 text-left">
            <BrandLogo compact={collapsed} showWordmark={!collapsed} />
          </button>
          {!collapsed && (
            <button onClick={onToggleCollapse} title="Collapse" className="rounded-lg border p-1.5 hover:opacity-100" style={{ borderColor: 'var(--border)', color: 'var(--muted)' }}>
              <ChevronLeft className="h-4 w-4" />
            </button>
          )}
        </div>

        {collapsed && (
          <button onClick={onToggleCollapse} title="Expand" className="mx-auto mb-3 rounded-lg border p-1.5" style={{ borderColor: 'var(--border)', color: 'var(--muted)' }}>
            <ChevronRight className="h-4 w-4" />
          </button>
        )}

        <nav aria-label="Sidebar" className="flex-1 space-y-1 overflow-y-auto pr-0.5">
          {navItems.map((item) => {
            const Icon = item.icon;
            const active = activeTab === item.id;
            return (
              <button
                key={item.id}
                onClick={() => handleNav(item.id)}
                title={collapsed ? item.label : undefined}
                className={`group flex w-full items-center gap-3 rounded-xl px-3 py-2.5 text-sm font-semibold leading-normal ${
                  collapsed ? 'justify-center px-2' : 'justify-between'
                } ${active ? 'nav-tab-active font-extrabold' : 'hover:bg-[color-mix(in_srgb,var(--text)_7%,transparent)]'}`}
                style={active ? undefined : { color: 'var(--muted)' }}
              >
                <span className="flex min-w-0 items-center gap-3">
                  <Icon className="h-4 w-4 shrink-0 transition-transform duration-300 group-hover:scale-110" />
                  {!collapsed && <span className="truncate">{item.label}</span>}
                </span>
                {!collapsed && item.badge !== undefined && item.badge > 0 && (
                  <span
                    className="inline-flex min-w-[20px] items-center justify-center rounded-full px-1.5 py-0.5 text-[10px] font-extrabold leading-none"
                    style={active ? { backgroundColor: 'var(--accent-ink)', color: 'var(--accent)' } : { backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' }}
                  >
                    {item.badge}
                  </span>
                )}
              </button>
            );
          })}
        </nav>

        {renderControls(collapsed)}
      </aside>

      {/* MOBILE COMPACT TOP BAR */}
      <header className="sticky top-0 z-40 px-2.5 pt-2 lg:hidden">
        <div className="liquid-dock flex items-center justify-between gap-2 rounded-2xl px-3 py-2">
          <div className="flex items-center gap-2">
            <button onClick={() => setMobileOpen(true)} aria-label="Menu" className="rounded-xl border p-2" style={{ borderColor: 'var(--border)', color: 'var(--text)' }}>
              <Menu className="h-4 w-4" />
            </button>
            <button onClick={() => handleNav('landing')}>
              <BrandLogo compact showWordmark={false} />
            </button>
          </div>
          <div className="flex items-center gap-1.5">
            <button onClick={() => setThemeOpen(true)} className="flex items-center gap-1 rounded-xl border px-2 py-1.5 text-xs font-bold" style={{ borderColor: 'var(--border)', color: 'var(--text)' }}>
              <span className="h-3 w-3 rounded-full" style={{ backgroundColor: theme.accent }} />
              <Palette className="h-3.5 w-3.5" />
            </button>
            <button onClick={() => setLangOpen(true)} className="rounded-xl border px-2.5 py-1.5 text-[11px] font-extrabold" style={{ borderColor: 'var(--border)', color: 'var(--accent)' }}>
              {meta.iso}
            </button>
            {!authUser && (
              <button onClick={() => handleNav('auth')} className="btn-liquid rounded-xl px-2.5 py-1.5 text-xs font-extrabold">
                {t.login}
              </button>
            )}
          </div>
        </div>
      </header>

      {/* MOBILE SLIDE DRAWER */}
      {mobileOpen && (
        <div className="fixed inset-0 z-50 flex lg:hidden">
          <div className="absolute inset-0 bg-black/50 backdrop-blur-sm" onClick={() => setMobileOpen(false)} />
          <aside className="liquid-dock animate-slide-in-left relative z-10 flex h-full w-[280px] max-w-[85vw] flex-col p-4">
            <div className="mb-5 flex items-center justify-between">
              <BrandLogo compact />
              <button onClick={() => setMobileOpen(false)} className="rounded-lg border p-1.5" style={{ borderColor: 'var(--border)', color: 'var(--text)' }}>
                <X className="h-4 w-4" />
              </button>
            </div>
            <nav className="flex-1 space-y-1 overflow-y-auto">
              {navItems.map((item) => {
                const Icon = item.icon;
                const active = activeTab === item.id;
                return (
                  <button
                    key={item.id}
                    onClick={() => handleNav(item.id)}
                    className={`flex w-full items-center justify-between rounded-xl px-3.5 py-2.5 text-sm font-semibold leading-normal ${active ? 'nav-tab-active font-extrabold' : ''}`}
                    style={active ? undefined : { color: 'var(--muted)' }}
                  >
                    <span className="flex items-center gap-3"><Icon className="h-4 w-4" /> {item.label}</span>
                    {item.badge !== undefined && item.badge > 0 && (
                      <span className="rounded-full px-1.5 py-0.5 text-[10px] font-extrabold" style={active ? { backgroundColor: 'var(--accent-ink)', color: 'var(--accent)' } : { backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' }}>
                        {item.badge}
                      </span>
                    )}
                  </button>
                );
              })}
            </nav>
            {renderControls(false)}
          </aside>
        </div>
      )}

      {/* MOBILE BOTTOM QUICK DOCK */}
      <nav className="mobile-bottom-dock fixed inset-x-0 bottom-0 z-40 lg:hidden">
        <div className="no-scrollbar flex items-center gap-1 overflow-x-auto px-2 pt-1.5">
          {navItems.slice(0, 6).map((item) => {
            const Icon = item.icon;
            const active = activeTab === item.id;
            return (
              <button
                key={item.id}
                onClick={() => handleNav(item.id)}
                className={`relative flex min-w-[58px] flex-1 flex-col items-center gap-0.5 rounded-xl px-1.5 py-1.5 text-[10px] font-semibold leading-normal ${active ? 'nav-tab-active font-extrabold' : ''}`}
                style={active ? undefined : { color: 'var(--muted)' }}
              >
                <Icon className="h-4 w-4" />
                <span className="max-w-full truncate">{item.label.split('/')[0].trim()}</span>
              </button>
            );
          })}
        </div>
      </nav>

      {/* THEME PICKER MODAL */}
      {themeOpen && (
        <div className="fixed inset-0 z-[70] flex items-center justify-center p-4">
          <div className="absolute inset-0 bg-black/55 backdrop-blur-md" onClick={() => setThemeOpen(false)} />
          <div className="glass-card animate-view-enter relative z-10 max-h-[88dvh] w-full max-w-2xl overflow-y-auto rounded-3xl p-5 sm:p-6">
            <div className="flex items-center justify-between gap-3">
              <h2 className="text-lg font-extrabold" style={{ color: 'var(--text)' }}>{t.chooseTheme} (10)</h2>
              <button onClick={() => setThemeOpen(false)} className="rounded-xl border p-2" style={{ borderColor: 'var(--border)', color: 'var(--text)' }}>
                <X className="h-4 w-4" />
              </button>
            </div>
            <div className="mt-4 grid gap-3 sm:grid-cols-2">
              {THEMES.map((th) => {
                const selected = th.id === theme.id;
                return (
                  <button
                    key={th.id}
                    onClick={() => { setThemeId(th.id); setThemeOpen(false); }}
                    className={`flex items-center justify-between rounded-2xl border p-3.5 text-left ${selected ? 'ring-2' : ''}`}
                    style={{ backgroundColor: th.bg, borderColor: selected ? th.accent : th.border }}
                  >
                    <div>
                      <div className="flex items-center gap-2">
                        <span className="text-sm font-extrabold" style={{ color: th.text }}>{th.name}</span>
                        <span className="rounded-full px-2 py-0.5 text-[9px] font-extrabold uppercase" style={{ backgroundColor: th.accent, color: th.accentInk }}>{th.tag}</span>
                      </div>
                      <div className="mt-2 flex items-center gap-1.5">
                        {[th.bg, th.accent, th.secondary, th.text, th.subtle].map((hex) => (
                          <span key={hex} className="h-4 w-4 rounded-full border border-black/20" style={{ backgroundColor: hex }} />
                        ))}
                      </div>
                    </div>
                    {selected && <span className="flex h-6 w-6 items-center justify-center rounded-full" style={{ backgroundColor: th.accent, color: th.accentInk }}><Check className="h-3.5 w-3.5" /></span>}
                  </button>
                );
              })}
            </div>
          </div>
        </div>
      )}

      {/* LANGUAGE PICKER MODAL */}
      {langOpen && (
        <div className="fixed inset-0 z-[70] flex items-center justify-center p-4">
          <div className="absolute inset-0 bg-black/55 backdrop-blur-md" onClick={() => setLangOpen(false)} />
          <div className="glass-card animate-view-enter relative z-10 w-full max-w-md rounded-3xl p-5">
            <div className="mb-4 flex items-center justify-between">
              <h2 className="text-base font-extrabold" style={{ color: 'var(--text)' }}>{t.selectLanguage} (12)</h2>
              <button onClick={() => setLangOpen(false)} className="rounded-xl border p-1.5" style={{ borderColor: 'var(--border)', color: 'var(--text)' }}>
                <X className="h-4 w-4" />
              </button>
            </div>
            <div className="grid max-h-[60dvh] grid-cols-2 gap-2 overflow-y-auto">
              {LANGUAGES.map((l) => (
                <button
                  key={l.code}
                  onClick={() => { setLang(l.code); setLangOpen(false); }}
                  className="flex items-center justify-between rounded-xl border px-3 py-2.5 text-xs font-semibold"
                  style={
                    lang === l.code
                      ? { backgroundColor: 'var(--accent)', color: 'var(--accent-ink)', borderColor: 'var(--accent)' }
                      : { backgroundColor: 'color-mix(in srgb, var(--text) 6%, transparent)', color: 'var(--text)', borderColor: 'var(--border)' }
                  }
                >
                  <span className="flex items-center gap-2 truncate">
                    <span className="rounded px-1 py-0.5 text-[9px] font-extrabold opacity-80" style={{ backgroundColor: 'rgba(128,128,128,0.18)' }}>{l.iso}</span>
                    <span className="truncate leading-normal">{l.nativeName}</span>
                  </span>
                  {lang === l.code && <Check className="h-3.5 w-3.5 shrink-0" />}
                </button>
              ))}
            </div>
          </div>
        </div>
      )}
    </>
  );
}
