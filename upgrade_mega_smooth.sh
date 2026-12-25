set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/7 Updating index.html (viewport safe-area + smooth fonts)..."
cat << 'OPX_EOF' > index.html
<!doctype html>
<html lang="en" class="dark">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover" />
    <meta name="theme-color" content="#0A0A0A" />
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

echo "2/7 Updating src/types.ts with auth types..."
cat << 'OPX_EOF' > src/types.ts
export type ViewTab =
  | 'landing'
  | 'dashboard'
  | 'inbox'
  | 'booking'
  | 'orders'
  | 'agent'
  | 'website'
  | 'reports'
  | 'auth';

export type ChannelType = 'WhatsApp' | 'Instagram' | 'Website';
export type DetectedLanguage = 'bn' | 'banglish' | 'en';
export type ChatMode = 'ai' | 'human';

export type BookingStatus = 'Pending' | 'Confirmed' | 'Done' | 'Cancelled' | 'No-show';
export type OrderStatus = 'New' | 'Confirmed' | 'Preparing' | 'Delivered';
export type PaidStatus = 'Unpaid' | 'Advance Paid' | 'Paid';

export type MessageType =
  | 'confirmation'
  | 'reminder_1d'
  | 'reminder_2h'
  | 'due_reminder'
  | 'review_request'
  | 'order_confirm';

export interface AuthUser {
  id: string;
  name: string;
  email: string;
  phone: string;
  businessName: string;
  industry: string;
  plan: 'BD' | 'Global';
  createdAt: string;
}

export interface StoredAccount extends AuthUser {
  password: string;
}

export interface ServiceItem {
  id: string;
  name: string;
  price: number;
  durationMin: number;
  category: string;
  description: string;
  staffIds: string[];
}

export interface StaffMember {
  id: string;
  name: string;
  role: string;
  availableDays: string;
}

export interface BusinessConfig {
  name: string;
  tagline: string;
  industry: string;
  area: string;
  address: string;
  hours: string;
  bkashNumber: string;
  nagadNumber: string;
  paymentLinkBase: string;
  reviewLink: string;
  advancePercent: number;
  aiMonthlyLimit: number;
  welcomeMessage: string;
  welcomeButtons: string[];
}

export interface EscalationRules {
  complaintToHuman: boolean;
  medicalToHuman: boolean;
  paymentDisputeToHuman: boolean;
  unsureMediaToHuman: boolean;
}

export interface Booking {
  id: string;
  customerName: string;
  phone: string;
  serviceId: string;
  serviceName: string;
  staffName: string;
  price: number;
  durationMin: number;
  advanceAmount: number;
  advancePaid: boolean;
  dateKey: string;
  dateLabel: string;
  time: string;
  status: BookingStatus;
  createdAt: string;
}

export interface OrderItem {
  id: string;
  orderNumber: string;
  customerName: string;
  phone: string;
  itemName: string;
  variant: string;
  qty: number;
  totalAmount: number;
  advanceAmount: number;
  address: string;
  paidStatus: PaidStatus;
  orderStatus: OrderStatus;
  paymentMethod: 'bKash' | 'Nagad';
  paymentLink: string;
  createdAt: string;
  source: 'WhatsApp AI' | 'QR Menu' | 'Manual';
}

export interface DueItem {
  id: string;
  bookingId?: string;
  customerName: string;
  phone: string;
  serviceName: string;
  amount: number;
  daysOverdue: number;
  lastRemindedAt?: string;
}

export interface QueuedMessage {
  id: string;
  bookingId?: string;
  orderId?: string;
  dueId?: string;
  type: MessageType;
  customerName: string;
  phone: string;
  scheduledFor: string;
  status: 'Queued' | 'Sent';
  body: string;
  createdAt: string;
  sentAt?: string;
}

export interface ChatActionButton {
  label: string;
  kind: 'slot' | 'confirm_order' | 'menu' | 'handoff';
  payload: {
    serviceId?: string;
    dateKey?: string;
    dateLabel?: string;
    time?: string;
    itemName?: string;
    variant?: string;
    price?: number;
    address?: string;
    text?: string;
  };
}

export interface ChatMessage {
  id: string;
  sender: 'customer' | 'ai' | 'human';
  text: string;
  time: string;
  attachmentType?: 'voice' | 'photo';
  attachmentLabel?: string;
  language?: DetectedLanguage;
  buttons?: ChatActionButton[];
}

export interface Conversation {
  id: string;
  customerName: string;
  phone: string;
  channel: ChannelType;
  mode: ChatMode;
  language: DetectedLanguage;
  tags: string[];
  notes: string;
  unreadCount: number;
  needsAttention: boolean;
  handoffSummary?: string;
  lastMessageTime: string;
  messages: ChatMessage[];
}

export interface MenuItem {
  id: string;
  name: string;
  category: 'Skincare' | 'Hair Care' | 'Cafe Combo';
  variant: string;
  price: number;
  desc: string;
}

export interface ToastItem {
  id: string;
  title: string;
  description?: string;
  variant: 'success' | 'info' | 'warning' | 'error';
}

export interface AppDataSnapshot {
  business: BusinessConfig;
  rules: EscalationRules;
  services: ServiceItem[];
  staff: StaffMember[];
  bookings: Booking[];
  orders: OrderItem[];
  pastDues: DueItem[];
  queuedMessages: QueuedMessage[];
  conversations: Conversation[];
  aiRepliesUsed: number;
  followUpsSent: number;
}
OPX_EOF

echo "3/7 Creating 12-language i18n engine (src/data/i18n.tsx)..."
cat << 'OPX_EOF' > src/data/i18n.tsx
import { createContext, useContext, useEffect, useState, type ReactNode } from 'react';

export type LanguageCode =
  | 'en'
  | 'bn'
  | 'banglish'
  | 'hi'
  | 'ar'
  | 'es'
  | 'fr'
  | 'de'
  | 'pt'
  | 'zh'
  | 'ja'
  | 'ur';

export interface LanguageMeta {
  code: LanguageCode;
  label: string;
  nativeName: string;
  flag: string;
  dir: 'ltr' | 'rtl';
}

export const LANGUAGES: LanguageMeta[] = [
  { code: 'en', label: 'English', nativeName: 'English', flag: '🇬🇧', dir: 'ltr' },
  { code: 'bn', label: 'Bangla', nativeName: 'বাংলা', flag: '🇧🇩', dir: 'ltr' },
  { code: 'banglish', label: 'Banglish', nativeName: 'Banglish', flag: '🇧🇩', dir: 'ltr' },
  { code: 'hi', label: 'Hindi', nativeName: 'हिन्दी', flag: '🇮🇳', dir: 'ltr' },
  { code: 'ar', label: 'Arabic', nativeName: 'العربية', flag: '🇸🇦', dir: 'rtl' },
  { code: 'ur', label: 'Urdu', nativeName: 'اردو', flag: '🇵🇰', dir: 'rtl' },
  { code: 'es', label: 'Spanish', nativeName: 'Español', flag: '🇪🇸', dir: 'ltr' },
  { code: 'fr', label: 'French', nativeName: 'Français', flag: '🇫🇷', dir: 'ltr' },
  { code: 'de', label: 'German', nativeName: 'Deutsch', flag: '🇩🇪', dir: 'ltr' },
  { code: 'pt', label: 'Portuguese', nativeName: 'Português', flag: '🇧🇷', dir: 'ltr' },
  { code: 'zh', label: 'Chinese', nativeName: '中文', flag: '🇨🇳', dir: 'ltr' },
  { code: 'ja', label: 'Japanese', nativeName: '日本語', flag: '🇯🇵', dir: 'ltr' },
];

export interface TranslationDict {
  navOverview: string;
  navDashboard: string;
  navInbox: string;
  navBooking: string;
  navOrders: string;
  navAgent: string;
  navWebsite: string;
  navReports: string;
  login: string;
  register: string;
  logout: string;
  reset: string;
  heroBadge: string;
  heroTitleStart: string;
  heroTitleHighlight: string;
  heroDesc: string;
  ctaDemo: string;
  ctaDashboard: string;
  ctaTestAI: string;
  featuresLabel: string;
  featuresHeading: string;
  industriesLabel: string;
  industriesHeading: string;
  pricingLabel: string;
  pricingHeading: string;
  pricingSub: string;
  faqHeading: string;
  authWelcomeBack: string;
  authCreateAccount: string;
  authSubtitleLogin: string;
  authSubtitleReg: string;
  emailOrPhone: string;
  password: string;
  fullName: string;
  businessName: string;
  whatsappNumber: string;
  industry: string;
  signInBtn: string;
  createAccountBtn: string;
  demoLoginBtn: string;
  rememberMe: string;
  forgotPassword: string;
  choosePlan: string;
  haveAccount: string;
  noAccount: string;
}

const EN: TranslationDict = {
  navOverview: 'Overview',
  navDashboard: 'Dashboard',
  navInbox: 'Inbox/CRM',
  navBooking: 'Booking',
  navOrders: 'Orders',
  navAgent: 'AI Setup',
  navWebsite: 'Web/QR',
  navReports: 'Reports',
  login: 'Login',
  register: 'Register',
  logout: 'Logout',
  reset: 'Reset',
  heroBadge: 'Opareex • Next-Gen WhatsApp AI Platform',
  heroTitleStart: 'Your AI employee on WhatsApp.',
  heroTitleHighlight: 'Booking, order, reminder — automatic, 24/7.',
  heroDesc:
    'Built for salons, clinics, coaching centers, restaurants & online shops. Understands Bangla, Banglish & English, collects bKash/Nagad advances, never invents prices, and hands sensitive chats to your team.',
  ctaDemo: 'Free Demo First',
  ctaDashboard: 'Explore Dashboard',
  ctaTestAI: 'Test AI Chat Live →',
  featuresLabel: 'Platform Capabilities',
  featuresHeading: 'Everything a modern front-desk employee handles — 24/7',
  industriesLabel: 'Built For Local Businesses',
  industriesHeading: 'Ready modules for 6 high-volume industries',
  pricingLabel: 'Pricing',
  pricingHeading: 'Done-for-you setup. No hidden per-message fee.',
  pricingSub: 'Start with a free live demo. Official Meta charges are billed directly by Meta.',
  faqHeading: 'Frequently asked questions',
  authWelcomeBack: 'Welcome back',
  authCreateAccount: 'Create your workspace',
  authSubtitleLogin: 'Sign in to manage bookings, AI replies, orders & dues.',
  authSubtitleReg: 'Launch your 24/7 WhatsApp AI employee in minutes.',
  emailOrPhone: 'Email or WhatsApp number',
  password: 'Password',
  fullName: 'Full name',
  businessName: 'Business name',
  whatsappNumber: 'WhatsApp number',
  industry: 'Industry',
  signInBtn: 'Sign In',
  createAccountBtn: 'Create Free Account',
  demoLoginBtn: '1-Click Demo Login',
  rememberMe: 'Remember me',
  forgotPassword: 'Forgot password?',
  choosePlan: 'Preferred Plan',
  haveAccount: 'Already have an account?',
  noAccount: 'New to Opareex?',
};

const TRANSLATIONS: Record<LanguageCode, TranslationDict> = {
  en: EN,
  bn: {
    ...EN,
    navOverview: 'হোম',
    navDashboard: 'ড্যাশবোর্ড',
    navInbox: 'ইনবক্স/CRM',
    navBooking: 'বুকিং',
    navOrders: 'অর্ডার',
    navAgent: 'AI সেটআপ',
    navWebsite: 'ওয়েব/QR',
    navReports: 'রিপোর্ট',
    login: 'লগইন',
    register: 'রেজিস্টার',
    logout: 'লগআউট',
    reset: 'রিসেট',
    heroBadge: 'Opareex • নেক্সট-জেন WhatsApp AI প্ল্যাটফর্ম',
    heroTitleStart: 'WhatsApp-এ আপনার AI কর্মী।',
    heroTitleHighlight: 'বুকিং, অর্ডার, রিমাইন্ডার — অটোমেটিক, ২৪/৭।',
    heroDesc:
      'সেলুন, ক্লিনিক, কোচিং, রেস্টুরেন্ট ও অনলাইন শপের জন্য তৈরি। বাংলা, বাংলিশ ও ইংরেজি বোঝে, bKash/Nagad অ্যাডভান্স নেয় এবং জরুরি চ্যাট টিমের কাছে পাঠায়।',
    ctaDemo: 'আগে ফ্রি ডেমো',
    ctaDashboard: 'ড্যাশবোর্ড দেখুন',
    ctaTestAI: 'লাইভ AI চ্যাট টেস্ট →',
    featuresLabel: 'প্ল্যাটফর্ম ফিচার',
    featuresHeading: 'আধুনিক ফ্রন্ট-ডেস্ক কর্মীর সব কাজ — ২৪ ঘণ্টা',
    industriesLabel: 'লোকাল ব্যবসার জন্য',
    industriesHeading: '৬টি জনপ্রিয় ব্যবসার জন্য রেডি মডিউল',
    pricingLabel: 'প্রাইসিং',
    pricingHeading: 'ডান-ফর-ইউ সেটআপ। কোনো লুকানো চার্জ নেই।',
    pricingSub: 'আগে ফ্রি লাইভ ডেমো দেখুন। Meta WhatsApp চার্জ আলাদাভাবে Meta নেবে।',
    faqHeading: 'সচরাচর জিজ্ঞাসিত প্রশ্ন',
    authWelcomeBack: 'আবার স্বাগতম',
    authCreateAccount: 'নতুন অ্যাকাউন্ট খুলুন',
    authSubtitleLogin: 'বুকিং, AI চ্যাট, অর্ডার ও বকেয়া দেখতে লগইন করুন।',
    authSubtitleReg: 'কয়েক মিনিটেই আপনার ২৪/৭ WhatsApp AI কর্মী চালু করুন।',
    emailOrPhone: 'ইমেইল অথবা WhatsApp নম্বর',
    password: 'পাসওয়ার্ড',
    fullName: 'পূর্ণ নাম',
    businessName: 'ব্যবসার নাম',
    whatsappNumber: 'WhatsApp নম্বর',
    industry: 'ব্যবসার ধরন',
    signInBtn: 'সাইন ইন করুন',
    createAccountBtn: 'ফ্রি অ্যাকাউন্ট খুলুন',
    demoLoginBtn: '১-ক্লিক ডেমো লগইন',
    rememberMe: 'মনে রাখুন',
    forgotPassword: 'পাসওয়ার্ড ভুলে গেছেন?',
    choosePlan: 'পছন্দের প্ল্যান',
    haveAccount: 'আগে থেকেই অ্যাকাউন্ট আছে?',
    noAccount: 'এখানে নতুন?',
  },
  banglish: {
    ...EN,
    navOverview: 'Home',
    navDashboard: 'Dashboard',
    navInbox: 'Inbox/CRM',
    navBooking: 'Booking',
    navOrders: 'Orders',
    navAgent: 'AI Setup',
    navWebsite: 'Web/QR',
    navReports: 'Reports',
    login: 'Login',
    register: 'Register',
    logout: 'Logout',
    reset: 'Reset',
    heroBadge: 'Opareex • Next-Gen WhatsApp AI Platform',
    heroTitleStart: 'WhatsApp e apnar AI employee.',
    heroTitleHighlight: 'Booking, order, reminder — sob automatic, 24/7.',
    heroDesc:
      'Salon, clinic, coaching, restaurant ar online shop er jonno toiri. Bangla, Banglish o English bujhe, bKash/Nagad advance ney, ar dorkari chat human team e pathay.',
    ctaDemo: 'Age Free Demo',
    ctaDashboard: 'Dashboard Dekhun',
    ctaTestAI: 'Live AI Test Korun →',
    featuresLabel: 'Features',
    featuresHeading: 'Ekta front-desk employee er sob kaj — 24/7 auto',
    industriesLabel: 'Local Business',
    industriesHeading: '6 ti popular industry er ready module',
    pricingLabel: 'Pricing',
    pricingHeading: 'Done-for-you setup. Per-message hidden charge nai.',
    pricingSub: 'Age free demo dekhun. Meta WhatsApp charge alada.',
    faqHeading: 'Common proshno o uttor',
    authWelcomeBack: 'Welcome back!',
    authCreateAccount: 'Notun account khulun',
    authSubtitleLogin: 'Booking, AI reply, order o due dekhte login korun.',
    authSubtitleReg: 'Koyek minute ei apnar 24/7 WhatsApp AI chalu korun.',
    signInBtn: 'Login Korun',
    createAccountBtn: 'Free Account Khulun',
    demoLoginBtn: '1-Click Demo Login',
    rememberMe: 'Mone rakhun',
    forgotPassword: 'Password bhule gechen?',
    haveAccount: 'Account age thekei ache?',
    noAccount: 'Opareex e notun?',
  },
  hi: {
    ...EN,
    navOverview: 'होम',
    navDashboard: 'डैशबोर्ड',
    navInbox: 'इनबॉक्स',
    navBooking: 'बुकिंग',
    navOrders: 'ऑर्डर',
    navAgent: 'AI सेटअप',
    navWebsite: 'वेब/QR',
    navReports: 'रिपोर्ट',
    login: 'लॉगिन',
    register: 'रजिस्टर',
    logout: 'लॉगआउट',
    heroTitleStart: 'WhatsApp पर आपका AI कर्मचारी।',
    heroTitleHighlight: 'बुकिंग, ऑर्डर, रिमाइंडर — ऑटोमैटिक, 24/7।',
    ctaDemo: 'पहले फ्री डेमो',
    ctaDashboard: 'डैशबोर्ड देखें',
    authWelcomeBack: 'वापसी पर स्वागत है',
    authCreateAccount: 'अपना अकाउंट बनाएं',
    signInBtn: 'साइन इन',
    createAccountBtn: 'फ्री अकाउंट बनाएं',
    demoLoginBtn: '1-क्लिक डेमो लॉगिन',
  },
  ar: {
    ...EN,
    navOverview: 'الرئيسية',
    navDashboard: 'لوحة التحكم',
    navInbox: 'المحادثات',
    navBooking: 'الحجوزات',
    navOrders: 'الطلبات',
    navAgent: 'إعداد AI',
    navWebsite: 'موقع/QR',
    navReports: 'التقارير',
    login: 'دخول',
    register: 'تسجيل',
    logout: 'خروج',
    reset: 'إعادة ضبط',
    heroTitleStart: 'موظفك الذكي على واتساب.',
    heroTitleHighlight: 'حجز، طلب، تذكير — تلقائي 24/7.',
    ctaDemo: 'تجربة مجانية أولاً',
    ctaDashboard: 'استكشف اللوحة',
    faqHeading: 'الأسئلة الشائعة',
    authWelcomeBack: 'مرحباً بعودتك',
    authCreateAccount: 'أنشئ حسابك الجديد',
    signInBtn: 'تسجيل الدخول',
    createAccountBtn: 'إنشاء حساب مجاني',
    demoLoginBtn: 'دخول تجريبي بنقرة واحدة',
  },
  ur: {
    ...EN,
    navOverview: 'ہوم',
    navDashboard: 'ڈیش بورڈ',
    navInbox: 'انباکس',
    navBooking: 'بکنگ',
    navOrders: 'آرڈر',
    navAgent: 'AI سیٹ اپ',
    navWebsite: 'ویب/QR',
    navReports: 'رپورٹس',
    login: 'لاگ ان',
    register: 'رجسٹر',
    logout: 'لاگ آؤٹ',
    heroTitleStart: 'WhatsApp پر آپ کا AI ملازم۔',
    heroTitleHighlight: 'بکنگ، آرڈر، ریمائنڈر — خودکار، 24/7۔',
    ctaDemo: 'پہلے فری ڈیمو',
    authWelcomeBack: 'خوش آمدید',
    authCreateAccount: 'اپنا اکاؤنٹ بنائیں',
    signInBtn: 'سائن ان',
    createAccountBtn: 'مفت اکاؤنٹ بنائیں',
    demoLoginBtn: '1-کلک ڈیمو لاگ ان',
  },
  es: {
    ...EN,
    navOverview: 'Inicio',
    navDashboard: 'Panel',
    navInbox: 'Bandeja',
    navBooking: 'Reservas',
    navOrders: 'Pedidos',
    navAgent: 'Config IA',
    navWebsite: 'Web/QR',
    navReports: 'Informes',
    login: 'Entrar',
    register: 'Registro',
    logout: 'Salir',
    heroTitleStart: 'Tu empleado IA en WhatsApp.',
    heroTitleHighlight: 'Reservas, pedidos y recordatorios — 24/7.',
    ctaDemo: 'Demo gratis primero',
    ctaDashboard: 'Ver panel',
    authWelcomeBack: 'Bienvenido de nuevo',
    authCreateAccount: 'Crea tu espacio',
    signInBtn: 'Iniciar sesión',
    createAccountBtn: 'Crear cuenta gratis',
    demoLoginBtn: 'Acceso Demo 1-Clic',
  },
  fr: {
    ...EN,
    navOverview: 'Accueil',
    navDashboard: 'Tableau',
    navInbox: 'Inbox/CRM',
    navBooking: 'Réserver',
    navOrders: 'Commandes',
    navAgent: 'Config IA',
    navWebsite: 'Web/QR',
    navReports: 'Rapports',
    login: 'Connexion',
    register: 'Inscription',
    logout: 'Déconnexion',
    heroTitleStart: 'Votre employé IA sur WhatsApp.',
    heroTitleHighlight: 'Réservation, commande, rappel — 24/7.',
    ctaDemo: 'Démo gratuite',
    ctaDashboard: 'Voir le tableau',
    authWelcomeBack: 'Bon retour',
    authCreateAccount: 'Créer votre espace',
    signInBtn: 'Se connecter',
    createAccountBtn: 'Créer un compte',
    demoLoginBtn: 'Connexion Démo 1-Clic',
  },
  de: {
    ...EN,
    navOverview: 'Start',
    navDashboard: 'Dashboard',
    navInbox: 'Posteingang',
    navBooking: 'Buchung',
    navOrders: 'Bestellung',
    navAgent: 'KI-Setup',
    navWebsite: 'Web/QR',
    navReports: 'Berichte',
    login: 'Anmelden',
    register: 'Registrieren',
    logout: 'Abmelden',
    heroTitleStart: 'Dein KI-Mitarbeiter auf WhatsApp.',
    heroTitleHighlight: 'Buchung, Bestellung, Erinnerung — 24/7.',
    ctaDemo: 'Kostenlose Demo',
    authWelcomeBack: 'Willkommen zurück',
    authCreateAccount: 'Konto erstellen',
    signInBtn: 'Anmelden',
    createAccountBtn: 'Kostenlos starten',
    demoLoginBtn: '1-Klick Demo-Login',
  },
  pt: {
    ...EN,
    navOverview: 'Início',
    navDashboard: 'Painel',
    navInbox: 'Inbox/CRM',
    navBooking: 'Agenda',
    navOrders: 'Pedidos',
    navAgent: 'Config IA',
    navWebsite: 'Web/QR',
    navReports: 'Relatórios',
    login: 'Entrar',
    register: 'Criar',
    logout: 'Sair',
    heroTitleStart: 'Seu funcionário IA no WhatsApp.',
    heroTitleHighlight: 'Agendamento, pedido e lembrete — 24/7.',
    ctaDemo: 'Demo grátis primeiro',
    authWelcomeBack: 'Bem-vindo de volta',
    authCreateAccount: 'Crie sua conta',
    signInBtn: 'Entrar',
    createAccountBtn: 'Criar conta grátis',
    demoLoginBtn: 'Login Demo 1-Clique',
  },
  zh: {
    ...EN,
    navOverview: '首页',
    navDashboard: '仪表盘',
    navInbox: '收件箱',
    navBooking: '预约',
    navOrders: '订单',
    navAgent: 'AI设置',
    navWebsite: '网页/QR',
    navReports: '报表',
    login: '登录',
    register: '注册',
    logout: '退出',
    heroTitleStart: 'WhatsApp 上的 AI 员工。',
    heroTitleHighlight: '预约、订单、提醒 — 24/7 全自动。',
    ctaDemo: '免费体验演示',
    authWelcomeBack: '欢迎回来',
    authCreateAccount: '创建您的工作区',
    signInBtn: '登录',
    createAccountBtn: '免费注册',
    demoLoginBtn: '一键演示登录',
  },
  ja: {
    ...EN,
    navOverview: 'ホーム',
    navDashboard: 'ダッシュ',
    navInbox: '受信箱',
    navBooking: '予約',
    navOrders: '注文',
    navAgent: 'AI設定',
    navWebsite: 'Web/QR',
    navReports: 'レポート',
    login: 'ログイン',
    register: '登録',
    logout: 'ログアウト',
    heroTitleStart: 'WhatsApp の AI スタッフ。',
    heroTitleHighlight: '予約・注文・リマインド — 24時間自動。',
    ctaDemo: 'まずは無料デモ',
    authWelcomeBack: 'おかえりなさい',
    authCreateAccount: 'アカウント作成',
    signInBtn: 'ログイン',
    createAccountBtn: '無料で登録',
    demoLoginBtn: 'ワンクリックデモ',
  },
};

const STORAGE_LANG = 'opareex_lang_v1';

interface LanguageContextValue {
  lang: LanguageCode;
  meta: LanguageMeta;
  t: TranslationDict;
  setLang: (code: LanguageCode) => void;
}

const LanguageContext = createContext<LanguageContextValue>({
  lang: 'en',
  meta: LANGUAGES[0],
  t: EN,
  setLang: () => undefined,
});

export function LanguageProvider({ children }: { children: ReactNode }) {
  const [lang, setLangState] = useState<LanguageCode>(() => {
    try {
      const saved = window.localStorage.getItem(STORAGE_LANG) as LanguageCode | null;
      if (saved && saved in TRANSLATIONS) return saved;
    } catch {
      // Ignore storage errors
    }
    return 'en';
  });

  const meta = LANGUAGES.find((l) => l.code === lang) ?? LANGUAGES[0];
  const t = TRANSLATIONS[lang] ?? EN;

  useEffect(() => {
    document.documentElement.lang = lang === 'banglish' ? 'bn' : lang;
    document.documentElement.dir = meta.dir;
    try {
      window.localStorage.setItem(STORAGE_LANG, lang);
    } catch {
      // Ignore storage errors
    }
  }, [lang, meta.dir]);

  return (
    <LanguageContext.Provider value={{ lang, meta, t, setLang: setLangState }}>
      {children}
    </LanguageContext.Provider>
  );
}

export function useLanguage() {
  return useContext(LanguageContext);
}
OPX_EOF

echo "4/7 Creating 60fps JS motion hooks (src/hooks/useSmoothMotion.ts)..."
mkdir -p src/hooks
cat << 'OPX_EOF' > src/hooks/useSmoothMotion.ts
import { useEffect, type RefObject } from 'react';

/**
 * Silky 60fps GPU-accelerated cursor liquid spotlight glow (desktop fine pointers only).
 * Moves via requestAnimationFrame lerp directly on CSS custom props — zero React re-renders!
 */
export function usePointerSpotlight(ref: RefObject<HTMLDivElement | null>) {
  useEffect(() => {
    const el = ref.current;
    if (!el || window.matchMedia('(pointer: coarse)').matches) return;

    let targetX = window.innerWidth * 0.5;
    let targetY = window.innerHeight * 0.35;
    let curX = targetX;
    let curY = targetY;
    let rafId = 0;

    const onMove = (e: PointerEvent) => {
      targetX = e.clientX;
      targetY = e.clientY;
    };

    const tick = () => {
      curX += (targetX - curX) * 0.08;
      curY += (targetY - curY) * 0.08;
      el.style.transform = `translate3d(${curX - 240}px, ${curY - 240}px, 0)`;
      rafId = window.requestAnimationFrame(tick);
    };

    window.addEventListener('pointermove', onMove, { passive: true });
    rafId = window.requestAnimationFrame(tick);

    return () => {
      window.removeEventListener('pointermove', onMove);
      window.cancelAnimationFrame(rafId);
    };
  }, [ref]);
}

/**
 * Top GPU scroll progress hairline bar (scaleX transform only).
 */
export function useScrollProgress(ref: RefObject<HTMLDivElement | null>, depKey: string) {
  useEffect(() => {
    const bar = ref.current;
    if (!bar) return;

    let rafId = 0;
    const update = () => {
      const doc = document.documentElement;
      const max = Math.max(1, doc.scrollHeight - doc.clientHeight);
      const ratio = Math.min(1, Math.max(0, window.scrollY / max));
      bar.style.transform = `scaleX(${ratio})`;
      rafId = 0;
    };

    const onScroll = () => {
      if (!rafId) rafId = window.requestAnimationFrame(update);
    };

    update();
    window.addEventListener('scroll', onScroll, { passive: true });
    window.addEventListener('resize', onScroll, { passive: true });

    return () => {
      window.removeEventListener('scroll', onScroll);
      window.removeEventListener('resize', onScroll);
      if (rafId) window.cancelAnimationFrame(rafId);
    };
  }, [ref, depKey]);
}

/**
 * Smooth IntersectionObserver reveal choreography for [data-reveal] elements.
 */
export function useRevealOnScroll(depKey: string) {
  useEffect(() => {
    const nodes = Array.from(document.querySelectorAll<HTMLElement>('[data-reveal]'));
    if (!nodes.length) return;

    const io = new IntersectionObserver(
      (entries) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting) {
            entry.target.classList.add('is-revealed');
            io.unobserve(entry.target);
          }
        });
      },
      { threshold: 0.08, rootMargin: '0px 0px -24px 0px' }
    );

    nodes.forEach((n, idx) => {
      n.style.transitionDelay = `${Math.min(idx % 6, 5) * 45}ms`;
      io.observe(n);
    });

    return () => io.disconnect();
  }, [depKey]);
}
OPX_EOF

echo "5/7 Updating LuxuryBackground, src/index.css & building AuthView (Login + Register)..."
cat << 'OPX_EOF' > src/components/LuxuryBackground.tsx
import { useRef } from 'react';
import { usePointerSpotlight } from '../hooks/useSmoothMotion';

/**
 * GPU-accelerated animated background + JS-lerped cursor liquid spotlight.
 * Exact palette: #0A0A0A, #C7FF2E, #F7F7F1, #C9D0D6, #6F7780.
 */
export function LuxuryBackground() {
  const spotRef = useRef<HTMLDivElement>(null);
  usePointerSpotlight(spotRef);

  return (
    <div
      aria-hidden="true"
      className="pointer-events-none fixed inset-0 z-0 overflow-hidden bg-[#0A0A0A]"
    >
      {/* JS-powered ultra-smooth cursor liquid light refraction */}
      <div
        ref={spotRef}
        className="hidden h-[480px] w-[480px] rounded-full will-change-transform md:block"
        style={{
          position: 'absolute',
          left: 0,
          top: 0,
          background:
            'radial-gradient(circle, rgba(199,255,46,0.16) 0%, rgba(201,208,214,0.06) 38%, transparent 70%)',
        }}
      />

      {/* Ambient drifting orbs (transform-only GPU layers) */}
      <div
        className="bg-orb-1 absolute -left-[18%] -top-[16%] h-[520px] w-[520px] rounded-full will-change-transform sm:h-[680px] sm:w-[680px]"
        style={{
          background:
            'radial-gradient(circle, rgba(199,255,46,0.22) 0%, rgba(199,255,46,0.06) 40%, transparent 72%)',
        }}
      />
      <div
        className="bg-orb-2 absolute -right-[16%] top-[6%] h-[480px] w-[480px] rounded-full will-change-transform sm:h-[640px] sm:w-[640px]"
        style={{
          background:
            'radial-gradient(circle, rgba(201,208,214,0.2) 0%, rgba(111,119,128,0.08) 44%, transparent 74%)',
        }}
      />
      <div
        className="bg-orb-3 absolute bottom-[-18%] left-[18%] h-[480px] w-[640px] rounded-full will-change-transform sm:h-[620px] sm:w-[820px]"
        style={{
          background:
            'radial-gradient(circle, rgba(199,255,46,0.13) 0%, rgba(247,247,241,0.04) 42%, transparent 72%)',
        }}
      />

      <div className="bg-light-beam-a absolute -inset-y-[20%] left-0 w-[34%]" />

      {/* Organic vector curves & halo rings */}
      <svg
        className="absolute inset-0 h-full w-full"
        viewBox="0 0 1440 900"
        fill="none"
        preserveAspectRatio="xMidYMid slice"
      >
        <defs>
          <linearGradient id="limeWave" x1="0%" y1="0%" x2="100%" y2="100%">
            <stop offset="0%" stopColor="#C7FF2E" stopOpacity="0.15" />
            <stop offset="48%" stopColor="#C9D0D6" stopOpacity="0.06" />
            <stop offset="100%" stopColor="#0A0A0A" stopOpacity="0" />
          </linearGradient>
          <linearGradient id="ivoryWave" x1="100%" y1="0%" x2="0%" y2="100%">
            <stop offset="0%" stopColor="#F7F7F1" stopOpacity="0.09" />
            <stop offset="55%" stopColor="#6F7780" stopOpacity="0.06" />
            <stop offset="100%" stopColor="#0A0A0A" stopOpacity="0" />
          </linearGradient>
        </defs>

        <g className="svg-float-a">
          <path
            d="M-80 260 C 260 40, 560 420, 860 220 C 1140 30, 1340 160, 1540 40 L 1540 620 C 1220 760, 960 500, 620 690 C 310 860, 60 640, -80 780 Z"
            fill="url(#limeWave)"
          />
          <path
            d="M-80 260 C 260 40, 560 420, 860 220 C 1140 30, 1340 160, 1540 40"
            stroke="#C7FF2E"
            strokeOpacity="0.3"
            strokeWidth="1.3"
            strokeDasharray="16 10"
            className="svg-dash-flow"
          />
        </g>

        <g className="svg-float-b">
          <path
            d="M-120 620 C 180 480, 440 760, 760 560 C 1060 370, 1280 510, 1560 350 L 1560 980 L -120 980 Z"
            fill="url(#ivoryWave)"
          />
          <path
            d="M-100 620 C 180 480, 440 760, 760 560 C 1060 370, 1280 510, 1560 350"
            stroke="#C9D0D6"
            strokeOpacity="0.24"
            strokeWidth="1.2"
            strokeDasharray="12 12"
            className="svg-dash-flow-reverse"
          />
        </g>

        <circle
          cx="1240"
          cy="170"
          r="240"
          stroke="#C9D0D6"
          strokeOpacity="0.14"
          strokeWidth="1"
          strokeDasharray="8 10"
          className="svg-ring-cw"
          style={{ transformOrigin: '1240px 170px' }}
        />
        <circle
          cx="1240"
          cy="170"
          r="330"
          stroke="#C7FF2E"
          strokeOpacity="0.16"
          strokeWidth="1.1"
          strokeDasharray="14 14"
          className="svg-ring-ccw"
          style={{ transformOrigin: '1240px 170px' }}
        />
      </svg>

      {/* Architectural grid */}
      <div
        className="bg-grid-pulse absolute inset-0"
        style={{
          backgroundImage:
            'linear-gradient(to right, rgba(201,208,214,0.068) 1px, transparent 1px), linear-gradient(to bottom, rgba(201,208,214,0.068) 1px, transparent 1px)',
          backgroundSize: '56px 56px',
          maskImage:
            'radial-gradient(ellipse 92% 85% at 50% 42%, rgba(0,0,0,0.92) 35%, transparent 100%)',
          WebkitMaskImage:
            'radial-gradient(ellipse 92% 85% at 50% 42%, rgba(0,0,0,0.92) 35%, transparent 100%)',
        }}
      />

      <div
        className="bg-dots-drift absolute inset-0"
        style={{
          backgroundImage: 'radial-gradient(rgba(199,255,46,0.2) 1px, transparent 1px)',
          backgroundSize: '36px 36px',
          opacity: 0.22,
        }}
      />

      <div
        className="absolute inset-0"
        style={{
          background:
            'radial-gradient(ellipse 88% 78% at 50% 45%, transparent 44%, rgba(10,10,10,0.62) 100%)',
        }}
      />
    </div>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/index.css
@tailwind base;
@tailwind components;
@tailwind utilities;

@property --holo-angle {
  syntax: '<angle>';
  initial-value: 0deg;
  inherits: false;
}

:root {
  --ease-silk: cubic-bezier(0.22, 1, 0.36, 1);
  --ease-spring: cubic-bezier(0.34, 1.56, 0.64, 1);
}

@layer base {
  html {
    background-color: #0a0a0a;
    color: #f7f7f1;
    scroll-behavior: smooth;
    -webkit-tap-highlight-color: transparent;
  }
  body {
    min-height: 100dvh;
    background-color: #0a0a0a;
    color: #f7f7f1;
    font-family: 'Plus Jakarta Sans', 'Inter', 'Hind Siliguri', 'Noto Sans Arabic', system-ui, sans-serif;
    overflow-x: clip;
  }

  button:not(:disabled) {
    transition:
      transform 0.28s var(--ease-spring),
      background-color 0.24s var(--ease-silk),
      border-color 0.24s var(--ease-silk),
      box-shadow 0.3s var(--ease-silk),
      color 0.2s var(--ease-silk);
  }
  button:not(:disabled):active {
    transform: scale(0.955);
  }
}

/* Scroll Progress Hairline Bar */
.scroll-progress-bar {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 2.5px;
  z-index: 60;
  transform-origin: left center;
  transform: scaleX(0);
  background: linear-gradient(90deg, #c7ff2e 0%, #f7f7f1 65%, #c7ff2e 100%);
  box-shadow: 0 0 12px rgba(199, 255, 46, 0.75);
  pointer-events: none;
}

/* Scroll reveal smooth GPU entrance */
[data-reveal] {
  opacity: 0;
  transform: translate3d(0, 22px, 0) scale(0.985);
  transition: opacity 0.65s var(--ease-silk), transform 0.65s var(--ease-silk);
  will-change: transform, opacity;
}
[data-reveal].is-revealed {
  opacity: 1;
  transform: translate3d(0, 0, 0) scale(1);
}

/* Smooth GPU keyframes */
@keyframes opxGradientFlow {
  0%, 100% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
}
@keyframes opxShimmerSweep {
  0% { transform: translate3d(-160%, 0, 0) skewX(-22deg); }
  50%, 100% { transform: translate3d(280%, 0, 0) skewX(-22deg); }
}
@keyframes opxSpin { to { transform: rotate(360deg); } }
@keyframes opxSpinHolo { to { --holo-angle: 360deg; } }
@keyframes opxFloatY {
  0%, 100% { transform: translate3d(0, 0, 0); }
  50% { transform: translate3d(0, -10px, 0); }
}
@keyframes opxFloatYAlt {
  0%, 100% { transform: translate3d(0, 0, 0) rotate(0deg); }
  50% { transform: translate3d(0, 8px, 0) rotate(1.2deg); }
}
@keyframes opxOrbDrift1 {
  0%, 100% { transform: translate3d(0, 0, 0) scale(1); }
  33% { transform: translate3d(85px, 55px, 0) scale(1.14); }
  66% { transform: translate3d(-50px, 85px, 0) scale(0.92); }
}
@keyframes opxOrbDrift2 {
  0%, 100% { transform: translate3d(0, 0, 0) scale(1); }
  33% { transform: translate3d(-80px, 65px, 0) scale(1.12); }
  66% { transform: translate3d(45px, -50px, 0) scale(0.93); }
}
@keyframes opxOrbDrift3 {
  0%, 100% { transform: translate3d(0, 0, 0) scale(0.96); }
  50% { transform: translate3d(95px, -60px, 0) scale(1.18); }
}
@keyframes opxBeamSweep {
  0% { transform: translate3d(-140%, 0, 0) skewX(-24deg); opacity: 0; }
  25%, 75% { opacity: 0.65; }
  100% { transform: translate3d(460%, 0, 0) skewX(-24deg); opacity: 0; }
}
@keyframes opxDashFlow { to { stroke-dashoffset: -104; } }
@keyframes opxGridPulse { 0%, 100% { opacity: 0.52; } 50% { opacity: 0.92; } }
@keyframes opxDotsDrift { 0% { background-position: 0 0; } 100% { background-position: 36px 36px; } }
@keyframes opxViewEnter {
  0% { opacity: 0; transform: translate3d(0, 14px, 0) scale(0.992); }
  100% { opacity: 1; transform: translate3d(0, 0, 0) scale(1); }
}
@keyframes opxSlideInRight {
  0% { opacity: 0; transform: translate3d(24px, 0, 0) scale(0.96); }
  100% { opacity: 1; transform: translate3d(0, 0, 0) scale(1); }
}
@keyframes opxPingSlow { 0% { transform: scale(1); opacity: 0.85; } 75%, 100% { transform: scale(2.4); opacity: 0; } }
@keyframes opxScanline {
  0% { transform: translate3d(0, -100%, 0); opacity: 0; }
  18%, 82% { opacity: 0.6; }
  100% { transform: translate3d(0, 420px, 0); opacity: 0; }
}
@keyframes opxSparkPulse {
  0%, 100% { transform: scale(1) rotate(0deg); }
  50% { transform: scale(1.16) rotate(90deg); }
}
@keyframes opxNodeBlink { 0%, 100% { opacity: 0.35; transform: scale(0.85); } 50% { opacity: 1; transform: scale(1.25); } }
@keyframes opxStripeMove { 0% { background-position: 0 0; } 100% { background-position: 32px 0; } }

.bg-orb-1 { animation: opxOrbDrift1 18s ease-in-out infinite; }
.bg-orb-2 { animation: opxOrbDrift2 22s ease-in-out infinite; }
.bg-orb-3 { animation: opxOrbDrift3 26s ease-in-out infinite; }
.bg-light-beam-a {
  background: linear-gradient(90deg, transparent, rgba(199, 255, 46, 0.055), transparent);
  animation: opxBeamSweep 12s ease-in-out infinite;
}
.svg-float-a { animation: opxFloatY 12s ease-in-out infinite; }
.svg-float-b { animation: opxFloatYAlt 14s ease-in-out infinite; }
.svg-dash-flow { animation: opxDashFlow 9s linear infinite; }
.svg-dash-flow-reverse { animation: opxDashFlow 11s linear infinite reverse; }
.svg-ring-cw { animation: opxSpin 28s linear infinite; }
.svg-ring-ccw { animation: opxSpin 40s linear infinite reverse; }
.bg-grid-pulse { animation: opxGridPulse 6.5s ease-in-out infinite; }
.bg-dots-drift { animation: opxDotsDrift 16s linear infinite; }

/* Animated Logo */
.logo-ring {
  position: relative;
  padding: 1.8px;
  background: conic-gradient(from var(--holo-angle), #c7ff2e 0deg, #f7f7f1 95deg, #6f7780 185deg, rgba(10,10,10,0.4) 260deg, #c7ff2e 360deg);
  animation: opxSpinHolo 4.4s linear infinite;
  box-shadow: 0 0 22px -6px rgba(199, 255, 46, 0.6);
  transition: transform 0.35s var(--ease-spring), box-shadow 0.35s var(--ease-silk);
}
.logo-root:hover .logo-ring { transform: scale(1.09) rotate(-4deg); box-shadow: 0 0 32px -2px rgba(199, 255, 46, 0.85); }
.logo-aura { animation: opxGridPulse 2.8s ease-in-out infinite; }
.logo-orbit { animation: opxSpin 9s linear infinite; }
.logo-spark { animation: opxSparkPulse 3.4s ease-in-out infinite; }
.logo-node { animation: opxNodeBlink 1.8s ease-in-out infinite; }
.live-ping { animation: opxPingSlow 2.2s cubic-bezier(0, 0, 0.2, 1) infinite; }

/* Smooth View & Helper Animations */
.animate-view-enter { animation: opxViewEnter 0.48s var(--ease-silk) both; }
.animate-fade-in-up { animation: opxViewEnter 0.55s var(--ease-silk) both; }
.animate-slide-in-right { animation: opxSlideInRight 0.36s var(--ease-silk) both; }
.animate-float { animation: opxFloatY 5.5s ease-in-out infinite; }
.animate-float-slow { animation: opxFloatY 8s ease-in-out infinite; }
.animate-float-reverse { animation: opxFloatYAlt 7s ease-in-out infinite; }
.animate-spin-slow { animation: opxSpin 18s linear infinite; }
.animate-spin-slower { animation: opxSpin 28s linear infinite reverse; }
.animate-scanline { animation: opxScanline 5s linear infinite; }

/* Liquid Glass Cards */
.glass-card {
  background: linear-gradient(145deg, rgba(247,247,241,0.082) 0%, rgba(201,208,214,0.036) 45%, rgba(15,17,15,0.6) 100%);
  backdrop-filter: blur(22px) saturate(158%);
  -webkit-backdrop-filter: blur(22px) saturate(158%);
  border: 1px solid rgba(201, 208, 214, 0.18);
  box-shadow: inset 0 1px 0 0 rgba(247, 247, 241, 0.2), 0 20px 50px -24px rgba(0, 0, 0, 0.88);
  transition: transform 0.36s var(--ease-silk), border-color 0.28s var(--ease-silk), box-shadow 0.36s var(--ease-silk);
}
.glass-card-hover { position: relative; overflow: hidden; }
.glass-card-hover::before {
  content: '';
  position: absolute;
  inset: 0;
  background: linear-gradient(115deg, transparent 20%, rgba(247,247,241,0.13) 45%, rgba(199,255,46,0.15) 53%, transparent 74%);
  transform: translate3d(-150%, 0, 0) skewX(-20deg);
  transition: transform 0.72s var(--ease-silk);
  pointer-events: none;
}
.glass-card-hover:hover {
  transform: translate3d(0, -5px, 0) scale(1.012);
  border-color: rgba(199, 255, 46, 0.56);
  box-shadow: inset 0 1px 0 0 rgba(247,247,241,0.3), 0 28px 68px -20px rgba(0,0,0,0.92), 0 0 38px -14px rgba(199,255,46,0.38);
}
.glass-card-hover:hover::before { transform: translate3d(155%, 0, 0) skewX(-20deg); }

/* Floating Glass Docks */
.liquid-dock {
  background: rgba(12, 13, 12, 0.78);
  backdrop-filter: blur(28px) saturate(175%);
  -webkit-backdrop-filter: blur(28px) saturate(175%);
  border: 1px solid rgba(201, 208, 214, 0.2);
  box-shadow: inset 0 1px 0 0 rgba(247,247,241,0.22), 0 18px 48px -20px rgba(0,0,0,0.94);
}
.mobile-bottom-dock {
  background: rgba(10, 11, 10, 0.88);
  backdrop-filter: blur(30px) saturate(190%);
  -webkit-backdrop-filter: blur(30px) saturate(190%);
  border-top: 1px solid rgba(201, 208, 214, 0.2);
  padding-bottom: max(0.5rem, env(safe-area-inset-bottom));
  box-shadow: 0 -14px 40px -16px rgba(0, 0, 0, 0.92);
}

/* Active Nav Pill */
.nav-tab-active {
  position: relative;
  overflow: hidden;
  color: #0a0a0a;
  background: linear-gradient(125deg, #d6ff5a 0%, #c7ff2e 55%, #b2ed17 100%);
  box-shadow: inset 0 1px 0 0 rgba(247,247,241,0.75), 0 8px 22px -6px rgba(199,255,46,0.62);
}

/* Next-level Buttons */
.btn-liquid {
  position: relative;
  overflow: hidden;
  color: #0a0a0a !important;
  background: linear-gradient(120deg, #e1ff85 0%, #c7ff2e 45%, #aeea0f 75%, #d6ff5a 100%);
  background-size: 240% 240%;
  animation: opxGradientFlow 4s ease infinite;
  border: 1px solid rgba(247, 247, 241, 0.45);
  box-shadow: inset 0 1px 0 0 rgba(247,247,241,0.9), 0 14px 36px -10px rgba(199,255,46,0.58);
}
.btn-liquid::after {
  content: '';
  position: absolute;
  top: -10%;
  left: 0;
  width: 46%;
  height: 120%;
  background: linear-gradient(90deg, transparent, rgba(247,247,241,0.66), transparent);
  animation: opxShimmerSweep 3.2s ease-in-out infinite;
  pointer-events: none;
}
.btn-liquid:hover {
  transform: translate3d(0, -2px, 0) scale(1.025);
  box-shadow: inset 0 1px 0 0 #f7f7f1, 0 20px 46px -8px rgba(199,255,46,0.82);
}

.btn-glass-pro {
  position: relative;
  overflow: hidden;
  background: linear-gradient(135deg, rgba(247,247,241,0.1), rgba(201,208,214,0.04));
  backdrop-filter: blur(18px);
  -webkit-backdrop-filter: blur(18px);
  border: 1px solid rgba(201, 208, 214, 0.28);
  box-shadow: inset 0 1px 0 0 rgba(247, 247, 241, 0.22);
}
.btn-glass-pro:hover {
  transform: translate3d(0, -2px, 0);
  border-color: rgba(199, 255, 46, 0.65);
  box-shadow: 0 16px 34px -14px rgba(199, 255, 46, 0.35);
}

/* Holographic Flagship Card */
.holo-border {
  border-radius: 1.3rem;
  padding: 2px;
  background: conic-gradient(from var(--holo-angle), #c7ff2e 0deg, #f7f7f1 80deg, #6f7780 165deg, #c9d0d6 245deg, rgba(10,10,10,0.45) 310deg, #c7ff2e 360deg);
  animation: opxSpinHolo 6s linear infinite;
  box-shadow: 0 0 56px -20px rgba(199, 255, 46, 0.5);
}
.holo-inner {
  border-radius: calc(1.3rem - 2px);
  background: rgba(14, 15, 14, 0.86);
  backdrop-filter: blur(26px) saturate(165%);
  -webkit-backdrop-filter: blur(26px) saturate(165%);
  box-shadow: inset 0 1px 0 0 rgba(247, 247, 241, 0.2);
}

.text-aurora {
  background: linear-gradient(90deg, #c7ff2e 0%, #f7f7f1 32%, #c9d0d6 55%, #c7ff2e 82%, #f7f7f1 100%);
  background-size: 220% auto;
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
  animation: opxGradientFlow 5.8s linear infinite;
}
.text-aurora-fast {
  background: linear-gradient(90deg, #f7f7f1 0%, #c7ff2e 45%, #f7f7f1 100%);
  background-size: 200% auto;
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
  animation: opxGradientFlow 3.8s linear infinite;
}

div[style*="width:"].rounded-full {
  background-image: repeating-linear-gradient(-45deg, rgba(247,247,241,0.2) 0px, rgba(247,247,241,0.2) 8px, transparent 8px, transparent 16px);
  background-size: 32px 32px;
  animation: opxStripeMove 1.5s linear infinite;
}

.wa-wallpaper {
  background:
    radial-gradient(circle at 20% 20%, rgba(199, 255, 46, 0.08), transparent 45%),
    rgba(10, 11, 10, 0.74);
}

.header-beam {
  height: 1.5px;
  background: linear-gradient(90deg, transparent, rgba(111,119,128,0.45) 20%, #c7ff2e 50%, #f7f7f1 70%, transparent);
  background-size: 220% 100%;
  animation: opxGradientFlow 4s linear infinite;
}

.no-scrollbar::-webkit-scrollbar { display: none; }
.no-scrollbar { -ms-overflow-style: none; scrollbar-width: none; }

::-webkit-scrollbar { width: 6px; height: 6px; }
::-webkit-scrollbar-track { background: #0a0a0a; }
::-webkit-scrollbar-thumb { background: linear-gradient(180deg, #c7ff2e, #6f7780); border-radius: 999px; }

/* Keep mobile inputs zoom-free on iOS */
@media (max-width: 640px) {
  input, select, textarea { font-size: 16px !important; }
}
OPX_EOF

cat << 'OPX_EOF' > src/components/AuthView.tsx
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

  // Login fields
  const [loginId, setLoginId] = useState('');
  const [loginPass, setLoginPass] = useState('');
  const [remember, setRemember] = useState(true);

  // Register fields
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

  const handleLogin = (e: FormEvent) => {
    e.preventDefault();
    setError('');
    const q = loginId.trim().toLowerCase();
    if (!q || !loginPass) {
      setError('Please enter your email/WhatsApp number and password.');
      return;
    }

    const found = existingAccounts.find(
      (a) => a.email.toLowerCase() === q || a.phone.replace(/\D/g, '') === q.replace(/\D/g, '')
    );

    if (found && found.password === loginPass) {
      const { password: _, ...safeUser } = found;
      onLoginSuccess(safeUser);
      return;
    }

    if (!found && loginPass.length >= 4) {
      // Smooth demo sign-in fallback for testing new emails
      onLoginSuccess({
        id: `usr-${Date.now()}`,
        name: q.includes('@') ? q.split('@')[0] : 'Demo Owner',
        email: q.includes('@') ? q : 'owner@opareex.app',
        phone: q.includes('@') ? '01711-000000' : loginId.trim(),
        businessName: 'Sparkle Studio & Glow',
        industry: 'Salon & Beauty',
        plan: 'BD',
        createdAt: new Date().toLocaleDateString(),
      });
      return;
    }

    setError('Invalid credentials. Use 1-Click Demo Login or Register a new account.');
  };

  const handleRegister = (e: FormEvent) => {
    e.preventDefault();
    setError('');
    if (name.trim().length < 2) return setError('Please enter your full name.');
    if (businessName.trim().length < 2) return setError('Please enter your business name.');
    if (phone.replace(/\D/g, '').length < 8) return setError('Enter a valid WhatsApp number.');
    if (!email.includes('@')) return setError('Enter a valid email address.');
    if (regPass.length < 6) return setError('Password must be at least 6 characters.');
    if (!acceptTerms) return setError('Please accept the demo terms to continue.');

    const duplicate = existingAccounts.some(
      (a) => a.email.toLowerCase() === email.trim().toLowerCase()
    );
    if (duplicate) {
      setError('An account with this email already exists. Please Sign In.');
      return;
    }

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

  const handleQuickDemo = () => {
    onLoginSuccess({
      id: 'usr-demo',
      name: 'Shihab Rahman',
      email: 'demo@opareex.app',
      phone: '01711-223344',
      businessName: 'Sparkle Studio & Glow',
      industry: 'Salon & Beauty',
      plan: 'BD',
      createdAt: 'Demo Account',
    });
  };

  return (
    <div className="mx-auto flex min-h-[calc(100dvh-140px)] max-w-6xl items-center px-3.5 py-6 sm:px-6 sm:py-10">
      <div className="grid w-full items-stretch gap-6 lg:grid-cols-12">
        {/* Left Showcase Panel */}
        <div className="glass-card hidden flex-col justify-between rounded-3xl p-8 lg:col-span-5 lg:flex">
          <div>
            <BrandLogo />
            <div className="mt-8 inline-flex items-center gap-2 rounded-full border border-[#C7FF2E]/35 bg-[#C7FF2E]/10 px-3 py-1 text-[11px] font-bold text-[#C7FF2E]">
              <Sparkles className="h-3.5 w-3.5" /> Local Demo Auth • Instant Access
            </div>
            <h2 className="mt-4 text-3xl font-extrabold leading-tight text-[#F7F7F1]">
              One workspace for <span className="text-aurora">every WhatsApp chat, booking & order.</span>
            </h2>
            <p className="mt-3 text-sm leading-relaxed text-[#C9D0D6]">
              Sign in or create your own business demo — your services, hours, AI rules, and bookings
              sync live across all 7 screens.
            </p>
          </div>

          <div className="mt-8 space-y-3">
            {[
              'Auto-detects 12 languages incl. বাংলা & Banglish',
              'Zero double-booking slot lock + bKash/Nagad links',
              'Safe human handoff for complaints & medical queries',
            ].map((item) => (
              <div
                key={item}
                className="flex items-center gap-2.5 rounded-xl border border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.04] px-3.5 py-2.5 text-xs font-medium text-[#C9D0D6]"
              >
                <Check className="h-4 w-4 shrink-0 text-[#C7FF2E]" />
                <span>{item}</span>
              </div>
            ))}
          </div>

          <div className="mt-6 flex items-center gap-2 text-[11px] text-[#6F7780]">
            <ShieldCheck className="h-4 w-4 text-[#C7FF2E]" />
            Demo mode stores accounts locally in your browser (Supabase-ready).
          </div>
        </div>

        {/* Right Liquid Glass Form Card */}
        <div className="holo-border lg:col-span-7">
          <div className="holo-inner h-full p-5 sm:p-8">
            <div className="mb-5 flex items-center justify-between gap-3 lg:hidden">
              <BrandLogo compact />
              <span className="rounded-full border border-[#C7FF2E]/35 bg-[#C7FF2E]/10 px-2.5 py-1 text-[10px] font-bold text-[#C7FF2E]">
                Demo Auth
              </span>
            </div>

            {/* Smooth Sliding Mode Toggle */}
            <div className="relative grid grid-cols-2 rounded-2xl border border-[#C9D0D6]/18 bg-[#0A0A0A]/75 p-1">
              <div
                className="absolute bottom-1 top-1 w-[calc(50%-4px)] rounded-xl bg-[#C7FF2E] shadow-[0_6px_20px_-6px_rgba(199,255,46,0.7)] transition-transform duration-300"
                style={{
                  transform: mode === 'login' ? 'translateX(0)' : 'translateX(calc(100% + 4px))',
                  transitionTimingFunction: 'cubic-bezier(0.22, 1, 0.36, 1)',
                }}
              />
              <button
                type="button"
                onClick={() => {
                  setMode('login');
                  setError('');
                }}
                className={`relative z-10 rounded-xl py-2.5 text-sm font-extrabold transition-colors ${
                  mode === 'login' ? 'text-[#0A0A0A]' : 'text-[#C9D0D6]'
                }`}
              >
                {t.login}
              </button>
              <button
                type="button"
                onClick={() => {
                  setMode('register');
                  setError('');
                }}
                className={`relative z-10 rounded-xl py-2.5 text-sm font-extrabold transition-colors ${
                  mode === 'register' ? 'text-[#0A0A0A]' : 'text-[#C9D0D6]'
                }`}
              >
                {t.register}
              </button>
            </div>

            <div className="mt-6">
              <h1 className="text-2xl font-extrabold text-[#F7F7F1] sm:text-3xl">
                {mode === 'login' ? t.authWelcomeBack : t.authCreateAccount}
              </h1>
              <p className="mt-1 text-xs text-[#C9D0D6] sm:text-sm">
                {mode === 'login' ? t.authSubtitleLogin : t.authSubtitleReg}
              </p>
            </div>

            {error && (
              <div className="animate-fade-in-up mt-4 rounded-xl border border-rose-500/40 bg-rose-500/12 px-3.5 py-2.5 text-xs font-medium text-rose-200">
                {error}
              </div>
            )}

            {mode === 'login' ? (
              <form onSubmit={handleLogin} className="mt-5 space-y-4">
                <div>
                  <label className="mb-1.5 block text-xs font-semibold text-[#C9D0D6]">
                    {t.emailOrPhone}
                  </label>
                  <div className="relative">
                    <Mail className="pointer-events-none absolute left-3.5 top-1/2 h-4 w-4 -translate-y-1/2 text-[#6F7780]" />
                    <input
                      type="text"
                      value={loginId}
                      onChange={(e) => setLoginId(e.target.value)}
                      placeholder="owner@sparkle.com or 017XX-XXXXXX"
                      className="w-full rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] py-3 pl-10 pr-3.5 text-sm text-[#F7F7F1] placeholder-[#6F7780] outline-none transition focus:border-[#C7FF2E]"
                    />
                  </div>
                </div>

                <div>
                  <label className="mb-1.5 block text-xs font-semibold text-[#C9D0D6]">
                    {t.password}
                  </label>
                  <div className="relative">
                    <Lock className="pointer-events-none absolute left-3.5 top-1/2 h-4 w-4 -translate-y-1/2 text-[#6F7780]" />
                    <input
                      type={showPass ? 'text' : 'password'}
                      value={loginPass}
                      onChange={(e) => setLoginPass(e.target.value)}
                      placeholder="••••••••"
                      className="w-full rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] py-3 pl-10 pr-11 text-sm text-[#F7F7F1] placeholder-[#6F7780] outline-none transition focus:border-[#C7FF2E]"
                    />
                    <button
                      type="button"
                      onClick={() => setShowPass((v) => !v)}
                      aria-label="Toggle password"
                      className="absolute right-3 top-1/2 -translate-y-1/2 p-1 text-[#6F7780] hover:text-[#C7FF2E]"
                    >
                      {showPass ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
                    </button>
                  </div>
                </div>

                <div className="flex flex-wrap items-center justify-between gap-2 text-xs">
                  <label className="inline-flex cursor-pointer items-center gap-2 text-[#C9D0D6]">
                    <input
                      type="checkbox"
                      checked={remember}
                      onChange={(e) => setRemember(e.target.checked)}
                      className="h-4 w-4 rounded accent-[#C7FF2E]"
                    />
                    {t.rememberMe}
                  </label>
                  <button
                    type="button"
                    onClick={onForgotPassword}
                    className="font-semibold text-[#C7FF2E] hover:text-[#F7F7F1]"
                  >
                    {t.forgotPassword}
                  </button>
                </div>

                <button
                  type="submit"
                  className="btn-liquid flex w-full items-center justify-center gap-2 rounded-xl py-3.5 text-sm font-extrabold text-[#0A0A0A]"
                >
                  {t.signInBtn} <ArrowRight className="h-4 w-4" />
                </button>

                <div className="flex items-center gap-3 text-[11px] uppercase tracking-wider text-[#6F7780]">
                  <span className="h-px flex-1 bg-[#C9D0D6]/15" />
                  <span>or</span>
                  <span className="h-px flex-1 bg-[#C9D0D6]/15" />
                </div>

                <button
                  type="button"
                  onClick={handleQuickDemo}
                  className="btn-glass-pro flex w-full items-center justify-center gap-2 rounded-xl py-3 text-sm font-bold text-[#F7F7F1]"
                >
                  <Zap className="h-4 w-4 text-[#C7FF2E]" />
                  {t.demoLoginBtn}
                </button>

                <p className="text-center text-xs text-[#6F7780]">
                  {t.noAccount}{' '}
                  <button
                    type="button"
                    onClick={() => setMode('register')}
                    className="font-bold text-[#C7FF2E] hover:underline"
                  >
                    {t.register}
                  </button>
                </p>
              </form>
            ) : (
              <form onSubmit={handleRegister} className="mt-5 space-y-3.5">
                <div className="grid gap-3 sm:grid-cols-2">
                  <div>
                    <label className="mb-1 block text-xs font-semibold text-[#C9D0D6]">
                      {t.fullName}
                    </label>
                    <div className="relative">
                      <User className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-[#6F7780]" />
                      <input
                        type="text"
                        value={name}
                        onChange={(e) => setName(e.target.value)}
                        placeholder="e.g., Nusrat Jahan"
                        className="w-full rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] py-2.5 pl-9 pr-3 text-sm text-[#F7F7F1] placeholder-[#6F7780] outline-none focus:border-[#C7FF2E]"
                      />
                    </div>
                  </div>
                  <div>
                    <label className="mb-1 block text-xs font-semibold text-[#C9D0D6]">
                      {t.businessName}
                    </label>
                    <div className="relative">
                      <Building2 className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-[#6F7780]" />
                      <input
                        type="text"
                        value={businessName}
                        onChange={(e) => setBusinessName(e.target.value)}
                        placeholder="e.g., Glow Studio Dhaka"
                        className="w-full rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] py-2.5 pl-9 pr-3 text-sm text-[#F7F7F1] placeholder-[#6F7780] outline-none focus:border-[#C7FF2E]"
                      />
                    </div>
                  </div>
                </div>

                <div className="grid gap-3 sm:grid-cols-2">
                  <div>
                    <label className="mb-1 block text-xs font-semibold text-[#C9D0D6]">
                      {t.whatsappNumber}
                    </label>
                    <div className="relative">
                      <Phone className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-[#6F7780]" />
                      <input
                        type="tel"
                        value={phone}
                        onChange={(e) => setPhone(e.target.value)}
                        placeholder="017XX-XXXXXX"
                        className="w-full rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] py-2.5 pl-9 pr-3 text-sm text-[#F7F7F1] placeholder-[#6F7780] outline-none focus:border-[#C7FF2E]"
                      />
                    </div>
                  </div>
                  <div>
                    <label className="mb-1 block text-xs font-semibold text-[#C9D0D6]">
                      {t.industry}
                    </label>
                    <select
                      value={industry}
                      onChange={(e) => setIndustry(e.target.value)}
                      className="w-full rounded-xl border border-[#C9D0D6]/20 bg-[#0A0A0A] px-3 py-2.5 text-sm text-[#F7F7F1] outline-none focus:border-[#C7FF2E]"
                    >
                      {INDUSTRIES.map((i) => (
                        <option key={i} value={i}>
                          {i}
                        </option>
                      ))}
                    </select>
                  </div>
                </div>

                <div>
                  <label className="mb-1 block text-xs font-semibold text-[#C9D0D6]">Email</label>
                  <div className="relative">
                    <Mail className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-[#6F7780]" />
                    <input
                      type="email"
                      value={email}
                      onChange={(e) => setEmail(e.target.value)}
                      placeholder="you@business.com"
                      className="w-full rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] py-2.5 pl-9 pr-3 text-sm text-[#F7F7F1] placeholder-[#6F7780] outline-none focus:border-[#C7FF2E]"
                    />
                  </div>
                </div>

                <div>
                  <label className="mb-1 block text-xs font-semibold text-[#C9D0D6]">
                    {t.password}
                  </label>
                  <div className="relative">
                    <Lock className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-[#6F7780]" />
                    <input
                      type={showPass ? 'text' : 'password'}
                      value={regPass}
                      onChange={(e) => setRegPass(e.target.value)}
                      placeholder="Min 6 characters"
                      className="w-full rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] py-2.5 pl-9 pr-11 text-sm text-[#F7F7F1] placeholder-[#6F7780] outline-none focus:border-[#C7FF2E]"
                    />
                    <button
                      type="button"
                      onClick={() => setShowPass((v) => !v)}
                      className="absolute right-3 top-1/2 -translate-y-1/2 p-1 text-[#6F7780] hover:text-[#C7FF2E]"
                    >
                      {showPass ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
                    </button>
                  </div>
                  {/* Live Password Strength Meter */}
                  <div className="mt-2 flex items-center gap-1.5">
                    {[1, 2, 3].map((lvl) => (
                      <div
                        key={lvl}
                        className={`h-1.5 flex-1 rounded-full transition-colors duration-300 ${
                          strength >= lvl
                            ? lvl === 1
                              ? 'bg-[#6F7780]'
                              : lvl === 2
                                ? 'bg-[#C9D0D6]'
                                : 'bg-[#C7FF2E]'
                            : 'bg-[#F7F7F1]/10'
                        }`}
                      />
                    ))}
                    <span className="ml-1 text-[10px] font-semibold text-[#C9D0D6]">
                      {strength === 0 ? 'Weak' : strength === 1 ? 'Fair' : strength === 2 ? 'Good' : 'Strong'}
                    </span>
                  </div>
                </div>

                {/* Plan choice */}
                <div>
                  <span className="mb-1.5 block text-xs font-semibold text-[#C9D0D6]">
                    {t.choosePlan}
                  </span>
                  <div className="grid grid-cols-2 gap-2">
                    <button
                      type="button"
                      onClick={() => setPlan('BD')}
                      className={`rounded-xl border p-2.5 text-left text-xs transition ${
                        plan === 'BD'
                          ? 'border-[#C7FF2E] bg-[#C7FF2E]/15 text-[#F7F7F1]'
                          : 'border-[#C9D0D6]/18 bg-[#F7F7F1]/[0.03] text-[#C9D0D6]'
                      }`}
                    >
                      <p className="font-bold text-[#C7FF2E]">BD Plan</p>
                      <p className="text-[11px]">৳9,999 + ৳1,499/mo</p>
                    </button>
                    <button
                      type="button"
                      onClick={() => setPlan('Global')}
                      className={`rounded-xl border p-2.5 text-left text-xs transition ${
                        plan === 'Global'
                          ? 'border-[#C7FF2E] bg-[#C7FF2E]/15 text-[#F7F7F1]'
                          : 'border-[#C9D0D6]/18 bg-[#F7F7F1]/[0.03] text-[#C9D0D6]'
                      }`}
                    >
                      <p className="font-bold text-[#F7F7F1]">Global</p>
                      <p className="text-[11px]">$29/month</p>
                    </button>
                  </div>
                </div>

                <label className="flex cursor-pointer items-center gap-2 text-[11px] text-[#C9D0D6]">
                  <input
                    type="checkbox"
                    checked={acceptTerms}
                    onChange={(e) => setAcceptTerms(e.target.checked)}
                    className="h-4 w-4 rounded accent-[#C7FF2E]"
                  />
                  I understand this is a live local demo workspace (ready for Supabase auth).
                </label>

                <button
                  type="submit"
                  className="btn-liquid flex w-full items-center justify-center gap-2 rounded-xl py-3.5 text-sm font-extrabold text-[#0A0A0A]"
                >
                  {t.createAccountBtn} <ArrowRight className="h-4 w-4" />
                </button>

                <p className="text-center text-xs text-[#6F7780]">
                  {t.haveAccount}{' '}
                  <button
                    type="button"
                    onClick={() => setMode('login')}
                    className="font-bold text-[#C7FF2E] hover:underline"
                  >
                    {t.login}
                  </button>
                </p>
              </form>
            )}
          </div>
        </div>
      </div>
    </div>
  );
}
OPX_EOF

echo "6/7 Upgrading Navbar (Mobile Bottom Dock + 12-Language Picker + Login/Profile) & LandingView..."
cat << 'OPX_EOF' > src/components/Navbar.tsx
import { useEffect, useRef, useState } from 'react';
import {
  Bot,
  CalendarCheck,
  Check,
  Globe,
  Inbox,
  Languages,
  LayoutDashboard,
  LogIn,
  LogOut,
  PieChart,
  RotateCcw,
  ShoppingBag,
  Sparkles,
  UserCircle2,
} from 'lucide-react';
import type { AuthUser, ViewTab } from '../types';
import { LANGUAGES, useLanguage } from '../data/i18n';
import { BrandLogo } from './BrandLogo';

interface NavbarProps {
  activeTab: ViewTab;
  onSelect: (tab: ViewTab) => void;
  attentionCount: number;
  queuedCount: number;
  onReset: () => void;
  authUser: AuthUser | null;
  onLogout: () => void;
}

export function Navbar({
  activeTab,
  onSelect,
  attentionCount,
  queuedCount,
  onReset,
  authUser,
  onLogout,
}: NavbarProps) {
  const { lang, meta, t, setLang } = useLanguage();
  const [langOpen, setLangOpen] = useState(false);
  const pickerRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const close = (e: MouseEvent) => {
      if (pickerRef.current && !pickerRef.current.contains(e.target as Node)) {
        setLangOpen(false);
      }
    };
    document.addEventListener('mousedown', close);
    return () => document.removeEventListener('mousedown', close);
  }, []);

  const navItems: { id: ViewTab; label: string; icon: typeof Sparkles }[] = [
    { id: 'landing', label: t.navOverview, icon: Sparkles },
    { id: 'dashboard', label: t.navDashboard, icon: LayoutDashboard },
    { id: 'inbox', label: t.navInbox, icon: Inbox },
    { id: 'booking', label: t.navBooking, icon: CalendarCheck },
    { id: 'orders', label: t.navOrders, icon: ShoppingBag },
    { id: 'agent', label: t.navAgent, icon: Bot },
    { id: 'website', label: t.navWebsite, icon: Globe },
    { id: 'reports', label: t.navReports, icon: PieChart },
  ];

  return (
    <>
      {/* TOP HEADER (clean & compact on phones, full dock on desktop) */}
      <header className="sticky top-0 z-40 px-2 pt-2 sm:px-4 sm:pt-2.5">
        <div className="liquid-dock mx-auto max-w-[1440px] rounded-2xl">
          <div className="flex items-center justify-between gap-2 px-2.5 py-2 sm:px-4">
            <button onClick={() => onSelect('landing')} className="shrink-0 text-left">
              <BrandLogo compact />
            </button>

            {/* Desktop Tab Nav */}
            <nav className="no-scrollbar hidden items-center gap-1 overflow-x-auto rounded-xl border border-[#C9D0D6]/15 bg-[#0A0A0A]/55 p-1 md:flex">
              {navItems.map((item) => {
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
                    className={`relative flex shrink-0 items-center gap-1.5 rounded-lg px-2.5 py-1.5 text-xs font-semibold lg:px-3 lg:py-2 ${
                      active
                        ? 'nav-tab-active font-extrabold'
                        : 'text-[#C9D0D6] hover:bg-[#F7F7F1]/[0.08] hover:text-[#F7F7F1]'
                    }`}
                  >
                    <Icon className="h-3.5 w-3.5 shrink-0" />
                    <span>{item.label}</span>
                    {badge > 0 && (
                      <span
                        className={`inline-flex min-w-[17px] items-center justify-center rounded-full px-1 py-0.5 text-[9px] font-bold leading-none ${
                          active
                            ? 'bg-[#0A0A0A] text-[#C7FF2E]'
                            : item.id === 'inbox'
                              ? 'bg-[#F7F7F1] text-[#0A0A0A]'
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

            {/* Right Actions: Language Picker + Login/Profile + Reset */}
            <div className="flex shrink-0 items-center gap-1.5 sm:gap-2">
              <div ref={pickerRef} className="relative">
                <button
                  onClick={() => setLangOpen((v) => !v)}
                  aria-label="Change language"
                  className="btn-glass-pro inline-flex items-center gap-1.5 rounded-xl px-2.5 py-2 text-xs font-semibold text-[#F7F7F1]"
                >
                  <Languages className="h-3.5 w-3.5 text-[#C7FF2E]" />
                  <span>{meta.flag}</span>
                  <span className="hidden sm:inline">{meta.nativeName}</span>
                </button>

                {langOpen && (
                  <div className="animate-fade-in-up absolute right-0 top-12 z-50 w-52 overflow-hidden rounded-2xl border border-[#C9D0D6]/22 bg-[#0D0E0D]/95 p-1.5 shadow-2xl backdrop-blur-2xl">
                    <div className="max-h-72 space-y-0.5 overflow-y-auto">
                      {LANGUAGES.map((l) => (
                        <button
                          key={l.code}
                          onClick={() => {
                            setLang(l.code);
                            setLangOpen(false);
                          }}
                          className={`flex w-full items-center justify-between rounded-xl px-3 py-2 text-xs font-semibold transition ${
                            lang === l.code
                              ? 'bg-[#C7FF2E] text-[#0A0A0A]'
                              : 'text-[#C9D0D6] hover:bg-[#F7F7F1]/10 hover:text-[#F7F7F1]'
                          }`}
                        >
                          <span className="flex items-center gap-2">
                            <span>{l.flag}</span>
                            <span>{l.nativeName}</span>
                          </span>
                          {lang === l.code && <Check className="h-3.5 w-3.5" />}
                        </button>
                      ))}
                    </div>
                  </div>
                )}
              </div>

              {authUser ? (
                <div className="flex items-center gap-1.5">
                  <button
                    onClick={() => onSelect('dashboard')}
                    className="btn-glass-pro inline-flex items-center gap-1.5 rounded-xl px-2.5 py-2 text-xs font-bold text-[#F7F7F1]"
                  >
                    <UserCircle2 className="h-4 w-4 text-[#C7FF2E]" />
                    <span className="hidden max-w-[90px] truncate sm:inline">{authUser.name}</span>
                  </button>
                  <button
                    onClick={onLogout}
                    title={t.logout}
                    className="rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] p-2 text-[#C9D0D6] hover:border-[#C7FF2E]/60 hover:text-[#C7FF2E]"
                  >
                    <LogOut className="h-3.5 w-3.5" />
                  </button>
                </div>
              ) : (
                <button
                  onClick={() => onSelect('auth')}
                  className="btn-liquid inline-flex items-center gap-1.5 rounded-xl px-3 py-2 text-xs font-extrabold text-[#0A0A0A]"
                >
                  <LogIn className="h-3.5 w-3.5" />
                  <span>{t.login}</span>
                </button>
              )}

              <button
                onClick={onReset}
                title={t.reset}
                className="btn-glass-pro hidden shrink-0 items-center justify-center rounded-xl p-2 text-[#C9D0D6] xl:flex"
              >
                <RotateCcw className="h-3.5 w-3.5 text-[#C7FF2E]" />
              </button>
            </div>
          </div>
          <div className="header-beam" />
        </div>
      </header>

      {/* MOBILE BOTTOM NATIVE-APP DOCK (< md) */}
      <nav
        aria-label="Mobile navigation"
        className="mobile-bottom-dock fixed inset-x-0 bottom-0 z-40 md:hidden"
      >
        <div className="no-scrollbar flex items-center gap-1 overflow-x-auto px-2 pt-1.5">
          {navItems.map((item) => {
            const Icon = item.icon;
            const active = activeTab === item.id;
            const badge =
              item.id === 'inbox' ? attentionCount : item.id === 'booking' ? queuedCount : 0;
            return (
              <button
                key={item.id}
                onClick={() => onSelect(item.id)}
                className={`relative flex min-w-[64px] flex-1 flex-col items-center gap-0.5 rounded-xl px-2 py-1.5 text-[10px] font-semibold transition ${
                  active ? 'bg-[#C7FF2E] font-extrabold text-[#0A0A0A]' : 'text-[#C9D0D6]'
                }`}
              >
                <Icon className="h-4 w-4 shrink-0" />
                <span className="truncate">{item.label}</span>
                {badge > 0 && (
                  <span
                    className={`absolute right-1.5 top-0.5 inline-flex min-w-[15px] items-center justify-center rounded-full px-1 text-[9px] font-bold leading-tight ${
                      active ? 'bg-[#0A0A0A] text-[#C7FF2E]' : 'bg-[#C7FF2E] text-[#0A0A0A]'
                    }`}
                  >
                    {badge}
                  </span>
                )}
              </button>
            );
          })}
        </div>
      </nav>
    </>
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
import { useLanguage } from '../data/i18n';
import { BrandLogo } from './BrandLogo';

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
              <span className="truncate">{t.heroBadge}</span>
            </div>

            <h1 className="mt-5 text-[2rem] font-extrabold leading-[1.09] tracking-tight text-[#F7F7F1] sm:text-5xl lg:text-6xl">
              {t.heroTitleStart}{' '}
              <span className="text-aurora">{t.heroTitleHighlight}</span>
            </h1>

            <p className="mt-4 max-w-2xl text-sm leading-relaxed text-[#C9D0D6] sm:mt-5 sm:text-lg">
              {t.heroDesc}
            </p>

            <div className="mt-7 flex flex-col gap-3 sm:mt-8 sm:flex-row sm:flex-wrap sm:items-center">
              <button
                onClick={onFreeDemo}
                className="btn-liquid group inline-flex w-full items-center justify-center gap-2 rounded-2xl px-6 py-3.5 text-sm font-extrabold text-[#0A0A0A] sm:w-auto sm:px-7"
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
      <section className="relative border-y border-[#C9D0D6]/12 bg-[#F7F7F1]/[0.018] backdrop-blur-md">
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
      <section className="border-y border-[#C9D0D6]/12 bg-[#F7F7F1]/[0.015] backdrop-blur-md">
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
                12 Languages • Mobile-First • Meta WhatsApp API ready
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
      </footer>
    </div>
  );
}
OPX_EOF

echo "7/7 Wiring LanguageProvider, ScrollProgress, RevealObserver & AuthView in main.tsx & App.tsx..."
cat << 'OPX_EOF' > src/main.tsx
import { StrictMode } from 'react';
import { createRoot } from 'react-dom/client';
import { LanguageProvider } from './data/i18n';
import App from './App';
import './index.css';

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <LanguageProvider>
      <App />
    </LanguageProvider>
  </StrictMode>
);
OPX_EOF

cat << 'OPX_EOF' > src/App.tsx
import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import type {
  AppDataSnapshot,
  AuthUser,
  BookingStatus,
  ChatActionButton,
  DueItem,
  MenuItem,
  OrderItem,
  OrderStatus,
  PaidStatus,
  QueuedMessage,
  ServiceItem,
  StoredAccount,
  ToastItem,
  ViewTab,
} from './types';
import { calcAdvance, formatBDT } from './data/seed';
import { buildWhatsAppTemplate } from './data/templates';
import { runAIAgent } from './data/aiEngine';
import {
  dispatchWhatsAppMessageMock,
  genId,
  loadSnapshot,
  nowLabel,
  resetSnapshot,
  saveSnapshot,
} from './data/repository';
import { useRevealOnScroll, useScrollProgress } from './hooks/useSmoothMotion';
import { Navbar } from './components/Navbar';
import { LuxuryBackground } from './components/LuxuryBackground';
import { ToastContainer } from './components/ToastContainer';
import { LandingView } from './components/LandingView';
import { DashboardView } from './components/DashboardView';
import { InboxCrmView } from './components/InboxCrmView';
import { BookingView } from './components/BookingView';
import { OrdersView } from './components/OrdersView';
import { AgentSetupView } from './components/AgentSetupView';
import { WebsiteQrView } from './components/WebsiteQrView';
import { ReportsView } from './components/ReportsView';
import { AuthView } from './components/AuthView';

const AUTH_USER_KEY = 'opareex_auth_user_v1';
const AUTH_ACCOUNTS_KEY = 'opareex_auth_accounts_v1';

function loadAuthUser(): AuthUser | null {
  try {
    const raw = window.localStorage.getItem(AUTH_USER_KEY);
    return raw ? (JSON.parse(raw) as AuthUser) : null;
  } catch {
    return null;
  }
}

function loadAccounts(): StoredAccount[] {
  try {
    const raw = window.localStorage.getItem(AUTH_ACCOUNTS_KEY);
    if (raw) return JSON.parse(raw) as StoredAccount[];
  } catch {
    // ignore
  }
  return [];
}

export function App() {
  const [state, setState] = useState<AppDataSnapshot>(() => loadSnapshot());
  const [activeTab, setActiveTab] = useState<ViewTab>('landing');
  const [toasts, setToasts] = useState<ToastItem[]>([]);
  const [authUser, setAuthUser] = useState<AuthUser | null>(() => loadAuthUser());
  const [accounts, setAccounts] = useState<StoredAccount[]>(() => loadAccounts());
  const progressRef = useRef<HTMLDivElement>(null);

  useScrollProgress(progressRef, activeTab);
  useRevealOnScroll(activeTab);

  useEffect(() => {
    saveSnapshot(state);
  }, [state]);

  useEffect(() => {
    try {
      if (authUser) window.localStorage.setItem(AUTH_USER_KEY, JSON.stringify(authUser));
      else window.localStorage.removeItem(AUTH_USER_KEY);
    } catch {
      // ignore
    }
  }, [authUser]);

  useEffect(() => {
    try {
      window.localStorage.setItem(AUTH_ACCOUNTS_KEY, JSON.stringify(accounts));
    } catch {
      // ignore
    }
  }, [accounts]);

  const dismissToast = useCallback((id: string) => {
    setToasts((prev) => prev.filter((t) => t.id !== id));
  }, []);

  const toast = useCallback(
    (title: string, description?: string, variant: ToastItem['variant'] = 'success') => {
      const id = genId('toast');
      setToasts((prev) => [...prev.slice(-3), { id, title, description, variant }]);
      window.setTimeout(() => {
        setToasts((prev) => prev.filter((t) => t.id !== id));
      }, 4000);
    },
    []
  );

  const navigate = (tab: ViewTab) => {
    setActiveTab(tab);
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const attentionCount = useMemo(
    () => state.conversations.filter((c) => c.needsAttention || c.mode === 'human').length,
    [state.conversations]
  );

  const queuedCount = useMemo(
    () => state.queuedMessages.filter((m) => m.status === 'Queued').length,
    [state.queuedMessages]
  );

  const handleReset = () => {
    setState(resetSnapshot());
    toast('Demo data reset', 'Fresh Sparkle Studio seed data restored.', 'info');
  };

  const handleLoginSuccess = (user: AuthUser) => {
    setAuthUser(user);
    toast(`Welcome back, ${user.name}!`, `Signed into ${user.businessName}.`);
    navigate('dashboard');
  };

  const handleRegisterSuccess = (account: StoredAccount) => {
    const { password: _, ...safeUser } = account;
    setAccounts((prev) => [account, ...prev]);
    setAuthUser(safeUser);
    setState((prev) => ({
      ...prev,
      business: { ...prev.business, name: account.businessName, industry: account.industry },
    }));
    toast(`Workspace created!`, `${account.businessName} is ready to demo.`);
    navigate('dashboard');
  };

  const handleLogout = () => {
    setAuthUser(null);
    toast('Signed out', 'You are back in guest preview mode.', 'info');
    navigate('landing');
  };

  const createBookingInternal = (input: {
    serviceId: string;
    dateKey: string;
    dateLabel: string;
    time: string;
    customerName: string;
    phone: string;
  }) => {
    const conflict = state.bookings.some(
      (b) =>
        b.dateKey === input.dateKey &&
        b.time === input.time &&
        b.status !== 'No-show' &&
        b.status !== 'Cancelled'
    );
    if (conflict) {
      toast('Slot unavailable', `${input.time} on ${input.dateLabel} is already booked.`, 'error');
      return null;
    }

    const svc = state.services.find((s) => s.id === input.serviceId) ?? state.services[0];
    const staffMember = state.staff.find((st) => svc.staffIds.includes(st.id)) ?? state.staff[0];
    const bookingId = genId('bk');
    const advanceAmount = calcAdvance(svc.price, state.business.advancePercent);
    const createdAt = nowLabel();

    const booking = {
      id: bookingId,
      customerName: input.customerName,
      phone: input.phone,
      serviceId: svc.id,
      serviceName: svc.name,
      staffName: staffMember?.name ?? 'Assigned Team',
      price: svc.price,
      durationMin: svc.durationMin,
      advanceAmount,
      advancePaid: false,
      dateKey: input.dateKey,
      dateLabel: input.dateLabel,
      time: input.time,
      status: 'Confirmed' as const,
      createdAt,
    };

    const newReminders: QueuedMessage[] = [
      {
        id: genId('q'),
        bookingId,
        type: 'confirmation',
        customerName: input.customerName,
        phone: input.phone,
        scheduledFor: 'Immediate',
        status: 'Queued',
        body: buildWhatsAppTemplate('confirmation', state.business, {
          name: input.customerName,
          service: svc.name,
          date: input.dateLabel,
          time: input.time,
        }),
        createdAt,
      },
      {
        id: genId('q'),
        bookingId,
        type: 'reminder_1d',
        customerName: input.customerName,
        phone: input.phone,
        scheduledFor: `1 day before ${input.time}`,
        status: 'Queued',
        body: buildWhatsAppTemplate('reminder_1d', state.business, {
          name: input.customerName,
          service: svc.name,
          time: input.time,
        }),
        createdAt,
      },
      {
        id: genId('q'),
        bookingId,
        type: 'reminder_2h',
        customerName: input.customerName,
        phone: input.phone,
        scheduledFor: `2 hrs before ${input.time} (${input.dateLabel})`,
        status: 'Queued',
        body: buildWhatsAppTemplate('reminder_2h', state.business, {
          name: input.customerName,
          time: input.time,
        }),
        createdAt,
      },
    ];

    setState((prev) => ({
      ...prev,
      bookings: [booking, ...prev.bookings],
      queuedMessages: [...newReminders, ...prev.queuedMessages],
      followUpsSent: prev.followUpsSent + 1,
    }));

    toast(
      `Booked for ${input.customerName}`,
      `${svc.name} • ${input.dateLabel} ${input.time}. 3 WhatsApp reminders queued.`
    );
    return booking;
  };

  const createOrderInternal = (input: {
    customerName: string;
    phone: string;
    itemName: string;
    variant: string;
    qty: number;
    unitPrice: number;
    address: string;
    paymentMethod: 'bKash' | 'Nagad';
    source: OrderItem['source'];
  }) => {
    const nextNum = 1041 + state.orders.length;
    const orderNumber = `#${nextNum}`;
    const totalAmount = input.qty * input.unitPrice;
    const advanceAmount = calcAdvance(totalAmount, state.business.advancePercent);
    const paymentLink = `${state.business.paymentLinkBase}/${nextNum}`;
    const orderId = genId('ord');
    const createdAt = nowLabel();

    const newOrder: OrderItem = {
      id: orderId,
      orderNumber,
      customerName: input.customerName,
      phone: input.phone,
      itemName: input.itemName,
      variant: input.variant,
      qty: input.qty,
      totalAmount,
      advanceAmount,
      address: input.address,
      paidStatus: 'Unpaid',
      orderStatus: 'New',
      paymentMethod: input.paymentMethod,
      paymentLink,
      createdAt,
      source: input.source,
    };

    const confirmMsg: QueuedMessage = {
      id: genId('q'),
      orderId,
      type: 'order_confirm',
      customerName: input.customerName,
      phone: input.phone,
      scheduledFor: 'Immediate',
      status: 'Queued',
      body: buildWhatsAppTemplate('order_confirm', state.business, {
        name: input.customerName,
        orderNumber,
        itemName: input.itemName,
        variant: input.variant,
        amount: totalAmount,
        paymentLink,
      }),
      createdAt,
    };

    setState((prev) => ({
      ...prev,
      orders: [newOrder, ...prev.orders],
      queuedMessages: [confirmMsg, ...prev.queuedMessages],
    }));
    toast(`Order ${orderNumber} created`, `${input.itemName} • ${formatBDT(totalAmount)}`);
    return newOrder;
  };

  const handleUpdateBookingStatus = (id: string, status: BookingStatus) => {
    const target = state.bookings.find((b) => b.id === id);
    if (!target) return;

    setState((prev) => {
      const nextBookings = prev.bookings.map((b) => (b.id === id ? { ...b, status } : b));
      let nextQueue = prev.queuedMessages;
      if (status === 'Done') {
        const exists = prev.queuedMessages.some(
          (m) => m.bookingId === id && m.type === 'review_request'
        );
        if (!exists) {
          nextQueue = [
            {
              id: genId('q'),
              bookingId: id,
              type: 'review_request',
              customerName: target.customerName,
              phone: target.phone,
              scheduledFor: 'Post-service (Ready)',
              status: 'Queued',
              body: buildWhatsAppTemplate('review_request', prev.business, {
                name: target.customerName,
              }),
              createdAt: nowLabel(),
            },
            ...prev.queuedMessages,
          ];
        }
      }
      return { ...prev, bookings: nextBookings, queuedMessages: nextQueue };
    });

    if (status === 'Done') {
      toast('Marked Done + Review queued ⭐', `Google review link queued for ${target.customerName}.`, 'info');
    } else if (status === 'No-show' || status === 'Cancelled') {
      toast(`Booking ${status}`, `${target.time} on ${target.dateLabel} is open again.`, 'warning');
    } else {
      toast(`Booking ${status}`, `${target.customerName}'s appointment updated.`);
    }
  };

  const handleMarkAdvancePaid = (id: string) => {
    setState((prev) => ({
      ...prev,
      bookings: prev.bookings.map((b) =>
        b.id === id
          ? { ...b, advancePaid: true, status: b.status === 'Pending' ? 'Confirmed' : b.status }
          : b
      ),
    }));
    toast('Advance payment marked paid');
  };

  const handleSendDueReminder = (due: DueItem) => {
    const msg: QueuedMessage = {
      id: genId('q'),
      dueId: due.id,
      type: 'due_reminder',
      customerName: due.customerName,
      phone: due.phone,
      scheduledFor: 'Ready to send',
      status: 'Queued',
      body: buildWhatsAppTemplate('due_reminder', state.business, {
        name: due.customerName,
        amount: due.amount,
      }),
      createdAt: nowLabel(),
    };
    setState((prev) => ({
      ...prev,
      queuedMessages: [msg, ...prev.queuedMessages],
      pastDues: prev.pastDues.map((d) =>
        d.id === due.id ? { ...d, lastRemindedAt: 'Just now' } : d
      ),
      followUpsSent: prev.followUpsSent + 1,
    }));
    toast('Due reminder queued', `${formatBDT(due.amount)} bKash reminder ready.`, 'warning');
  };

  const handleSendQueued = async (id: string) => {
    const target = state.queuedMessages.find((m) => m.id === id);
    if (!target || target.status === 'Sent') return;
    await dispatchWhatsAppMessageMock({
      to: target.phone,
      body: target.body,
      templateType: target.type,
    });
    setState((prev) => ({
      ...prev,
      queuedMessages: prev.queuedMessages.map((m) =>
        m.id === id ? { ...m, status: 'Sent', sentAt: nowLabel() } : m
      ),
    }));
    toast('Sent (Mock Meta API)', `Delivered to ${target.customerName}.`);
  };

  const handleSendAllQueued = () => {
    const count = state.queuedMessages.filter((m) => m.status === 'Queued').length;
    if (!count) return;
    setState((prev) => ({
      ...prev,
      queuedMessages: prev.queuedMessages.map((m) =>
        m.status === 'Queued' ? { ...m, status: 'Sent', sentAt: nowLabel() } : m
      ),
    }));
    toast(`${count} messages sent (Mock)`, 'All queued WhatsApp messages marked Sent.');
  };

  const handleToggleMode = (convId: string) => {
    setState((prev) => ({
      ...prev,
      conversations: prev.conversations.map((c) =>
        c.id === convId
          ? {
              ...c,
              mode: c.mode === 'ai' ? 'human' : 'ai',
              needsAttention: c.mode === 'ai' ? c.needsAttention : false,
            }
          : c
      ),
    }));
    toast('Chat mode updated', undefined, 'info');
  };

  const handleInboxSend = (
    convId: string,
    text: string,
    asSender: 'customer' | 'human',
    attachmentType?: 'voice' | 'photo'
  ) => {
    const conv = state.conversations.find((c) => c.id === convId);
    if (!conv) return;

    const newMsg = {
      id: genId('cm'),
      sender: asSender,
      text,
      time: nowLabel(),
      attachmentType,
      attachmentLabel:
        attachmentType === 'voice' ? 'Voice note' : attachmentType === 'photo' ? 'Photo' : undefined,
    };

    if (asSender === 'human') {
      setState((prev) => ({
        ...prev,
        conversations: prev.conversations.map((c) =>
          c.id === convId
            ? {
                ...c,
                mode: 'human',
                needsAttention: false,
                lastMessageTime: 'Just now',
                messages: [...c.messages, newMsg],
              }
            : c
        ),
      }));
      toast('Team reply sent (Mock)');
      return;
    }

    if (conv.mode === 'ai') {
      const res = runAIAgent({
        text,
        attachmentType,
        business: state.business,
        rules: state.rules,
        services: state.services,
        bookings: state.bookings,
      });
      const aiMsg = {
        id: genId('cm-ai'),
        sender: 'ai' as const,
        text: res.reply,
        time: nowLabel(),
        language: res.language,
        buttons: res.buttons,
      };
      setState((prev) => ({
        ...prev,
        aiRepliesUsed: prev.aiRepliesUsed + 1,
        conversations: prev.conversations.map((c) =>
          c.id === convId
            ? {
                ...c,
                language: res.language,
                mode: res.escalate ? 'human' : c.mode,
                needsAttention: Boolean(res.escalate),
                handoffSummary: res.handoffSummary || c.handoffSummary,
                lastMessageTime: 'Just now',
                messages: [...c.messages, newMsg, aiMsg],
              }
            : c
        ),
      }));
      if (res.escalate) toast('Human handoff triggered!', res.handoffSummary, 'warning');
    } else {
      setState((prev) => ({
        ...prev,
        conversations: prev.conversations.map((c) =>
          c.id === convId
            ? { ...c, needsAttention: true, lastMessageTime: 'Just now', messages: [...c.messages, newMsg] }
            : c
        ),
      }));
      toast('New customer message', 'AI is paused (Human Mode active).', 'info');
    }
  };

  const handleInboxActionButton = (convId: string, btn: ChatActionButton) => {
    const conv = state.conversations.find((c) => c.id === convId);
    if (!conv) return;
    if (btn.kind === 'slot' && btn.payload.serviceId && btn.payload.dateKey && btn.payload.time) {
      const bk = createBookingInternal({
        serviceId: btn.payload.serviceId,
        dateKey: btn.payload.dateKey,
        dateLabel: btn.payload.dateLabel || btn.payload.dateKey,
        time: btn.payload.time,
        customerName: conv.customerName,
        phone: conv.phone,
      });
      if (bk) {
        const confirmText = buildWhatsAppTemplate('confirmation', state.business, {
          name: conv.customerName,
          service: bk.serviceName,
          date: bk.dateLabel,
          time: bk.time,
        });
        setState((prev) => ({
          ...prev,
          conversations: prev.conversations.map((c) =>
            c.id === convId
              ? {
                  ...c,
                  messages: [
                    ...c.messages,
                    { id: genId('cm'), sender: 'customer', text: btn.label, time: nowLabel() },
                    { id: genId('cm-ai'), sender: 'ai', text: confirmText, time: nowLabel() },
                  ],
                }
              : c
          ),
        }));
      }
      return;
    }
    if (btn.kind === 'confirm_order' && btn.payload.itemName && btn.payload.price) {
      const ord = createOrderInternal({
        customerName: conv.customerName,
        phone: conv.phone,
        itemName: btn.payload.itemName,
        variant: btn.payload.variant || 'Standard',
        qty: 1,
        unitPrice: btn.payload.price,
        address: btn.payload.address || 'Dhaka',
        paymentMethod: 'bKash',
        source: 'WhatsApp AI',
      });
      const text = buildWhatsAppTemplate('order_confirm', state.business, {
        name: conv.customerName,
        orderNumber: ord.orderNumber,
        itemName: ord.itemName,
        variant: ord.variant,
        amount: ord.totalAmount,
        paymentLink: ord.paymentLink,
      });
      setState((prev) => ({
        ...prev,
        conversations: prev.conversations.map((c) =>
          c.id === convId
            ? {
                ...c,
                messages: [
                  ...c.messages,
                  { id: genId('cm'), sender: 'customer', text: btn.label, time: nowLabel() },
                  { id: genId('cm-ai'), sender: 'ai', text, time: nowLabel() },
                ],
              }
            : c
        ),
      }));
      return;
    }
    handleInboxSend(convId, btn.payload.text || btn.label, 'customer');
  };

  const handleSendOrderPaymentLink = (order: OrderItem) => {
    const msg: QueuedMessage = {
      id: genId('q'),
      orderId: order.id,
      type: 'order_confirm',
      customerName: order.customerName,
      phone: order.phone,
      scheduledFor: 'Immediate',
      status: 'Queued',
      body: buildWhatsAppTemplate('order_confirm', state.business, {
        name: order.customerName,
        orderNumber: order.orderNumber,
        itemName: order.itemName,
        variant: order.variant,
        amount: order.totalAmount,
        paymentLink: order.paymentLink,
      }),
      createdAt: nowLabel(),
    };
    setState((prev) => ({ ...prev, queuedMessages: [msg, ...prev.queuedMessages] }));
    toast('Payment link queued', `bKash/Nagad link sent to queue for ${order.orderNumber}.`);
  };

  return (
    <div className="relative min-h-[100dvh] text-[#F7F7F1]">
      {/* GPU Scroll Progress Hairline */}
      <div ref={progressRef} className="scroll-progress-bar" />

      <LuxuryBackground />

      <Navbar
        activeTab={activeTab}
        onSelect={navigate}
        attentionCount={attentionCount}
        queuedCount={queuedCount}
        onReset={handleReset}
        authUser={authUser}
        onLogout={handleLogout}
      />

      {/* Safe bottom padding on phones so fixed bottom dock never overlaps content */}
      <main key={activeTab} className="relative z-10 animate-view-enter pb-28 md:pb-16">
        {activeTab === 'landing' && (
          <LandingView
            onNavigate={navigate}
            onFreeDemo={() => {
              toast('Live demo ready', 'Try Test Chat in AI Setup or sign in for your workspace.', 'info');
              navigate('agent');
            }}
          />
        )}

        {activeTab === 'auth' && (
          <AuthView
            existingAccounts={accounts}
            onLoginSuccess={handleLoginSuccess}
            onRegisterSuccess={handleRegisterSuccess}
            onForgotPassword={() =>
              toast('Demo reset info', 'Use 1-Click Demo Login or create a new account.', 'info')
            }
          />
        )}

        {activeTab === 'dashboard' && (
          <DashboardView
            business={state.business}
            bookings={state.bookings}
            orders={state.orders}
            pastDues={state.pastDues}
            conversations={state.conversations}
            aiRepliesUsed={state.aiRepliesUsed}
            onNavigate={navigate}
          />
        )}

        {activeTab === 'inbox' && (
          <InboxCrmView
            conversations={state.conversations}
            onToggleMode={handleToggleMode}
            onSendMessage={handleInboxSend}
            onClickActionButton={handleInboxActionButton}
            onUpdateNotes={(id, notes) =>
              setState((prev) => ({
                ...prev,
                conversations: prev.conversations.map((c) => (c.id === id ? { ...c, notes } : c)),
              }))
            }
            onAddTag={(id, tag) =>
              setState((prev) => ({
                ...prev,
                conversations: prev.conversations.map((c) =>
                  c.id === id && !c.tags.includes(tag) ? { ...c, tags: [...c.tags, tag] } : c
                ),
              }))
            }
            onRemoveTag={(id, tag) =>
              setState((prev) => ({
                ...prev,
                conversations: prev.conversations.map((c) =>
                  c.id === id ? { ...c, tags: c.tags.filter((t) => t !== tag) } : c
                ),
              }))
            }
          />
        )}

        {activeTab === 'booking' && (
          <BookingView
            business={state.business}
            services={state.services}
            staff={state.staff}
            bookings={state.bookings}
            pastDues={state.pastDues}
            queuedMessages={state.queuedMessages}
            onCreateQuickBooking={(inp) => Boolean(createBookingInternal(inp))}
            onUpdateStatus={handleUpdateBookingStatus}
            onMarkAdvancePaid={handleMarkAdvancePaid}
            onSendDueReminder={handleSendDueReminder}
            onSendQueued={handleSendQueued}
            onSendAllQueued={handleSendAllQueued}
          />
        )}

        {activeTab === 'orders' && (
          <OrdersView
            orders={state.orders}
            onCreateOrder={(inp) => createOrderInternal({ ...inp, source: 'Manual' })}
            onUpdatePaidStatus={(id: string, paidStatus: PaidStatus) => {
              setState((prev) => ({
                ...prev,
                orders: prev.orders.map((o) => (o.id === id ? { ...o, paidStatus } : o)),
              }));
              toast(`Order payment: ${paidStatus}`);
            }}
            onUpdateOrderStatus={(id: string, orderStatus: OrderStatus) => {
              setState((prev) => ({
                ...prev,
                orders: prev.orders.map((o) => (o.id === id ? { ...o, orderStatus } : o)),
              }));
              toast(`Order status: ${orderStatus}`, undefined, 'info');
            }}
            onSendPaymentLink={handleSendOrderPaymentLink}
          />
        )}

        {activeTab === 'agent' && (
          <AgentSetupView
            business={state.business}
            rules={state.rules}
            services={state.services}
            bookings={state.bookings}
            onUpdateBusiness={(business) => setState((prev) => ({ ...prev, business }))}
            onUpdateRules={(rules) => {
              setState((prev) => ({ ...prev, rules }));
              toast('Escalation rule updated', undefined, 'info');
            }}
            onAddService={(svc: Omit<ServiceItem, 'id' | 'staffIds'>) => {
              setState((prev) => ({
                ...prev,
                services: [
                  ...prev.services,
                  { ...svc, id: genId('svc'), staffIds: [prev.staff[0]?.id || 'st-1'] },
                ],
              }));
              toast('Service added to AI knowledge base', svc.name);
            }}
            onDeleteService={(id) => {
              setState((prev) => ({
                ...prev,
                services: prev.services.filter((s) => s.id !== id),
              }));
              toast('Service removed', undefined, 'warning');
            }}
            onAiReplyUsed={() =>
              setState((prev) => ({ ...prev, aiRepliesUsed: prev.aiRepliesUsed + 1 }))
            }
            onTestBookSlot={(btn) => {
              if (!btn.payload.serviceId || !btn.payload.dateKey || !btn.payload.time) {
                return 'Please pick a valid slot button.';
              }
              const bk = createBookingInternal({
                serviceId: btn.payload.serviceId,
                dateKey: btn.payload.dateKey,
                dateLabel: btn.payload.dateLabel || btn.payload.dateKey,
                time: btn.payload.time,
                customerName: authUser?.name || 'Demo Test User',
                phone: authUser?.phone || '01700-112233',
              });
              if (!bk) {
                return 'Sorry, that slot was just booked! Please choose another open time.';
              }
              return buildWhatsAppTemplate('confirmation', state.business, {
                name: bk.customerName,
                service: bk.serviceName,
                date: bk.dateLabel,
                time: bk.time,
              });
            }}
            onTestConfirmOrder={(btn) => {
              const ord = createOrderInternal({
                customerName: authUser?.name || 'Demo Test User',
                phone: authUser?.phone || '01700-112233',
                itemName: btn.payload.itemName || 'Glow Vitamin C Serum',
                variant: btn.payload.variant || 'Standard',
                qty: 1,
                unitPrice: btn.payload.price || 1250,
                address: btn.payload.address || 'Dhanmondi, Dhaka',
                paymentMethod: 'bKash',
                source: 'WhatsApp AI',
              });
              return buildWhatsAppTemplate('order_confirm', state.business, {
                name: ord.customerName,
                orderNumber: ord.orderNumber,
                itemName: ord.itemName,
                variant: ord.variant,
                amount: ord.totalAmount,
                paymentLink: ord.paymentLink,
              });
            }}
          />
        )}

        {activeTab === 'website' && (
          <WebsiteQrView
            business={state.business}
            services={state.services}
            bookings={state.bookings}
            onPublicBook={(inp) => Boolean(createBookingInternal(inp))}
            onQrOrder={(item: MenuItem, table: string, customerName: string, phone: string) => {
              createOrderInternal({
                customerName,
                phone,
                itemName: item.name,
                variant: `${item.variant} • ${table}`,
                qty: 1,
                unitPrice: item.price,
                address: `QR Menu • ${table}, ${state.business.area}`,
                paymentMethod: 'bKash',
                source: 'QR Menu',
              });
            }}
          />
        )}

        {activeTab === 'reports' && (
          <ReportsView
            bookings={state.bookings}
            orders={state.orders}
            queuedMessages={state.queuedMessages}
            conversations={state.conversations}
            followUpsSent={state.followUpsSent}
          />
        )}
      </main>

      <ToastContainer toasts={toasts} onDismiss={dismissToast} />
    </div>
  );
}

export default App;
OPX_EOF

echo "Checking TypeScript..."
npx tsc --noEmit

echo "All upgraded! Starting ultra-smooth Opareex WhatsApp AI Agent on port 5173..."
npm run dev
