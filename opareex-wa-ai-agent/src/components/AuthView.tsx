import { useMemo, useState, type FormEvent } from 'react';
import {
  ArrowRight,
  Building2,
  Check,
  Eye,
  EyeOff,
  Lock,
  Mail,
  Phone,
  ShieldCheck,
  Sparkles,
  User,
  Zap,
} from 'lucide-react';
import type { AuthUser, StoredAccount } from '../types';
import { useLanguage } from '../data/i18n';
import { BrandLogo } from './BrandLogo';

interface AuthViewProps {
  existingAccounts: StoredAccount[];
  onLoginSuccess: (user: AuthUser) => void;
  onRegisterSuccess: (account: StoredAccount) => void;
  onForgotPassword: () => void;
}

const INDUSTRIES = [
  'Salon & Beauty',
  'Dental & Medical Clinic',
  'Coaching Center',
  'Restaurant & Cafe',
  'Online Shop / E-commerce',
  'Gym & Fitness',
];

function GoogleLogo() {
  return (
    <svg viewBox="0 0 24 24" className="h-4 w-4 shrink-0" aria-hidden="true">
      <path fill="#4285F4" d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z" />
      <path fill="#34A853" d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z" />
      <path fill="#FBBC05" d="M5.84 14.09A6.97 6.97 0 0 1 5.5 12c0-.72.13-1.43.34-2.09V7.07H2.18A10.98 10.98 0 0 0 1 12c0 1.77.42 3.45 1.18 4.93l3.66-2.84z" />
      <path fill="#EA4335" d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.07l3.66 2.84c.87-2.6 3.3-4.53 6.16-4.53z" />
    </svg>
  );
}

function AppleLogo() {
  return (
    <svg viewBox="0 0 24 24" className="h-4 w-4 shrink-0" fill="currentColor" aria-hidden="true">
      <path d="M16.365 1.43c0 1.14-.493 2.27-1.177 3.08-.744.9-1.99 1.57-2.987 1.57-.12 0-.23-.02-.3-.03-.01-.06-.04-.22-.04-.39 0-1.15.572-2.27 1.206-2.98.804-.94 2.142-1.64 3.248-1.68.03.13.05.28.05.43zm4.565 15.71c-.03.07-.463 1.58-1.518 3.12-.945 1.34-1.94 2.71-3.43 2.71-1.517 0-1.9-.88-3.63-.88-1.698 0-2.302.91-3.67.91-1.377 0-2.332-1.26-3.428-2.8-1.287-1.82-2.323-4.63-2.323-7.28 0-4.28 2.797-6.55 5.552-6.55 1.448 0 2.675.95 3.6.95.865 0 2.222-1.01 3.902-1.01.613 0 2.886.06 4.374 2.19-.13.09-2.383 1.37-2.383 4.19 0 3.26 2.854 4.42 2.955 4.45z" />
    </svg>
  );
}

function WhatsAppLogo() {
  return (
    <svg viewBox="0 0 24 24" className="h-4 w-4 shrink-0" aria-hidden="true">
      <path fill="#25D366" d="M12.04 2C6.58 2 2.13 6.45 2.13 11.91c0 1.75.46 3.45 1.32 4.95L2 22l5.25-1.38c1.45.79 3.08 1.21 4.79 1.21 5.46 0 9.91-4.45 9.91-9.91C21.95 6.45 17.5 2 12.04 2z" />
      <path fill="#FFFFFF" d="M17.5 14.37c-.3-.15-1.76-.87-2.03-.97-.27-.1-.47-.15-.67.15-.2.3-.77.97-.94 1.16-.17.2-.35.22-.64.07-.3-.15-1.26-.46-2.39-1.47-.88-.79-1.48-1.76-1.65-2.06-.17-.3-.02-.46.13-.6.13-.13.3-.35.45-.52.15-.17.2-.3.3-.5.1-.2.05-.37-.02-.52-.08-.15-.67-1.61-.92-2.21-.24-.58-.49-.5-.67-.51h-.57c-.2 0-.52.07-.79.37-.27.3-1.04 1.02-1.04 2.48s1.07 2.88 1.21 3.07c.15.2 2.1 3.2 5.08 4.49.71.3 1.26.49 1.69.62.71.23 1.36.2 1.87.12.57-.09 1.76-.72 2.01-1.41.25-.7.25-1.29.17-1.41-.07-.13-.27-.2-.57-.35z" />
    </svg>
  );
}

export function AuthView({
  existingAccounts,
  onLoginSuccess,
  onRegisterSuccess,
  onForgotPassword,
}: AuthViewProps) {
  const { t } = useLanguage();
  const [mode, setMode] = useState<'login' | 'register'>('login');
  const [showPass, setShowPass] = useState(false);
  const [error, setError] = useState('');

  const [loginId, setLoginId] = useState('');
  const [loginPass, setLoginPass] = useState('');
  const [remember, setRemember] = useState(true);

  const [name, setName] = useState('');
  const [businessName, setBusinessName] = useState('');
  const [phone, setPhone] = useState('');
  const [email, setEmail] = useState('');
  const [industry, setIndustry] = useState(INDUSTRIES[0]);
  const [plan, setPlan] = useState<'BD' | 'Global'>('BD');
  const [regPass, setRegPass] = useState('');
  const [acceptTerms, setAcceptTerms] = useState(true);

  const strength = useMemo(() => {
    let score = 0;
    if (regPass.length >= 6) score += 1;
    if (/[A-Z]/.test(regPass) || /[0-9]/.test(regPass)) score += 1;
    if (regPass.length >= 10 || /[^A-Za-z0-9]/.test(regPass)) score += 1;
    return score;
  }, [regPass]);

  const handleSocialLogin = (provider: 'Google' | 'Apple' | 'WhatsApp') => {
    onLoginSuccess({
      id: `usr-${provider.toLowerCase()}-${Date.now()}`,
      name: provider === 'WhatsApp' ? 'Sparkle Owner (WA)' : provider === 'Apple' ? 'Shihab (Apple ID)' : 'Shihab Rahman',
      email: provider === 'Google' ? 'shihab@gmail.com' : provider === 'Apple' ? 'shihab@icloud.com' : 'wa-owner@opareex.app',
      phone: '01711-223344',
      businessName: 'Sparkle Studio & Glow',
      industry: 'Salon & Beauty',
      plan: 'BD',
      createdAt: `${provider} OAuth (Demo)`,
    });
  };

  const handleLogin = (e: FormEvent) => {
    e.preventDefault();
    setError('');
    const q = loginId.trim().toLowerCase();
    if (!q || !loginPass) return setError('Please enter email/phone and password.');
    const found = existingAccounts.find(
      (a) => a.email.toLowerCase() === q || a.phone.replace(/\D/g, '') === q.replace(/\D/g, '')
    );
    if (found && found.password === loginPass) {
      const { password: _, ...safe } = found;
      return onLoginSuccess(safe);
    }
    if (!found && loginPass.length >= 4) {
      return onLoginSuccess({
        id: `usr-${Date.now()}`,
        name: q.includes('@') ? q.split('@')[0] : 'Demo Owner',
        email: q.includes('@') ? q : 'owner@opareex.app',
        phone: q.includes('@') ? '01711-000000' : loginId.trim(),
        businessName: 'Sparkle Studio & Glow',
        industry: 'Salon & Beauty',
        plan: 'BD',
        createdAt: new Date().toLocaleDateString(),
      });
    }
    setError('Invalid credentials. Use Social Login, 1-Click Demo, or Register.');
  };

  const handleRegister = (e: FormEvent) => {
    e.preventDefault();
    setError('');
    if (name.trim().length < 2) return setError('Please enter your full name.');
    if (businessName.trim().length < 2) return setError('Please enter your business name.');
    if (phone.replace(/\D/g, '').length < 8) return setError('Enter a valid WhatsApp number.');
    if (!email.includes('@')) return setError('Enter a valid email address.');
    if (regPass.length < 6) return setError('Password must be at least 6 characters.');
    if (!acceptTerms) return setError('Please accept the demo terms.');

    onRegisterSuccess({
      id: `usr-${Date.now()}`,
      name: name.trim(),
      businessName: businessName.trim(),
      phone: phone.trim(),
      email: email.trim().toLowerCase(),
      industry,
      plan,
      password: regPass,
      createdAt: new Date().toLocaleDateString(),
    });
  };

  return (
    <div className="mx-auto flex min-h-[calc(100dvh-120px)] max-w-6xl items-center px-3.5 py-6 sm:px-6 sm:py-10">
      <div className="grid w-full items-stretch gap-6 lg:grid-cols-12">
        <div className="glass-card hidden flex-col justify-between rounded-3xl p-8 lg:col-span-5 lg:flex">
          <div>
            <BrandLogo />
            <div
              className="mt-8 inline-flex items-center gap-2 rounded-full border px-3 py-1 text-[11px] font-bold"
              style={{ borderColor: 'var(--accent)', color: 'var(--accent)', backgroundColor: 'color-mix(in srgb, var(--accent) 12%, transparent)' }}
            >
              <Sparkles className="h-3.5 w-3.5" /> Google • Apple • WhatsApp
            </div>
            <h2 className="mt-4 text-3xl font-extrabold leading-tight" style={{ color: 'var(--text)' }}>
              One workspace for <span className="text-aurora">every chat, AI model, booking & order.</span>
            </h2>
            <p className="mt-3 text-sm leading-relaxed" style={{ color: 'var(--muted)' }}>
              Connect OpenAI, Gemini, Claude, DeepSeek, Groq or your custom LLM endpoint and automate
              WhatsApp 24/7 in 12 languages.
            </p>
          </div>
          <div className="mt-8 space-y-2.5">
            {['Instant OAuth demo login (Google / Apple / WhatsApp)', '12 full-page languages incl. বাংলা & العربية RTL', '10 liquid-glass themes (Dark & Light)'].map((x) => (
              <div key={x} className="flex items-center gap-2.5 rounded-xl border px-3.5 py-2.5 text-xs font-medium" style={{ borderColor: 'var(--border)', color: 'var(--muted)' }}>
                <Check className="h-4 w-4 shrink-0" style={{ color: 'var(--accent)' }} />
                <span>{x}</span>
              </div>
            ))}
          </div>
          <p className="mt-6 flex items-center gap-2 text-[11px]" style={{ color: 'var(--subtle)' }}>
            <ShieldCheck className="h-4 w-4" style={{ color: 'var(--accent)' }} /> Demo local auth — Supabase & OAuth ready.
          </p>
        </div>

        <div className="holo-border lg:col-span-7">
          <div className="holo-inner h-full p-5 sm:p-8">
            <div className="relative grid grid-cols-2 rounded-2xl border p-1" style={{ borderColor: 'var(--border)', backgroundColor: 'color-mix(in srgb, var(--bg) 55%, transparent)' }}>
              <div
                className="absolute bottom-1 top-1 w-[calc(50%-4px)] rounded-xl transition-transform duration-300"
                style={{
                  backgroundColor: 'var(--accent)',
                  transform: mode === 'login' ? 'translateX(0)' : 'translateX(calc(100% + 4px))',
                  transitionTimingFunction: 'cubic-bezier(0.22, 1, 0.36, 1)',
                }}
              />
              <button
                type="button"
                onClick={() => { setMode('login'); setError(''); }}
                className="relative z-10 rounded-xl py-2.5 text-sm font-extrabold"
                style={{ color: mode === 'login' ? 'var(--accent-ink)' : 'var(--muted)' }}
              >
                {t.login}
              </button>
              <button
                type="button"
                onClick={() => { setMode('register'); setError(''); }}
                className="relative z-10 rounded-xl py-2.5 text-sm font-extrabold"
                style={{ color: mode === 'register' ? 'var(--accent-ink)' : 'var(--muted)' }}
              >
                {t.register}
              </button>
            </div>

            <div className="mt-5">
              <h1 className="text-2xl font-extrabold" style={{ color: 'var(--text)' }}>
                {mode === 'login' ? t.authWelcomeBack : t.authCreateAccount}
              </h1>
              <p className="mt-1 text-xs sm:text-sm" style={{ color: 'var(--muted)' }}>
                {mode === 'login' ? t.authSubtitleLogin : t.authSubtitleReg}
              </p>
            </div>

            {/* REAL CRISP SVG SOCIAL LOGIN BUTTONS: GOOGLE, APPLE, WHATSAPP */}
            <div className="mt-5 grid grid-cols-3 gap-2.5">
              <button
                type="button"
                onClick={() => handleSocialLogin('Google')}
                className="btn-glass-pro flex items-center justify-center gap-2 rounded-xl py-2.5 text-xs font-bold"
                style={{ color: 'var(--text)' }}
              >
                <GoogleLogo />
                <span>{t.continueWithGoogle}</span>
              </button>
              <button
                type="button"
                onClick={() => handleSocialLogin('Apple')}
                className="btn-glass-pro flex items-center justify-center gap-2 rounded-xl py-2.5 text-xs font-bold"
                style={{ color: 'var(--text)' }}
              >
                <AppleLogo />
                <span>{t.continueWithApple}</span>
              </button>
              <button
                type="button"
                onClick={() => handleSocialLogin('WhatsApp')}
                className="btn-glass-pro flex items-center justify-center gap-2 rounded-xl py-2.5 text-xs font-bold"
                style={{ color: 'var(--text)' }}
              >
                <WhatsAppLogo />
                <span>{t.continueWithWhatsApp}</span>
              </button>
            </div>

            <div className="my-4 flex items-center gap-3 text-[11px] uppercase tracking-wider" style={{ color: 'var(--subtle)' }}>
              <span className="h-px flex-1" style={{ backgroundColor: 'var(--border)' }} />
              <span>{t.orEmail}</span>
              <span className="h-px flex-1" style={{ backgroundColor: 'var(--border)' }} />
            </div>

            {error && (
              <div className="mb-3 rounded-xl border border-rose-500/40 bg-rose-500/12 px-3 py-2 text-xs font-medium text-rose-500">
                {error}
              </div>
            )}

            {mode === 'login' ? (
              <form onSubmit={handleLogin} className="space-y-3.5">
                <div>
                  <label className="mb-1 block text-xs font-semibold" style={{ color: 'var(--muted)' }}>{t.emailOrPhone}</label>
                  <div className="relative">
                    <Mail className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2" style={{ color: 'var(--subtle)' }} />
                    <input value={loginId} onChange={(e) => setLoginId(e.target.value)} placeholder="owner@sparkle.com or 017XX-XXXXXX" className="w-full rounded-xl border py-2.5 pl-9 pr-3 text-sm outline-none" />
                  </div>
                </div>
                <div>
                  <label className="mb-1 block text-xs font-semibold" style={{ color: 'var(--muted)' }}>{t.password}</label>
                  <div className="relative">
                    <Lock className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2" style={{ color: 'var(--subtle)' }} />
                    <input type={showPass ? 'text' : 'password'} value={loginPass} onChange={(e) => setLoginPass(e.target.value)} placeholder="••••••••" className="w-full rounded-xl border py-2.5 pl-9 pr-10 text-sm outline-none" />
                    <button type="button" onClick={() => setShowPass((v) => !v)} className="absolute right-3 top-1/2 -translate-y-1/2" style={{ color: 'var(--subtle)' }}>
                      {showPass ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
                    </button>
                  </div>
                </div>
                <div className="flex items-center justify-between text-xs">
                  <label className="inline-flex cursor-pointer items-center gap-2" style={{ color: 'var(--muted)' }}>
                    <input type="checkbox" checked={remember} onChange={(e) => setRemember(e.target.checked)} className="h-4 w-4 rounded accent-[#C7FF2E]" />
                    {t.rememberMe}
                  </label>
                  <button type="button" onClick={onForgotPassword} className="font-semibold hover:underline" style={{ color: 'var(--accent)' }}>
                    {t.forgotPassword}
                  </button>
                </div>
                <button type="submit" className="btn-liquid flex w-full items-center justify-center gap-2 rounded-xl py-3 text-sm font-extrabold">
                  {t.signInBtn} <ArrowRight className="h-4 w-4" />
                </button>
                <button type="button" onClick={() => handleSocialLogin('Google')} className="btn-glass-pro flex w-full items-center justify-center gap-2 rounded-xl py-2.5 text-xs font-bold">
                  <Zap className="h-4 w-4" style={{ color: 'var(--accent)' }} /> {t.demoLoginBtn}
                </button>
              </form>
            ) : (
              <form onSubmit={handleRegister} className="space-y-3">
                <div className="grid gap-3 sm:grid-cols-2">
                  <div className="relative">
                    <User className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2" style={{ color: 'var(--subtle)' }} />
                    <input value={name} onChange={(e) => setName(e.target.value)} placeholder={t.fullName} className="w-full rounded-xl border py-2.5 pl-9 pr-3 text-sm outline-none" />
                  </div>
                  <div className="relative">
                    <Building2 className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2" style={{ color: 'var(--subtle)' }} />
                    <input value={businessName} onChange={(e) => setBusinessName(e.target.value)} placeholder={t.businessName} className="w-full rounded-xl border py-2.5 pl-9 pr-3 text-sm outline-none" />
                  </div>
                  <div className="relative">
                    <Phone className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2" style={{ color: 'var(--subtle)' }} />
                    <input value={phone} onChange={(e) => setPhone(e.target.value)} placeholder={t.whatsappNumber} className="w-full rounded-xl border py-2.5 pl-9 pr-3 text-sm outline-none" />
                  </div>
                  <select value={industry} onChange={(e) => setIndustry(e.target.value)} className="w-full rounded-xl border px-3 py-2.5 text-sm outline-none">
                    {INDUSTRIES.map((i) => <option key={i}>{i}</option>)}
                  </select>
                </div>
                <div className="relative">
                  <Mail className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2" style={{ color: 'var(--subtle)' }} />
                  <input type="email" value={email} onChange={(e) => setEmail(e.target.value)} placeholder="you@business.com" className="w-full rounded-xl border py-2.5 pl-9 pr-3 text-sm outline-none" />
                </div>
                <div className="relative">
                  <Lock className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2" style={{ color: 'var(--subtle)' }} />
                  <input type={showPass ? 'text' : 'password'} value={regPass} onChange={(e) => setRegPass(e.target.value)} placeholder={t.password} className="w-full rounded-xl border py-2.5 pl-9 pr-10 text-sm outline-none" />
                  <button type="button" onClick={() => setShowPass((v) => !v)} className="absolute right-3 top-1/2 -translate-y-1/2" style={{ color: 'var(--subtle)' }}>
                    {showPass ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
                  </button>
                </div>
                <div className="flex items-center gap-1.5">
                  {[1, 2, 3].map((l) => (
                    <div key={l} className="h-1.5 flex-1 rounded-full" style={{ backgroundColor: strength >= l ? 'var(--accent)' : 'var(--border)' }} />
                  ))}
                </div>
                <div className="grid grid-cols-2 gap-2">
                  <button type="button" onClick={() => setPlan('BD')} className="rounded-xl border p-2 text-left text-xs font-bold" style={{ borderColor: plan === 'BD' ? 'var(--accent)' : 'var(--border)', color: 'var(--text)' }}>
                    BD Plan • ৳9,999 + ৳1,499/mo
                  </button>
                  <button type="button" onClick={() => setPlan('Global')} className="rounded-xl border p-2 text-left text-xs font-bold" style={{ borderColor: plan === 'Global' ? 'var(--accent)' : 'var(--border)', color: 'var(--text)' }}>
                    Global • $29/mo
                  </button>
                </div>
                <label className="flex cursor-pointer items-center gap-2 text-[11px]" style={{ color: 'var(--muted)' }}>
                  <input type="checkbox" checked={acceptTerms} onChange={(e) => setAcceptTerms(e.target.checked)} className="h-4 w-4 rounded accent-[#C7FF2E]" />
                  Demo workspace — local browser storage only.
                </label>
                <button type="submit" className="btn-liquid flex w-full items-center justify-center gap-2 rounded-xl py-3 text-sm font-extrabold">
                  {t.createAccountBtn} <ArrowRight className="h-4 w-4" />
                </button>
              </form>
            )}
          </div>
        </div>
      </div>
    </div>
  );
}
