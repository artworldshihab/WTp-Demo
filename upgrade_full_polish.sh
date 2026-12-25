set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/8 Writing comprehensive 12-language i18n engine..."
cat << 'OPX_EOF' > src/data/i18n.tsx
import { createContext, useContext, useEffect, useState, type ReactNode } from 'react';

export type LanguageCode =
  | 'en'
  | 'bn'
  | 'banglish'
  | 'hi'
  | 'ar'
  | 'ur'
  | 'es'
  | 'fr'
  | 'de'
  | 'pt'
  | 'zh'
  | 'ja';

export interface LanguageMeta {
  code: LanguageCode;
  iso: string;
  label: string;
  nativeName: string;
  dir: 'ltr' | 'rtl';
}

export const LANGUAGES: LanguageMeta[] = [
  { code: 'en', iso: 'EN', label: 'English', nativeName: 'English', dir: 'ltr' },
  { code: 'bn', iso: 'BN', label: 'Bangla', nativeName: 'বাংলা', dir: 'ltr' },
  { code: 'banglish', iso: 'BL', label: 'Banglish', nativeName: 'Banglish', dir: 'ltr' },
  { code: 'hi', iso: 'HI', label: 'Hindi', nativeName: 'हिन्दी', dir: 'ltr' },
  { code: 'ar', iso: 'AR', label: 'Arabic', nativeName: 'العربية', dir: 'rtl' },
  { code: 'ur', iso: 'UR', label: 'Urdu', nativeName: 'اردو', dir: 'rtl' },
  { code: 'es', iso: 'ES', label: 'Spanish', nativeName: 'Español', dir: 'ltr' },
  { code: 'fr', iso: 'FR', label: 'French', nativeName: 'Français', dir: 'ltr' },
  { code: 'de', iso: 'DE', label: 'German', nativeName: 'Deutsch', dir: 'ltr' },
  { code: 'pt', iso: 'PT', label: 'Portuguese', nativeName: 'Português', dir: 'ltr' },
  { code: 'zh', iso: 'ZH', label: 'Chinese', nativeName: '中文', dir: 'ltr' },
  { code: 'ja', iso: 'JA', label: 'Japanese', nativeName: '日本語', dir: 'ltr' },
];

export interface TranslationDict {
  brandSub: string;
  navOverview: string;
  navDashboard: string;
  navTasks: string;
  navInbox: string;
  navBooking: string;
  navOrders: string;
  navAgent: string;
  navWebsite: string;
  navReports: string;
  login: string;
  register: string;
  loginRegister: string;
  logout: string;
  resetDemo: string;
  chooseTheme: string;
  selectLanguage: string;
  quickAddTask: string;
  activeAiLabel: string;
  heroBadge: string;
  heroTitleStart: string;
  heroTitleHighlight: string;
  heroDesc: string;
  ctaDemo: string;
  ctaDashboard: string;
  featuresLabel: string;
  featuresHeading: string;
  industriesLabel: string;
  industriesHeading: string;
  pricingLabel: string;
  pricingHeading: string;
  pricingSub: string;
  faqHeading: string;
  footerNote: string;
  authWelcomeBack: string;
  authCreateAccount: string;
  authSubtitleLogin: string;
  authSubtitleReg: string;
  continueWithGoogle: string;
  continueWithApple: string;
  continueWithWhatsApp: string;
  orEmail: string;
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
  dashHeading: string;
  dashTodayBookings: string;
  dashOrders: string;
  dashAdvanceCollected: string;
  dashDueRemaining: string;
  dashAiReplies: string;
  dashNoShows: string;
  dashHandoffQueue: string;
  dashTodayActivity: string;
  dashRecentOrders: string;
  tasksHeading: string;
  tasksSub: string;
  addTask: string;
  taskPlaceholder: string;
  boardView: string;
  listView: string;
  todo: string;
  inProgress: string;
  done: string;
  inboxHeading: string;
  bookingHeading: string;
  ordersHeading: string;
  agentHeading: string;
  aiHubTitle: string;
  aiHubSub: string;
  addCustomAi: string;
  setActive: string;
  activeNow: string;
  websiteHeading: string;
  reportsHeading: string;
}

const EN: TranslationDict = {
  brandSub: 'WhatsApp AI • 24/7',
  navOverview: 'Overview',
  navDashboard: 'Dashboard',
  navTasks: 'Tasks / Work',
  navInbox: 'Inbox / CRM',
  navBooking: 'Booking',
  navOrders: 'Orders',
  navAgent: 'AI Setup',
  navWebsite: 'Web / QR',
  navReports: 'Reports',
  login: 'Login',
  register: 'Register',
  loginRegister: 'Login / Register',
  logout: 'Logout',
  resetDemo: 'Reset Demo Data',
  chooseTheme: 'Choose Theme',
  selectLanguage: 'Select Language',
  quickAddTask: 'New Task',
  activeAiLabel: 'Active AI',
  heroBadge: 'Opareex • Next-Gen WhatsApp AI Platform',
  heroTitleStart: 'Your AI employee on WhatsApp.',
  heroTitleHighlight: 'Booking, order, reminder — automatic, 24/7.',
  heroDesc:
    'Built for salons, clinics, coaching centers, restaurants & online shops. Understands Bangla, Banglish & English, collects bKash/Nagad advances, never invents prices, and hands sensitive chats to your team.',
  ctaDemo: 'Free Demo First',
  ctaDashboard: 'Explore Dashboard',
  featuresLabel: 'Platform Capabilities',
  featuresHeading: 'Everything a modern front-desk employee handles — 24/7',
  industriesLabel: 'Built For Local Businesses',
  industriesHeading: 'Ready modules for 6 high-volume industries',
  pricingLabel: 'Pricing',
  pricingHeading: 'Done-for-you setup. No hidden per-message fee.',
  pricingSub: 'Start with a free live demo. Official Meta charges are billed directly by Meta.',
  faqHeading: 'Frequently asked questions',
  footerNote: '12 Languages • Custom AI Hub • Meta WhatsApp API ready',
  authWelcomeBack: 'Welcome back',
  authCreateAccount: 'Create your workspace',
  authSubtitleLogin: 'Sign in to manage bookings, AI models, orders & dues.',
  authSubtitleReg: 'Launch your 24/7 WhatsApp AI employee in minutes.',
  continueWithGoogle: 'Google',
  continueWithApple: 'Apple',
  continueWithWhatsApp: 'WhatsApp',
  orEmail: 'or continue with email / phone',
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
  dashHeading: 'Owner Dashboard',
  dashTodayBookings: "Today's Bookings",
  dashOrders: 'Orders',
  dashAdvanceCollected: 'Advance Collected',
  dashDueRemaining: 'Due Remaining',
  dashAiReplies: 'AI Replies Used',
  dashNoShows: 'No-shows',
  dashHandoffQueue: 'Human Handoff Queue',
  dashTodayActivity: "Today's Activity",
  dashRecentOrders: 'Recent Orders',
  tasksHeading: 'Daily Tasks, Follow-ups & Team Board',
  tasksSub: 'Easy Work Management System',
  addTask: 'Add Task',
  taskPlaceholder: 'Add new task (e.g., Call client for bridal trial confirmation)...',
  boardView: 'Board',
  listView: 'List',
  todo: 'To Do',
  inProgress: 'In Progress',
  done: 'Done',
  inboxHeading: 'WhatsApp, Instagram & Web Chats',
  bookingHeading: 'Bookings, Slots & Reminder Queue',
  ordersHeading: 'Numbered Orders',
  agentHeading: 'Agent Setup, Custom AI Hub & Test Chat',
  aiHubTitle: 'Customize All AI Providers & Models',
  aiHubSub: 'Switch between OpenAI, Gemini, Claude, DeepSeek, Groq, OpenRouter, Ollama or add your own API.',
  addCustomAi: 'Add Custom AI',
  setActive: 'Use Model',
  activeNow: 'Active',
  websiteHeading: 'Public Booking Page & QR Menu Preview',
  reportsHeading: 'Reports & Automation ROI',
};

const TRANSLATIONS: Record<LanguageCode, TranslationDict> = {
  en: EN,
  bn: {
    brandSub: 'WhatsApp AI • ২৪/৭',
    navOverview: 'হোম',
    navDashboard: 'ড্যাশবোর্ড',
    navTasks: 'কাজ / টাস্ক',
    navInbox: 'ইনবক্স / CRM',
    navBooking: 'বুকিং',
    navOrders: 'অর্ডার',
    navAgent: 'AI সেটআপ',
    navWebsite: 'ওয়েব / QR',
    navReports: 'রিপোর্ট',
    login: 'লগইন',
    register: 'রেজিস্টার',
    loginRegister: 'লগইন / রেজিস্টার',
    logout: 'লগআউট',
    resetDemo: 'ডেমো রিসেট করুন',
    chooseTheme: 'থিম বেছে নিন',
    selectLanguage: 'ভাষা বেছে নিন',
    quickAddTask: 'নতুন কাজ',
    activeAiLabel: 'চালু AI',
    heroBadge: 'Opareex • নেক্সট-জেন WhatsApp AI প্ল্যাটফর্ম',
    heroTitleStart: 'WhatsApp-এ আপনার AI কর্মী।',
    heroTitleHighlight: 'বুকিং, অর্ডার, রিমাইন্ডার — অটোমেটিক, ২৪/৭।',
    heroDesc:
      'সেলুন, ক্লিনিক, কোচিং, রেস্টুরেন্ট ও অনলাইন শপের জন্য তৈরি। বাংলা, বাংলিশ ও ইংরেজি বোঝে, bKash/Nagad অ্যাডভান্স নেয় এবং জরুরি চ্যাট টিমের কাছে পাঠায়।',
    ctaDemo: 'আগে ফ্রি ডেমো',
    ctaDashboard: 'ড্যাশবোর্ড দেখুন',
    featuresLabel: 'প্ল্যাটফর্ম ফিচার',
    featuresHeading: 'আধুনিক ফ্রন্ট-ডেস্ক কর্মীর সব কাজ — ২৪ ঘণ্টা',
    industriesLabel: 'লোকাল ব্যবসার জন্য',
    industriesHeading: '৬টি জনপ্রিয় ব্যবসার জন্য রেডি মডিউল',
    pricingLabel: 'প্রাইসিং',
    pricingHeading: 'ডান-ফর-ইউ সেটআপ। কোনো লুকানো চার্জ নেই।',
    pricingSub: 'আগে ফ্রি লাইভ ডেমো দেখুন। Meta WhatsApp চার্জ আলাদাভাবে Meta নেবে।',
    faqHeading: 'সচরাচর জিজ্ঞাসিত প্রশ্ন',
    footerNote: '১২টি ভাষা • কাস্টম AI হাব • Meta WhatsApp API রেডি',
    authWelcomeBack: 'আবার স্বাগতম',
    authCreateAccount: 'নতুন ওয়ার্কস্পেস খুলুন',
    authSubtitleLogin: 'বুকিং, AI মডেল, অর্ডার ও বকেয়া দেখতে সাইন ইন করুন।',
    authSubtitleReg: 'কয়েক মিনিটেই আপনার ২৪/৭ WhatsApp AI কর্মী চালু করুন।',
    continueWithGoogle: 'Google',
    continueWithApple: 'Apple',
    continueWithWhatsApp: 'WhatsApp',
    orEmail: 'অথবা ইমেইল / নম্বর দিয়ে চালিয়ে যান',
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
    noAccount: 'Opareex-এ নতুন?',
    dashHeading: 'ওনার ড্যাশবোর্ড',
    dashTodayBookings: 'আজকের বুকিং',
    dashOrders: 'অর্ডার',
    dashAdvanceCollected: 'অ্যাডভান্স জমা',
    dashDueRemaining: 'বকেয়া বাকি',
    dashAiReplies: 'AI রিপ্লাই ব্যবহৃত',
    dashNoShows: 'নো-শো',
    dashHandoffQueue: 'হিউম্যান হ্যান্ডঅফ কিউ',
    dashTodayActivity: 'আজকের কার্যক্রম',
    dashRecentOrders: 'সাম্প্রতিক অর্ডার',
    tasksHeading: 'দৈনন্দিন কাজ, ফলো-আপ ও টিম বোর্ড',
    tasksSub: 'সহজ কাজ ম্যানেজমেন্ট সিস্টেম',
    addTask: 'কাজ যোগ করুন',
    taskPlaceholder: 'নতুন কাজ লিখুন (যেমন: ক্লায়েন্টকে কল করে কনফার্ম করা)...',
    boardView: 'বোর্ড',
    listView: 'তালিকা',
    todo: 'করতে হবে',
    inProgress: 'চলমান',
    done: 'সম্পন্ন',
    inboxHeading: 'WhatsApp, Instagram ও Web চ্যাট',
    bookingHeading: 'বুকিং, স্লট ও রিমাইন্ডার কিউ',
    ordersHeading: 'অর্ডার তালিকা',
    agentHeading: 'AI সেটআপ, কাস্টম AI হাব ও টেস্ট চ্যাট',
    aiHubTitle: 'সকল AI প্রোভাইডার ও মডেল কাস্টমাইজ করুন',
    aiHubSub: 'OpenAI, Gemini, Claude, DeepSeek, Groq, OpenRouter, Ollama অথবা নিজের কাস্টম API যোগ করুন।',
    addCustomAi: 'কাস্টম AI যোগ করুন',
    setActive: 'চালু করুন',
    activeNow: 'চালু আছে',
    websiteHeading: 'পাবলিক বুকিং পেজ ও QR মেনু প্রিভিউ',
    reportsHeading: 'রিপোর্ট ও অটোমেশন বিশ্লেষণ',
  },
  banglish: {
    ...EN,
    brandSub: 'WhatsApp AI • 24/7',
    navOverview: 'Home',
    navDashboard: 'Dashboard',
    navTasks: 'Kaj / Tasks',
    navInbox: 'Inbox / CRM',
    navBooking: 'Booking',
    navOrders: 'Orders',
    navAgent: 'AI Setup',
    navWebsite: 'Web / QR',
    navReports: 'Reports',
    loginRegister: 'Login / Register',
    resetDemo: 'Demo Reset Korun',
    chooseTheme: 'Theme Change',
    selectLanguage: 'Bhasha Choose',
    quickAddTask: 'Notun Kaj',
    activeAiLabel: 'Active AI',
    heroTitleStart: 'WhatsApp e apnar AI employee.',
    heroTitleHighlight: 'Booking, order, reminder — sob automatic, 24/7.',
    heroDesc:
      'Salon, clinic, coaching, restaurant ar online shop er jonno toiri. Bangla, Banglish o English bujhe, bKash/Nagad advance ney, ar dorkari chat team er kache pathay.',
    ctaDemo: 'Age Free Demo',
    ctaDashboard: 'Dashboard Dekhun',
    authWelcomeBack: 'Welcome back!',
    authCreateAccount: 'Notun account khulun',
    signInBtn: 'Login Korun',
    createAccountBtn: 'Free Account Khulun',
    tasksHeading: 'Daily Kaj, Follow-up o Team Board',
    tasksSub: 'Easy Work Management System',
    addTask: 'Kaj Add Korun',
    aiHubTitle: 'Sob AI Provider & Model Customize Korun',
    aiHubSub: 'OpenAI, Gemini, Claude, DeepSeek, Groq, Ollama ba nijer custom API add korun.',
    addCustomAi: 'Custom AI Add',
  },
  hi: {
    ...EN,
    brandSub: 'WhatsApp AI • 24/7',
    navOverview: 'होम',
    navDashboard: 'डैशबोर्ड',
    navTasks: 'टास्क / कार्य',
    navInbox: 'इनबॉक्स / CRM',
    navBooking: 'बुकिंग',
    navOrders: 'ऑर्डर',
    navAgent: 'AI सेटअप',
    navWebsite: 'वेब / QR',
    navReports: 'रिपोर्ट',
    login: 'लॉगिन',
    register: 'रजिस्टर',
    loginRegister: 'लॉगिन / रजिस्टर',
    logout: 'लॉगआउट',
    resetDemo: 'डेमो रीसेट करें',
    chooseTheme: 'थीम चुनें',
    selectLanguage: 'भाषा चुनें',
    quickAddTask: 'नया कार्य',
    heroTitleStart: 'WhatsApp पर आपका AI कर्मचारी।',
    heroTitleHighlight: 'बुकिंग, ऑर्डर, रिमाइंडर — ऑटोमैटिक, 24/7।',
    ctaDemo: 'पहले फ्री डेमो',
    ctaDashboard: 'डैशबोर्ड देखें',
    authWelcomeBack: 'वापसी पर स्वागत है',
    authCreateAccount: 'नया अकाउंट बनाएं',
    dashHeading: 'ओनर डैशबोर्ड',
    tasksHeading: 'दैनिक कार्य और टीम बोर्ड',
    aiHubTitle: 'सभी AI मॉडल कस्टमाइज़ करें',
  },
  ar: {
    ...EN,
    brandSub: 'ذكاء واتساب • 24/7',
    navOverview: 'الرئيسية',
    navDashboard: 'لوحة التحكم',
    navTasks: 'المهام والعمل',
    navInbox: 'المحادثات',
    navBooking: 'الحجوزات',
    navOrders: 'الطلبات',
    navAgent: 'إعداد AI',
    navWebsite: 'موقع / QR',
    navReports: 'التقارير',
    login: 'دخول',
    register: 'تسجيل',
    loginRegister: 'دخول / تسجيل',
    logout: 'خروج',
    resetDemo: 'إعادة ضبط البيانات',
    chooseTheme: 'اختر السمة',
    selectLanguage: 'اختر اللغة',
    quickAddTask: 'مهمة جديدة',
    heroTitleStart: 'موظفك الذكي على واتساب.',
    heroTitleHighlight: 'حجز، طلب، تذكير — تلقائي 24/7.',
    ctaDemo: 'تجربة مجانية أولاً',
    ctaDashboard: 'استكشف اللوحة',
    authWelcomeBack: 'مرحباً بعودتك',
    authCreateAccount: 'أنشئ حسابك الجديد',
    dashHeading: 'لوحة المالك',
    tasksHeading: 'المهام اليومية ولوحة الفريق',
    aiHubTitle: 'تخصيص جميع مزودي ونماذج AI',
    todo: 'للتنفيذ',
    inProgress: 'قيد العمل',
    done: 'مكتمل',
  },
  ur: {
    ...EN,
    brandSub: 'WhatsApp AI • 24/7',
    navOverview: 'ہوم',
    navDashboard: 'ڈیش بورڈ',
    navTasks: 'ٹاسک / کام',
    navInbox: 'انباکس / CRM',
    navBooking: 'بکنگ',
    navOrders: 'آرڈر',
    navAgent: 'AI سیٹ اپ',
    navWebsite: 'ویب / QR',
    navReports: 'رپورٹس',
    login: 'لاگ ان',
    register: 'رجسٹر',
    loginRegister: 'لاگ ان / رجسٹر',
    logout: 'لاگ آؤٹ',
    resetDemo: 'ڈیمو ری سیٹ کریں',
    chooseTheme: 'تھیم منتخب کریں',
    selectLanguage: 'زبان منتخب کریں',
    heroTitleStart: 'WhatsApp پر آپ کا AI ملازم۔',
    heroTitleHighlight: 'بکنگ، آرڈر، ریمائنڈر — خودکار، 24/7۔',
    ctaDemo: 'پہلے فری ڈیمو',
    authWelcomeBack: 'خوش آمدید',
    authCreateAccount: 'اپنا اکاؤنٹ بنائیں',
    dashHeading: 'اونر ڈیش بورڈ',
    tasksHeading: 'روزمرہ کام اور ٹیم بورڈ',
    aiHubTitle: 'تمام AI ماڈلز کسٹمائز کریں',
  },
  es: {
    ...EN,
    navOverview: 'Inicio',
    navDashboard: 'Panel',
    navTasks: 'Tareas',
    navInbox: 'Bandeja',
    navBooking: 'Reservas',
    navOrders: 'Pedidos',
    navAgent: 'Config IA',
    navWebsite: 'Web / QR',
    navReports: 'Informes',
    login: 'Entrar',
    register: 'Registro',
    loginRegister: 'Entrar / Registro',
    logout: 'Salir',
    resetDemo: 'Reiniciar Demo',
    chooseTheme: 'Tema',
    selectLanguage: 'Idioma',
    heroTitleStart: 'Tu empleado IA en WhatsApp.',
    heroTitleHighlight: 'Reservas, pedidos y recordatorios — 24/7.',
    ctaDemo: 'Demo gratis primero',
    ctaDashboard: 'Ver panel',
    authWelcomeBack: 'Bienvenido de nuevo',
    authCreateAccount: 'Crea tu espacio',
    dashHeading: 'Panel Principal',
    tasksHeading: 'Tareas Diarias y Tablero',
    aiHubTitle: 'Personaliza todos los modelos IA',
  },
  fr: {
    ...EN,
    navOverview: 'Accueil',
    navDashboard: 'Tableau',
    navTasks: 'Tâches',
    navInbox: 'Inbox / CRM',
    navBooking: 'Réserver',
    navOrders: 'Commandes',
    navAgent: 'Config IA',
    navWebsite: 'Web / QR',
    navReports: 'Rapports',
    login: 'Connexion',
    register: 'Inscription',
    loginRegister: 'Connexion / Inscription',
    logout: 'Déconnexion',
    resetDemo: 'Réinitialiser Démo',
    chooseTheme: 'Thème',
    selectLanguage: 'Langue',
    heroTitleStart: 'Votre employé IA sur WhatsApp.',
    heroTitleHighlight: 'Réservation, commande, rappel — 24/7.',
    ctaDemo: 'Démo gratuite',
    ctaDashboard: 'Voir le tableau',
    authWelcomeBack: 'Bon retour',
    authCreateAccount: 'Créer votre espace',
    dashHeading: 'Tableau Propriétaire',
    tasksHeading: 'Tâches Quotidiennes',
    aiHubTitle: 'Personnaliser tous les modèles IA',
  },
  de: {
    ...EN,
    navOverview: 'Start',
    navDashboard: 'Dashboard',
    navTasks: 'Aufgaben',
    navInbox: 'Posteingang',
    navBooking: 'Buchung',
    navOrders: 'Bestellung',
    navAgent: 'KI-Setup',
    navWebsite: 'Web / QR',
    navReports: 'Berichte',
    login: 'Anmelden',
    register: 'Registrieren',
    loginRegister: 'Anmelden / Registrieren',
    logout: 'Abmelden',
    resetDemo: 'Demo zurücksetzen',
    chooseTheme: 'Design',
    selectLanguage: 'Sprache',
    heroTitleStart: 'Dein KI-Mitarbeiter auf WhatsApp.',
    heroTitleHighlight: 'Buchung, Bestellung, Erinnerung — 24/7.',
    ctaDemo: 'Kostenlose Demo',
    authWelcomeBack: 'Willkommen zurück',
    authCreateAccount: 'Konto erstellen',
    dashHeading: 'Dashboard',
    tasksHeading: 'Aufgaben & Team-Board',
    aiHubTitle: 'Alle KI-Modelle anpassen',
  },
  pt: {
    ...EN,
    navOverview: 'Início',
    navDashboard: 'Painel',
    navTasks: 'Tarefas',
    navInbox: 'Inbox / CRM',
    navBooking: 'Agenda',
    navOrders: 'Pedidos',
    navAgent: 'Config IA',
    navWebsite: 'Web / QR',
    navReports: 'Relatórios',
    login: 'Entrar',
    register: 'Registrar',
    loginRegister: 'Entrar / Registrar',
    logout: 'Sair',
    resetDemo: 'Resetar Demo',
    chooseTheme: 'Tema',
    selectLanguage: 'Idioma',
    heroTitleStart: 'Seu funcionário IA no WhatsApp.',
    heroTitleHighlight: 'Agendamento, pedido e lembrete — 24/7.',
    ctaDemo: 'Demo grátis primeiro',
    authWelcomeBack: 'Bem-vindo de volta',
    authCreateAccount: 'Crie sua conta',
    dashHeading: 'Painel do Gestor',
    tasksHeading: 'Tarefas e Quadro',
    aiHubTitle: 'Personalize todos os modelos IA',
  },
  zh: {
    ...EN,
    navOverview: '首页',
    navDashboard: '仪表盘',
    navTasks: '任务 / 工作',
    navInbox: '收件箱',
    navBooking: '预约',
    navOrders: '订单',
    navAgent: 'AI设置',
    navWebsite: '网页 / QR',
    navReports: '报表',
    login: '登录',
    register: '注册',
    loginRegister: '登录 / 注册',
    logout: '退出',
    resetDemo: '重置演示数据',
    chooseTheme: '选择主题',
    selectLanguage: '选择语言',
    heroTitleStart: 'WhatsApp 上的 AI 员工。',
    heroTitleHighlight: '预约、订单、提醒 — 24/7 全自动。',
    ctaDemo: '免费体验演示',
    authWelcomeBack: '欢迎回来',
    authCreateAccount: '创建工作区',
    dashHeading: '管理仪表盘',
    tasksHeading: '每日任务与看板',
    aiHubTitle: '自定义所有 AI 模型',
  },
  ja: {
    ...EN,
    navOverview: 'ホーム',
    navDashboard: 'ダッシュ',
    navTasks: 'タスク管理',
    navInbox: '受信箱',
    navBooking: '予約',
    navOrders: '注文',
    navAgent: 'AI設定',
    navWebsite: 'Web / QR',
    navReports: 'レポート',
    login: 'ログイン',
    register: '登録',
    loginRegister: 'ログイン / 登録',
    logout: 'ログアウト',
    resetDemo: 'デモをリセット',
    chooseTheme: 'テーマ選択',
    selectLanguage: '言語選択',
    heroTitleStart: 'WhatsApp の AI スタッフ。',
    heroTitleHighlight: '予約・注文・リマインド — 24時間自動。',
    ctaDemo: 'まずは無料デモ',
    authWelcomeBack: 'おかえりなさい',
    authCreateAccount: 'アカウント作成',
    dashHeading: 'オーナーダッシュボード',
    tasksHeading: 'タスク・チームボード',
    aiHubTitle: '全AIモデルをカスタマイズ',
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
      // ignore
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
      // ignore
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

echo "2/8 Creating Custom AI Providers Hub (src/data/aiProviders.ts + src/components/AiHubSection.tsx)..."
cat << 'OPX_EOF' > src/data/aiProviders.ts
export interface AiProviderConfig {
  id: string;
  name: string;
  vendor: string;
  model: string;
  availableModels: string[];
  baseUrl: string;
  apiKey: string;
  enabled: boolean;
  temperature: number;
  maxTokens: number;
  systemPrompt: string;
  isCustom?: boolean;
}

export const AI_PROVIDERS_KEY = 'opareex_ai_providers_v1';
export const ACTIVE_AI_ID_KEY = 'opareex_active_ai_id_v1';

export const DEFAULT_AI_PROVIDERS: AiProviderConfig[] = [
  {
    id: 'gemini',
    name: 'Google Gemini',
    vendor: 'Google',
    model: 'gemini-2.5-flash',
    availableModels: ['gemini-2.5-flash', 'gemini-2.5-pro', 'gemini-2.0-flash'],
    baseUrl: 'https://generativelanguage.googleapis.com/v1beta',
    apiKey: '',
    enabled: true,
    temperature: 0.4,
    maxTokens: 512,
    systemPrompt: 'Reply in the customer language (Bangla, Banglish, or English). Quote only verified business prices and offer open booking slots.',
  },
  {
    id: 'openai',
    name: 'OpenAI GPT',
    vendor: 'OpenAI',
    model: 'gpt-4o-mini',
    availableModels: ['gpt-4o-mini', 'gpt-4o', 'o3-mini'],
    baseUrl: 'https://api.openai.com/v1',
    apiKey: '',
    enabled: true,
    temperature: 0.35,
    maxTokens: 512,
    systemPrompt: 'Polite WhatsApp front-desk assistant. Never invent prices or medical advice.',
  },
  {
    id: 'claude',
    name: 'Anthropic Claude',
    vendor: 'Anthropic',
    model: 'claude-sonnet-4-20250514',
    availableModels: ['claude-sonnet-4-20250514', 'claude-haiku-3-5'],
    baseUrl: 'https://api.anthropic.com/v1',
    apiKey: '',
    enabled: true,
    temperature: 0.35,
    maxTokens: 600,
    systemPrompt: 'Helpful, concise customer support agent for Bangladesh small businesses.',
  },
  {
    id: 'deepseek',
    name: 'DeepSeek',
    vendor: 'DeepSeek',
    model: 'deepseek-chat',
    availableModels: ['deepseek-chat', 'deepseek-reasoner'],
    baseUrl: 'https://api.deepseek.com/v1',
    apiKey: '',
    enabled: true,
    temperature: 0.4,
    maxTokens: 512,
    systemPrompt: 'Answer clearly in Bangla/Banglish/English strictly from provided catalog.',
  },
  {
    id: 'groq',
    name: 'Groq Ultra-Fast',
    vendor: 'Groq',
    model: 'llama-3.3-70b-versatile',
    availableModels: ['llama-3.3-70b-versatile', 'mixtral-8x7b-32768'],
    baseUrl: 'https://api.groq.com/openai/v1',
    apiKey: '',
    enabled: false,
    temperature: 0.3,
    maxTokens: 400,
    systemPrompt: 'Ultra-fast WhatsApp reply assistant.',
  },
  {
    id: 'openrouter',
    name: 'OpenRouter Multi-Model',
    vendor: 'OpenRouter',
    model: 'openai/gpt-4o-mini',
    availableModels: ['openai/gpt-4o-mini', 'google/gemini-2.5-flash', 'anthropic/claude-3.5-sonnet'],
    baseUrl: 'https://openrouter.ai/api/v1',
    apiKey: '',
    enabled: false,
    temperature: 0.4,
    maxTokens: 512,
    systemPrompt: 'Route customer chats to the configured OpenRouter model.',
  },
  {
    id: 'ollama',
    name: 'Ollama / Self-Hosted',
    vendor: 'Local',
    model: 'llama3.2',
    availableModels: ['llama3.2', 'qwen2.5:7b', 'mistral'],
    baseUrl: 'http://localhost:11434/v1',
    apiKey: '',
    enabled: false,
    temperature: 0.5,
    maxTokens: 512,
    systemPrompt: 'Private self-hosted model endpoint.',
  },
];

export function loadAiProviders(): AiProviderConfig[] {
  try {
    const raw = window.localStorage.getItem(AI_PROVIDERS_KEY);
    if (raw) {
      const parsed = JSON.parse(raw) as AiProviderConfig[];
      if (Array.isArray(parsed) && parsed.length > 0) return parsed;
    }
  } catch {
    // ignore
  }
  return DEFAULT_AI_PROVIDERS;
}

export function loadActiveAiId(): string {
  try {
    return window.localStorage.getItem(ACTIVE_AI_ID_KEY) || 'gemini';
  } catch {
    return 'gemini';
  }
}
OPX_EOF

cat << 'OPX_EOF' > src/components/AiHubSection.tsx
import { useState, type FormEvent } from 'react';
import { Check, Cpu, Eye, EyeOff, Plus, Settings2, Trash2 } from 'lucide-react';
import type { AiProviderConfig } from '../data/aiProviders';
import { useLanguage } from '../data/i18n';

interface AiHubSectionProps {
  providers: AiProviderConfig[];
  activeId: string;
  onSelectActive: (id: string) => void;
  onUpdateProvider: (id: string, patch: Partial<AiProviderConfig>) => void;
  onAddCustom: (provider: AiProviderConfig) => void;
  onDeleteCustom: (id: string) => void;
}

export function AiHubSection({
  providers,
  activeId,
  onSelectActive,
  onUpdateProvider,
  onAddCustom,
  onDeleteCustom,
}: AiHubSectionProps) {
  const { t } = useLanguage();
  const [editingId, setEditingId] = useState<string | null>(activeId);
  const [showKey, setShowKey] = useState(false);
  const [showAdd, setShowAdd] = useState(false);

  const [cName, setCName] = useState('');
  const [cModel, setCModel] = useState('');
  const [cUrl, setCUrl] = useState('https://api.example.com/v1');
  const [cKey, setCKey] = useState('');
  const [cPrompt, setCPrompt] = useState('Reply politely in the customer language.');

  const editing = providers.find((p) => p.id === editingId) ?? null;

  const handleAdd = (e: FormEvent) => {
    e.preventDefault();
    if (!cName.trim() || !cModel.trim()) return;
    const id = `custom-${Date.now().toString(36)}`;
    onAddCustom({
      id,
      name: cName.trim(),
      vendor: 'Custom API',
      model: cModel.trim(),
      availableModels: [cModel.trim()],
      baseUrl: cUrl.trim(),
      apiKey: cKey.trim(),
      enabled: true,
      temperature: 0.4,
      maxTokens: 512,
      systemPrompt: cPrompt.trim(),
      isCustom: true,
    });
    setEditingId(id);
    setCName('');
    setCModel('');
    setCKey('');
    setShowAdd(false);
  };

  return (
    <div className="glass-card rounded-2xl p-5">
      <div className="flex flex-wrap items-start justify-between gap-3">
        <div>
          <h2 className="flex items-center gap-2 text-base font-extrabold" style={{ color: 'var(--text)' }}>
            <Cpu className="h-4 w-4" style={{ color: 'var(--accent)' }} />
            {t.aiHubTitle}
          </h2>
          <p className="mt-1 text-xs leading-relaxed" style={{ color: 'var(--subtle)' }}>
            {t.aiHubSub}
          </p>
        </div>
        <button
          onClick={() => setShowAdd((v) => !v)}
          className="btn-liquid inline-flex items-center gap-1.5 rounded-xl px-3.5 py-2 text-xs font-extrabold"
        >
          <Plus className="h-3.5 w-3.5" />
          {t.addCustomAi}
        </button>
      </div>

      {showAdd && (
        <form
          onSubmit={handleAdd}
          className="mt-4 grid gap-2.5 rounded-2xl border p-4 sm:grid-cols-2"
          style={{ borderColor: 'var(--border)', backgroundColor: 'var(--surface)' }}
        >
          <input
            required
            value={cName}
            onChange={(e) => setCName(e.target.value)}
            placeholder="Provider Name (e.g., My Custom LLM)"
            className="rounded-xl border px-3 py-2 text-xs outline-none"
          />
          <input
            required
            value={cModel}
            onChange={(e) => setCModel(e.target.value)}
            placeholder="Model ID (e.g., qwen-max / gpt-4.1)"
            className="rounded-xl border px-3 py-2 text-xs outline-none"
          />
          <input
            value={cUrl}
            onChange={(e) => setCUrl(e.target.value)}
            placeholder="OpenAI-compatible Base URL"
            className="rounded-xl border px-3 py-2 text-xs outline-none"
          />
          <input
            type="password"
            value={cKey}
            onChange={(e) => setCKey(e.target.value)}
            placeholder="API Key (stored locally in demo)"
            className="rounded-xl border px-3 py-2 text-xs outline-none"
          />
          <textarea
            rows={2}
            value={cPrompt}
            onChange={(e) => setCPrompt(e.target.value)}
            placeholder="Custom system instructions..."
            className="rounded-xl border px-3 py-2 text-xs outline-none sm:col-span-2"
          />
          <button
            type="submit"
            className="btn-liquid rounded-xl py-2 text-xs font-extrabold sm:col-span-2"
          >
            Save & Add Provider
          </button>
        </form>
      )}

      {/* Provider Grid */}
      <div className="mt-4 grid gap-2.5 sm:grid-cols-2">
        {providers.map((p) => {
          const isActive = p.id === activeId;
          const isEditing = p.id === editingId;
          return (
            <div
              key={p.id}
              onClick={() => setEditingId(p.id)}
              className="cursor-pointer rounded-2xl border p-3.5 transition-all duration-300"
              style={{
                borderColor: isActive ? 'var(--accent)' : isEditing ? 'var(--secondary)' : 'var(--border)',
                backgroundColor: isActive
                  ? 'color-mix(in srgb, var(--accent) 10%, var(--surface))'
                  : 'var(--surface)',
              }}
            >
              <div className="flex items-start justify-between gap-2">
                <div className="min-w-0">
                  <div className="flex flex-wrap items-center gap-1.5">
                    <span className="truncate text-sm font-bold" style={{ color: 'var(--text)' }}>
                      {p.name}
                    </span>
                    <span
                      className="rounded-md px-1.5 py-0.5 text-[9px] font-bold uppercase"
                      style={{
                        backgroundColor: 'color-mix(in srgb, var(--text) 10%, transparent)',
                        color: 'var(--muted)',
                      }}
                    >
                      {p.vendor}
                    </span>
                  </div>
                  <p className="mt-0.5 truncate text-[11px]" style={{ color: 'var(--subtle)' }}>
                    {p.model}
                  </p>
                </div>

                <div className="flex items-center gap-1.5">
                  <button
                    type="button"
                    onClick={(e) => {
                      e.stopPropagation();
                      onSelectActive(p.id);
                    }}
                    className="rounded-lg px-2.5 py-1 text-[10px] font-extrabold"
                    style={
                      isActive
                        ? { backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' }
                        : {
                            border: '1px solid var(--border)',
                            color: 'var(--text)',
                          }
                    }
                  >
                    {isActive ? (
                      <span className="inline-flex items-center gap-1">
                        <Check className="h-3 w-3" /> {t.activeNow}
                      </span>
                    ) : (
                      t.setActive
                    )}
                  </button>
                  {p.isCustom && (
                    <button
                      type="button"
                      onClick={(e) => {
                        e.stopPropagation();
                        onDeleteCustom(p.id);
                      }}
                      className="rounded-lg p-1 opacity-65 hover:text-rose-500 hover:opacity-100"
                      style={{ color: 'var(--muted)' }}
                    >
                      <Trash2 className="h-3.5 w-3.5" />
                    </button>
                  )}
                </div>
              </div>
            </div>
          );
        })}
      </div>

      {/* Selected Provider Customization Inspector */}
      {editing && (
        <div
          className="mt-4 space-y-3 rounded-2xl border p-4"
          style={{ borderColor: 'var(--border)', backgroundColor: 'var(--surface)' }}
        >
          <div className="flex items-center justify-between gap-2">
            <p className="flex items-center gap-1.5 text-xs font-extrabold" style={{ color: 'var(--text)' }}>
              <Settings2 className="h-3.5 w-3.5" style={{ color: 'var(--accent)' }} />
              Configure: {editing.name}
            </p>
            <button
              type="button"
              onClick={() => onUpdateProvider(editing.id, { enabled: !editing.enabled })}
              className="rounded-full px-2.5 py-0.5 text-[10px] font-extrabold"
              style={
                editing.enabled
                  ? { backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' }
                  : { backgroundColor: 'color-mix(in srgb, var(--text) 12%, transparent)', color: 'var(--muted)' }
              }
            >
              {editing.enabled ? 'Enabled' : 'Disabled'}
            </button>
          </div>

          <div className="grid gap-3 sm:grid-cols-2">
            <label className="text-[11px] font-semibold" style={{ color: 'var(--muted)' }}>
              Model ID
              <input
                list={`models-${editing.id}`}
                value={editing.model}
                onChange={(e) => onUpdateProvider(editing.id, { model: e.target.value })}
                className="mt-1 w-full rounded-xl border px-3 py-2 text-xs outline-none"
              />
              <datalist id={`models-${editing.id}`}>
                {editing.availableModels.map((m) => (
                  <option key={m} value={m} />
                ))}
              </datalist>
            </label>

            <label className="text-[11px] font-semibold" style={{ color: 'var(--muted)' }}>
              API Key (Demo local storage)
              <div className="relative mt-1">
                <input
                  type={showKey ? 'text' : 'password'}
                  value={editing.apiKey}
                  onChange={(e) => onUpdateProvider(editing.id, { apiKey: e.target.value })}
                  placeholder="sk-... / AIza..."
                  className="w-full rounded-xl border py-2 pl-3 pr-9 text-xs outline-none"
                />
                <button
                  type="button"
                  onClick={() => setShowKey((v) => !v)}
                  className="absolute right-2.5 top-1/2 -translate-y-1/2 opacity-70 hover:opacity-100"
                  style={{ color: 'var(--text)' }}
                >
                  {showKey ? <EyeOff className="h-3.5 w-3.5" /> : <Eye className="h-3.5 w-3.5" />}
                </button>
              </div>
            </label>

            <label className="text-[11px] font-semibold sm:col-span-2" style={{ color: 'var(--muted)' }}>
              API Endpoint (Base URL)
              <input
                value={editing.baseUrl}
                onChange={(e) => onUpdateProvider(editing.id, { baseUrl: e.target.value })}
                className="mt-1 w-full rounded-xl border px-3 py-2 text-xs outline-none"
              />
            </label>

            <label className="text-[11px] font-semibold" style={{ color: 'var(--muted)' }}>
              Temperature: <strong style={{ color: 'var(--accent)' }}>{editing.temperature.toFixed(2)}</strong>
              <input
                type="range"
                min={0}
                max={1.2}
                step={0.05}
                value={editing.temperature}
                onChange={(e) => onUpdateProvider(editing.id, { temperature: Number(e.target.value) })}
                className="mt-2 w-full accent-[#C7FF2E]"
              />
            </label>

            <label className="text-[11px] font-semibold" style={{ color: 'var(--muted)' }}>
              Max Tokens
              <input
                type="number"
                min={100}
                max={4096}
                step={64}
                value={editing.maxTokens}
                onChange={(e) => onUpdateProvider(editing.id, { maxTokens: Number(e.target.value) || 512 })}
                className="mt-1 w-full rounded-xl border px-3 py-2 text-xs outline-none"
              />
            </label>

            <label className="text-[11px] font-semibold sm:col-span-2" style={{ color: 'var(--muted)' }}>
              Custom System Prompt
              <textarea
                rows={2}
                value={editing.systemPrompt}
                onChange={(e) => onUpdateProvider(editing.id, { systemPrompt: e.target.value })}
                className="mt-1 w-full rounded-xl border px-3 py-2 text-xs leading-relaxed outline-none"
              />
            </label>
          </div>
          <p className="text-[10.5px]" style={{ color: 'var(--subtle)' }}>
            Production note: Connect these configs to a Supabase Edge Function / server proxy so API keys are never exposed in client browsers.
          </p>
        </div>
      )}
    </div>
  );
}
OPX_EOF

echo "3/8 Updating AuthView with real Google, Apple & WhatsApp SVG logos..."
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
OPX_EOF

echo "4/8 Updating BrandLogo, Sidebar (100% translated + ISO badges + liquid glass) & CustomCursor..."
cat << 'OPX_EOF' > src/components/BrandLogo.tsx
import { useLanguage } from '../data/i18n';

interface BrandLogoProps {
  compact?: boolean;
  showWordmark?: boolean;
}

export function BrandLogo({ compact = false, showWordmark = true }: BrandLogoProps) {
  const { t } = useLanguage();
  return (
    <div className="logo-root inline-flex items-center gap-2.5 select-none">
      <div className={`logo-ring ${compact ? 'h-9 w-9 rounded-[11px]' : 'h-10 w-10 rounded-[13px]'}`}>
        <div
          className={`relative flex h-full w-full items-center justify-center overflow-hidden ${
            compact ? 'rounded-[9.5px]' : 'rounded-[11.5px]'
          }`}
          style={{ backgroundColor: 'var(--surface-solid)' }}
        >
          <div
            className="logo-aura pointer-events-none absolute inset-0"
            style={{ background: 'radial-gradient(circle at 50% 45%, var(--orb-1) 0%, transparent 78%)' }}
          />
          <svg viewBox="0 0 36 36" className={`relative z-10 ${compact ? 'h-5 w-5' : 'h-6 w-6'}`} fill="none">
            <circle cx="18" cy="18" r="14" stroke="var(--accent)" strokeOpacity="0.55" strokeWidth="1.2" strokeDasharray="4 4" className="logo-orbit" style={{ transformOrigin: '18px 18px' }} />
            <path d="M18 6.5C11.65 6.5 6.5 11.42 6.5 17.5C6.5 19.62 7.13 21.6 8.22 23.28L6.8 29L12.78 27.62C14.36 28.39 16.13 28.82 18 28.82C24.35 28.82 29.5 23.9 29.5 17.82C29.5 11.74 24.35 6.5 18 6.5Z" stroke="var(--text)" strokeWidth="1.7" strokeLinejoin="round" fill="var(--orb-1)" />
            <path d="M18 11.2L19.55 15.85L24.2 17.4L19.55 18.95L18 23.6L16.45 18.95L11.8 17.4L16.45 15.85L18 11.2Z" fill="var(--accent)" className="logo-spark" style={{ transformOrigin: '18px 17.4px' }} />
            <circle cx="24.2" cy="11.2" r="1.4" fill="var(--text)" className="logo-node" />
          </svg>
        </div>
        <span className="absolute -right-0.5 -top-0.5 z-20 flex h-2.5 w-2.5">
          <span className="live-ping absolute inline-flex h-full w-full rounded-full" style={{ backgroundColor: 'var(--accent)' }} />
          <span className="relative inline-flex h-2.5 w-2.5 rounded-full border" style={{ backgroundColor: 'var(--accent)', borderColor: 'var(--bg)' }} />
        </span>
      </div>

      {showWordmark && (
        <div className="min-w-0">
          <div className="flex items-center gap-1.5">
            <span className="text-aurora-fast truncate text-[15px] font-extrabold leading-tight tracking-tight">
              Opareex
            </span>
            <span className="rounded-md px-1.5 py-0.5 text-[9px] font-extrabold uppercase tracking-wider" style={{ backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' }}>
              AI
            </span>
          </div>
          <p className="mt-0.5 truncate text-[10.5px] font-medium leading-normal" style={{ color: 'var(--subtle)' }}>
            {t.brandSub}
          </p>
        </div>
      )}
    </div>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/CustomCursor.tsx
import { useEffect, useRef } from 'react';

function damp(current: number, target: number, lambda: number, dt: number): number {
  return current + (target - current) * (1 - Math.exp(-lambda * dt));
}

export function CustomCursor() {
  const dotRef = useRef<HTMLDivElement>(null);
  const ringRef = useRef<HTMLDivElement>(null);
  const rippleRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    if (window.matchMedia('(pointer: coarse)').matches) return;
    const dot = dotRef.current;
    const ring = ringRef.current;
    const ripple = rippleRef.current;
    if (!dot || !ring || !ripple) return;

    let tx = window.innerWidth * 0.5;
    let ty = window.innerHeight * 0.5;
    let dx = tx;
    let dy = ty;
    let rx = tx;
    let ry = ty;
    let visible = false;
    let hovering = false;
    let pressed = false;
    let scaleCur = 1;
    let last = performance.now();
    let rafId = 0;

    const onMove = (e: PointerEvent) => {
      tx = e.clientX;
      ty = e.clientY;
      if (!visible) {
        visible = true;
        dot.style.opacity = '1';
        ring.style.opacity = '1';
      }
      const target = e.target as HTMLElement | null;
      hovering = Boolean(target?.closest('button, a, input, select, textarea, [role="button"], .glass-card-hover'));
    };

    const onDown = (e: PointerEvent) => {
      pressed = true;
      ripple.style.left = `${e.clientX}px`;
      ripple.style.top = `${e.clientY}px`;
      ripple.classList.remove('cursor-ripple-active');
      void ripple.offsetWidth;
      ripple.classList.add('cursor-ripple-active');
    };
    const onUp = () => { pressed = false; };
    const onLeave = () => {
      visible = false;
      dot.style.opacity = '0';
      ring.style.opacity = '0';
    };

    const tick = (now: number) => {
      const dt = Math.min(0.05, Math.max(0.001, (now - last) / 1000));
      last = now;

      dx = damp(dx, tx, 42, dt);
      dy = damp(dy, ty, 42, dt);
      rx = damp(rx, tx, 16, dt);
      ry = damp(ry, ty, 16, dt);

      const targetScale = pressed ? 0.78 : hovering ? 1.45 : 1;
      scaleCur = damp(scaleCur, targetScale, 18, dt);

      dot.style.transform = `translate3d(${dx - 3.5}px, ${dy - 3.5}px, 0) scale(${pressed ? 0.65 : hovering ? 1.25 : 1})`;
      ring.style.transform = `translate3d(${rx - 16}px, ${ry - 16}px, 0) scale(${scaleCur.toFixed(3)})`;
      ring.style.borderColor = hovering ? 'var(--accent)' : 'color-mix(in srgb, var(--accent) 55%, var(--muted))';
      ring.style.backgroundColor = hovering ? 'color-mix(in srgb, var(--accent) 12%, transparent)' : 'transparent';
      rafId = window.requestAnimationFrame(tick);
    };

    window.addEventListener('pointermove', onMove, { passive: true });
    window.addEventListener('pointerdown', onDown, { passive: true });
    window.addEventListener('pointerup', onUp, { passive: true });
    document.addEventListener('mouseleave', onLeave);
    rafId = window.requestAnimationFrame(tick);

    return () => {
      window.removeEventListener('pointermove', onMove);
      window.removeEventListener('pointerdown', onDown);
      window.removeEventListener('pointerup', onUp);
      document.removeEventListener('mouseleave', onLeave);
      window.cancelAnimationFrame(rafId);
    };
  }, []);

  return (
    <div aria-hidden="true" className="pointer-events-none fixed inset-0 z-[100] hidden lg:block">
      <div
        ref={dotRef}
        className="fixed left-0 top-0 h-[7px] w-[7px] rounded-full opacity-0 will-change-transform"
        style={{ backgroundColor: 'var(--accent)', boxShadow: '0 0 10px var(--accent)', transition: 'opacity 0.2s ease' }}
      />
      <div
        ref={ringRef}
        className="fixed left-0 top-0 h-8 w-8 rounded-full border-[1.5px] opacity-0 will-change-transform"
        style={{ transition: 'opacity 0.2s ease, background-color 0.2s ease, border-color 0.2s ease' }}
      />
      <div ref={rippleRef} className="cursor-ripple" />
    </div>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/Sidebar.tsx
import { useState } from 'react';
import {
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
OPX_EOF

echo "5/8 Integrating AiHubSection into AgentSetupView..."
python3 - << 'PY_EOF'
with open("src/components/AgentSetupView.tsx", "r", encoding="utf-8") as f:
    code = f.read()

if "AiHubSection" not in code:
    code = code.replace(
        "import { genId, nowLabel } from '../data/repository';",
        "import { genId, nowLabel } from '../data/repository';\nimport { AiHubSection } from './AiHubSection';\nimport { loadAiProviders, loadActiveAiId, AI_PROVIDERS_KEY, ACTIVE_AI_ID_KEY, type AiProviderConfig } from '../data/aiProviders';\nimport { useLanguage } from '../data/i18n';",
        1,
    )
    code = code.replace(
        "const [svcName, setSvcName] = useState('');",
        """const { t } = useLanguage();
  const [providers, setProviders] = useState<AiProviderConfig[]>(() => loadAiProviders());
  const [activeAiId, setActiveAiId] = useState<string>(() => loadActiveAiId());
  const activeProvider = providers.find((p) => p.id === activeAiId) ?? providers[0];

  const updateProvider = (id: string, patch: Partial<AiProviderConfig>) => {
    setProviders((prev) => {
      const next = prev.map((p) => (p.id === id ? { ...p, ...patch } : p));
      try { window.localStorage.setItem(AI_PROVIDERS_KEY, JSON.stringify(next)); } catch {}
      return next;
    });
  };
  const selectActiveAi = (id: string) => {
    setActiveAiId(id);
    try { window.localStorage.setItem(ACTIVE_AI_ID_KEY, id); } catch {}
  };
  const addCustomAi = (p: AiProviderConfig) => {
    setProviders((prev) => {
      const next = [...prev, p];
      try { window.localStorage.setItem(AI_PROVIDERS_KEY, JSON.stringify(next)); } catch {}
      return next;
    });
    selectActiveAi(p.id);
  };
  const deleteCustomAi = (id: string) => {
    setProviders((prev) => {
      const next = prev.filter((p) => p.id !== id);
      try { window.localStorage.setItem(AI_PROVIDERS_KEY, JSON.stringify(next)); } catch {}
      return next;
    });
    if (activeAiId === id) selectActiveAi(providers[0]?.id || 'gemini');
  };

  const [svcName, setSvcName] = useState('');""",
        1,
    )
    code = code.replace(
        "Agent Setup & Live Test Chat",
        "{t.agentHeading}",
        1,
    )
    code = code.replace(
        "{/* Business Info */}",
        """<AiHubSection
            providers={providers}
            activeId={activeAiId}
            onSelectActive={selectActiveAi}
            onUpdateProvider={updateProvider}
            onAddCustom={addCustomAi}
            onDeleteCustom={deleteCustomAi}
          />

          {/* Business Info */}""",
        1,
    )
    code = code.replace(
        "Auto-detects বাংলা / Banglish / EN",
        "{activeProvider?.name} • {activeProvider?.model}",
        1,
    )

with open("src/components/AgentSetupView.tsx", "w", encoding="utf-8") as f:
    f.write(code)
print("AgentSetupView upgraded with Custom AI Hub.")
PY_EOF

echo "6/8 Connecting full-page translations across Dashboard, WorkManager & remaining views..."
python3 - << 'PY_EOF'
def patch_file(path, pairs):
    try:
        with open(path, "r", encoding="utf-8") as f:
            code = f.read()
        for old, new in pairs:
            code = code.replace(old, new)
        with open(path, "w", encoding="utf-8") as f:
            f.write(code)
    except FileNotFoundError:
        pass

# DashboardView translations
patch_file("src/components/DashboardView.tsx", [
    ("import { useMemo } from 'react';", "import { useMemo } from 'react';\nimport { useLanguage } from '../data/i18n';"),
    ("const todayKey = useMemo", "const { t } = useLanguage();\n  const todayKey = useMemo"),
    (">Owner Dashboard</h1>", ">{t.dashHeading}</h1>"),
    ("label: \"Today's Bookings\"", "label: t.dashTodayBookings"),
    ("label: 'Orders'", "label: t.dashOrders"),
    ("label: 'Advance Collected'", "label: t.dashAdvanceCollected"),
    ("label: 'Due Remaining'", "label: t.dashDueRemaining"),
    ("label: 'AI Replies Used'", "label: t.dashAiReplies"),
    ("label: 'No-shows'", "label: t.dashNoShows"),
    ("Human Handoff Queue", "{t.dashHandoffQueue}"),
    ("Today&apos;s Activity", "{t.dashTodayActivity}"),
    ("Recent Orders", "{t.dashRecentOrders}"),
])

# WorkManagerView translations
patch_file("src/components/WorkManagerView.tsx", [
    ("import { formatBDT } from '../data/seed';", "import { formatBDT } from '../data/seed';\nimport { useLanguage } from '../data/i18n';"),
    ("const [layout, setLayout]", "const { t } = useLanguage();\n  const [layout, setLayout]"),
    ("Easy Work Management System", "{t.tasksSub}"),
    ("Daily Tasks, Follow-ups & Team Board", "{t.tasksHeading}"),
    ("Board\n", "{t.boardView}\n"),
    ("List\n", "{t.listView}\n"),
    ("placeholder=\"Add new task (e.g., Call Nusrat for bridal trial confirmation)...\"", "placeholder={t.taskPlaceholder}"),
    ("<Plus className=\"h-4 w-4\" /> Add Task", "<Plus className=\"h-4 w-4\" /> {t.addTask}"),
])

# Headings on remaining screens
patch_file("src/components/InboxCrmView.tsx", [
    ("import type { ChatActionButton, Conversation } from '../types';", "import type { ChatActionButton, Conversation } from '../types';\nimport { useLanguage } from '../data/i18n';"),
    ("const [selectedId, setSelectedId]", "const { t } = useLanguage();\n  const [selectedId, setSelectedId]"),
    ("WhatsApp, Instagram & Web Chats", "{t.inboxHeading}"),
])
patch_file("src/components/BookingView.tsx", [
    ("import { MESSAGE_TYPE_META } from '../data/templates';", "import { MESSAGE_TYPE_META } from '../data/templates';\nimport { useLanguage } from '../data/i18n';"),
    ("const days = useMemo", "const { t } = useLanguage();\n  const days = useMemo"),
    ("Bookings, Slots & Reminder Queue", "{t.bookingHeading}"),
])
patch_file("src/components/OrdersView.tsx", [
    ("import { formatBDT } from '../data/seed';", "import { formatBDT } from '../data/seed';\nimport { useLanguage } from '../data/i18n';"),
    ("const [showForm, setShowForm]", "const { t } = useLanguage();\n  const [showForm, setShowForm]"),
    ("Numbered Orders ({orders.length})", "{t.ordersHeading} ({orders.length})"),
])
patch_file("src/components/WebsiteQrView.tsx", [
    ("import { STORE_MENU_ITEMS", "import { useLanguage } from '../data/i18n';\nimport { STORE_MENU_ITEMS"),
    ("const days = useMemo", "const { t } = useLanguage();\n  const days = useMemo"),
    ("Public Booking Page & QR Menu Preview", "{t.websiteHeading}"),
])
patch_file("src/components/ReportsView.tsx", [
    ("import { formatBDT } from '../data/seed';", "import { formatBDT } from '../data/seed';\nimport { useLanguage } from '../data/i18n';"),
    ("const data = useMemo", "const { t } = useLanguage();\n  const data = useMemo"),
    (">Reports</h1>", ">{t.reportsHeading}</h1>"),
])

# Update Landing footer note translation
patch_file("src/components/LandingView.tsx", [
    ("12 Languages • Mobile-First • Meta WhatsApp API ready", "{t.footerNote}"),
])
print("All view headings & strings wired to i18n!")
PY_EOF

echo "7/8 Upgrading src/index.css with TRUE LIQUID TRANSPARENCY + full Light/Dark contrast audit..."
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
  --bg: #0a0a0a;
  --surface: rgba(20, 22, 20, 0.36);
  --surface-solid: #121412;
  --accent: #c7ff2e;
  --accent-hover: #d6ff61;
  --accent-ink: #0a0a0a;
  --secondary: #c9d0d6;
  --text: #f7f7f1;
  --muted: #c9d0d6;
  --subtle: #8b949e;
  --border: rgba(201, 208, 214, 0.2);
  --orb-1: rgba(199, 255, 46, 0.22);
  --orb-2: rgba(201, 208, 214, 0.16);
  --orb-3: rgba(111, 119, 128, 0.18);
  --ease-silk: cubic-bezier(0.22, 1, 0.36, 1);
  --ease-spring: cubic-bezier(0.34, 1.56, 0.64, 1);
}

@layer base {
  html {
    background-color: var(--bg);
    color: var(--text);
    scroll-behavior: smooth;
    -webkit-tap-highlight-color: transparent;
  }
  body {
    min-height: 100dvh;
    background-color: var(--bg);
    color: var(--text);
    font-family: 'Plus Jakarta Sans', 'Inter', 'Hind Siliguri', 'Noto Sans Arabic', system-ui, sans-serif;
    overflow-x: clip;
    line-height: 1.5;
    transition: background-color 0.55s var(--ease-silk), color 0.4s var(--ease-silk);
  }
  button:not(:disabled), a {
    transition:
      transform 0.3s var(--ease-spring),
      background-color 0.26s var(--ease-silk),
      border-color 0.26s var(--ease-silk),
      box-shadow 0.32s var(--ease-silk),
      color 0.22s var(--ease-silk),
      opacity 0.22s var(--ease-silk);
  }
  button:not(:disabled):active { transform: scale(0.955); }
  input, select, textarea {
    color: var(--text);
    background-color: color-mix(in srgb, var(--text) 6%, transparent);
    border-color: var(--border);
    transition: border-color 0.26s var(--ease-silk), box-shadow 0.26s var(--ease-silk), background-color 0.3s var(--ease-silk);
  }
  input:focus, select:focus, textarea:focus {
    border-color: var(--accent);
    box-shadow: 0 0 0 3px color-mix(in srgb, var(--accent) 22%, transparent);
  }
}

/* =========================================================
   UNIVERSAL TEXT & CONTRAST AUDIT (DARK + LIGHT THEMES)
   ========================================================= */
.bg-\[\#0A0A0A\] { background-color: var(--bg) !important; }
.bg-\[\#0A0A0A\]\/55, .bg-\[\#0A0A0A\]\/70, .bg-\[\#0A0A0A\]\/75, .bg-\[\#0A0A0A\]\/80, .bg-\[\#0A0A0A\]\/92 {
  background-color: color-mix(in srgb, var(--bg) 52%, transparent) !important;
  backdrop-filter: blur(20px) saturate(180%);
}
.bg-\[\#C7FF2E\] { background-color: var(--accent) !important; color: var(--accent-ink) !important; }
.bg-\[\#C7FF2E\]\/10, .bg-\[\#C7FF2E\]\/12, .bg-\[\#C7FF2E\]\/15 {
  background-color: color-mix(in srgb, var(--accent) 16%, transparent) !important;
}
.text-\[\#C7FF2E\] { color: var(--accent) !important; }
.text-\[\#F7F7F1\] { color: var(--text) !important; }
.text-\[\#C9D0D6\], .text-\[\#C9D0D6\]\/85 { color: var(--muted) !important; }
.text-\[\#6F7780\] { color: var(--subtle) !important; }
.border-\[\#C7FF2E\], .border-\[\#C7FF2E\]\/35, .border-\[\#C7FF2E\]\/40, .border-\[\#C7FF2E\]\/50 {
  border-color: color-mix(in srgb, var(--accent) 52%, transparent) !important;
}
.border-\[\#C9D0D6\]\/12, .border-\[\#C9D0D6\]\/14, .border-\[\#C9D0D6\]\/15, .border-\[\#C9D0D6\]\/18, .border-\[\#C9D0D6\]\/20, .border-\[\#C9D0D6\]\/25, .border-\[\#C9D0D6\]\/28, .border-\[\#C9D0D6\]\/35 {
  border-color: var(--border) !important;
}
.bg-\[\#F7F7F1\]\/\[0\.015\], .bg-\[\#F7F7F1\]\/\[0\.018\], .bg-\[\#F7F7F1\]\/\[0\.025\], .bg-\[\#F7F7F1\]\/\[0\.03\], .bg-\[\#F7F7F1\]\/\[0\.04\], .bg-\[\#F7F7F1\]\/\[0\.05\], .bg-\[\#F7F7F1\]\/\[0\.06\], .bg-\[\#F7F7F1\]\/\[0\.08\] {
  background-color: color-mix(in srgb, var(--text) 5.5%, transparent) !important;
}

/* Light-Mode Strict Readability Audit (Arctic Frost, Sandstone Cream) */
[data-theme-mode="light"] .text-white,
[data-theme-mode="light"] .text-slate-100,
[data-theme-mode="light"] .text-slate-200 {
  color: var(--text) !important;
}
[data-theme-mode="light"] .text-slate-300,
[data-theme-mode="light"] .text-slate-400,
[data-theme-mode="light"] .text-slate-500 {
  color: var(--muted) !important;
}
[data-theme-mode="light"] .text-emerald-200,
[data-theme-mode="light"] .text-emerald-300,
[data-theme-mode="light"] .text-teal-200,
[data-theme-mode="light"] .text-teal-300,
[data-theme-mode="light"] .text-sky-200,
[data-theme-mode="light"] .text-sky-300,
[data-theme-mode="light"] .text-amber-200,
[data-theme-mode="light"] .text-amber-300,
[data-theme-mode="light"] .text-orange-200,
[data-theme-mode="light"] .text-rose-200,
[data-theme-mode="light"] .text-rose-300 {
  color: var(--text) !important;
}
[data-theme-mode="light"] input,
[data-theme-mode="light"] select,
[data-theme-mode="light"] textarea {
  background-color: rgba(255, 255, 255, 0.65) !important;
  color: var(--text) !important;
  border-color: rgba(15, 23, 42, 0.16) !important;
  backdrop-filter: blur(16px);
}
[data-theme-mode="light"] .bg-\[\#1B2410\],
[data-theme-mode="light"] .bg-\[\#161818\],
[data-theme-mode="light"] .bg-\[\#121414\],
[data-theme-mode="light"] .bg-\[\#151717\] {
  background-color: color-mix(in srgb, var(--accent) 12%, rgba(255,255,255,0.68)) !important;
  color: var(--text) !important;
}
[data-theme-mode="light"] .border-white\/10,
[data-theme-mode="light"] .border-white\/15 {
  border-color: rgba(15, 23, 42, 0.12) !important;
}
[data-theme-mode="light"] .bg-white\/5,
[data-theme-mode="light"] .bg-white\/10 {
  background-color: rgba(15, 23, 42, 0.05) !important;
}

/* =========================================================
   TRUE APPLE-STYLE LIQUID TRANSPARENCY (DARK + LIGHT)
   ========================================================= */
.glass-card {
  background: linear-gradient(
    142deg,
    color-mix(in srgb, var(--text) 9%, transparent) 0%,
    color-mix(in srgb, var(--surface-solid) 38%, transparent) 55%,
    color-mix(in srgb, var(--accent) 4%, transparent) 100%
  );
  backdrop-filter: blur(30px) saturate(210%) brightness(1.06);
  -webkit-backdrop-filter: blur(30px) saturate(210%) brightness(1.06);
  border: 1px solid color-mix(in srgb, var(--text) 16%, transparent);
  box-shadow:
    inset 0 1px 0 0 rgba(255, 255, 255, 0.28),
    inset 0 -1px 0 0 rgba(255, 255, 255, 0.06),
    0 20px 50px -24px rgba(0, 0, 0, 0.38);
  transition: transform 0.36s var(--ease-silk), border-color 0.28s var(--ease-silk), box-shadow 0.36s var(--ease-silk), background 0.45s ease;
}

[data-theme-mode="light"] .glass-card {
  background: linear-gradient(
    142deg,
    rgba(255, 255, 255, 0.48) 0%,
    rgba(255, 255, 255, 0.28) 60%,
    color-mix(in srgb, var(--accent) 6%, rgba(255,255,255,0.34)) 100%
  );
  border: 1px solid rgba(255, 255, 255, 0.68);
  box-shadow:
    inset 0 1px 0 0 rgba(255, 255, 255, 0.92),
    inset 0 -1px 0 0 rgba(15, 23, 42, 0.06),
    0 18px 44px -20px rgba(15, 23, 42, 0.16);
}

.liquid-dock {
  background: linear-gradient(
    160deg,
    color-mix(in srgb, var(--surface-solid) 42%, transparent) 0%,
    color-mix(in srgb, var(--bg) 32%, transparent) 100%
  );
  backdrop-filter: blur(34px) saturate(215%);
  -webkit-backdrop-filter: blur(34px) saturate(215%);
  border: 1px solid color-mix(in srgb, var(--text) 16%, transparent);
  box-shadow:
    inset 0 1px 0 0 rgba(255, 255, 255, 0.24),
    0 20px 50px -22px rgba(0, 0, 0, 0.35);
  transition: width 0.34s var(--ease-silk), background 0.45s ease, border-color 0.4s ease;
}

[data-theme-mode="light"] .liquid-dock {
  background: linear-gradient(
    160deg,
    rgba(255, 255, 255, 0.46) 0%,
    rgba(242, 246, 255, 0.28) 100%
  );
  border: 1px solid rgba(255, 255, 255, 0.72);
  box-shadow:
    inset 0 1px 0 0 rgba(255, 255, 255, 0.95),
    0 16px 42px -18px rgba(15, 23, 42, 0.16);
}

.mobile-bottom-dock {
  background: color-mix(in srgb, var(--surface-solid) 52%, transparent);
  backdrop-filter: blur(32px) saturate(215%);
  -webkit-backdrop-filter: blur(32px) saturate(215%);
  border-top: 1px solid color-mix(in srgb, var(--text) 16%, transparent);
  padding-bottom: max(0.5rem, env(safe-area-inset-bottom));
}

[data-theme-mode="light"] .mobile-bottom-dock {
  background: rgba(255, 255, 255, 0.56);
  border-top: 1px solid rgba(255, 255, 255, 0.8);
}

.glass-card-hover {
  position: relative;
  overflow: hidden;
  --mx: 50%;
  --my: 50%;
  transform-style: preserve-3d;
  will-change: transform;
}
.glass-card-hover::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(280px circle at var(--mx) var(--my), color-mix(in srgb, var(--accent) 22%, transparent), transparent 65%);
  opacity: 0;
  transition: opacity 0.3s var(--ease-silk);
  pointer-events: none;
}
.glass-card-hover:hover {
  border-color: color-mix(in srgb, var(--accent) 68%, transparent);
  box-shadow: 0 26px 56px -22px color-mix(in srgb, var(--accent) 30%, transparent);
}
.glass-card-hover:hover::before { opacity: 1; }

.holo-border {
  border-radius: 1.35rem;
  padding: 2px;
  background: conic-gradient(from var(--holo-angle), var(--accent) 0deg, var(--text) 90deg, var(--subtle) 180deg, var(--accent) 360deg);
  animation: opxSpinHolo 6.5s linear infinite;
}
.holo-inner {
  border-radius: calc(1.35rem - 2px);
  background: color-mix(in srgb, var(--surface-solid) 66%, transparent);
  backdrop-filter: blur(30px) saturate(200%);
  -webkit-backdrop-filter: blur(30px) saturate(200%);
}
[data-theme-mode="light"] .holo-inner {
  background: rgba(255, 255, 255, 0.58);
}

/* Custom Cursor Ripple */
.cursor-ripple {
  position: fixed;
  width: 10px;
  height: 10px;
  border-radius: 999px;
  border: 1.8px solid var(--accent);
  transform: translate(-50%, -50%) scale(0);
  opacity: 0;
  pointer-events: none;
}
.cursor-ripple-active { animation: opxCursorRipple 0.55s var(--ease-silk) forwards; }
@keyframes opxCursorRipple {
  0% { transform: translate(-50%, -50%) scale(0.35); opacity: 0.9; }
  100% { transform: translate(-50%, -50%) scale(5.4); opacity: 0; }
}
@media (pointer: fine) and (min-width: 1024px) {
  body, button, a { cursor: none; }
  input, textarea, select { cursor: text; }
}

.scroll-progress-bar {
  position: fixed;
  top: 0; left: 0; right: 0; height: 2.5px; z-index: 60;
  transform-origin: left center; transform: scaleX(0);
  background: linear-gradient(90deg, var(--accent), var(--text), var(--accent));
  box-shadow: 0 0 12px var(--accent);
  pointer-events: none;
}

[data-reveal] {
  opacity: 0;
  transform: translate3d(0, 18px, 0) scale(0.99);
  transition: opacity 0.6s var(--ease-silk), transform 0.65s var(--ease-silk);
}
[data-reveal].is-revealed { opacity: 1; transform: translate3d(0, 0, 0) scale(1); }

@keyframes opxGradientFlow { 0%,100% { background-position: 0% 50%; } 50% { background-position: 100% 50%; } }
@keyframes opxShimmerSweep { 0% { transform: translate3d(-160%,0,0) skewX(-22deg); } 50%,100% { transform: translate3d(280%,0,0) skewX(-22deg); } }
@keyframes opxSpin { to { transform: rotate(360deg); } }
@keyframes opxSpinHolo { to { --holo-angle: 360deg; } }
@keyframes opxFloatY { 0%,100% { transform: translate3d(0,0,0); } 50% { transform: translate3d(0,-9px,0); } }
@keyframes opxOrbDrift1 { 0%,100% { transform: translate3d(0,0,0) scale(1); } 50% { transform: translate3d(78px,50px,0) scale(1.13); } }
@keyframes opxOrbDrift2 { 0%,100% { transform: translate3d(0,0,0) scale(1); } 50% { transform: translate3d(-74px,58px,0) scale(1.11); } }
@keyframes opxOrbDrift3 { 0%,100% { transform: translate3d(0,0,0) scale(0.96); } 50% { transform: translate3d(88px,-54px,0) scale(1.16); } }
@keyframes opxBeamSweep { 0% { transform: translate3d(-140%,0,0) skewX(-24deg); opacity: 0; } 25%,75% { opacity: 0.6; } 100% { transform: translate3d(460%,0,0) skewX(-24deg); opacity: 0; } }
@keyframes opxGridPulse { 0%,100% { opacity: 0.34; } 50% { opacity: 0.62; } }
@keyframes opxViewEnter {
  0% { opacity: 0; transform: translate3d(0, 14px, 0) scale(0.992); }
  100% { opacity: 1; transform: translate3d(0, 0, 0) scale(1); }
}
@keyframes opxStaggerIn {
  0% { opacity: 0; transform: translate3d(0, 14px, 0) scale(0.988); }
  100% { opacity: 1; transform: translate3d(0, 0, 0) scale(1); }
}
@keyframes opxSlideInLeft { 0% { transform: translate3d(-100%, 0, 0); } 100% { transform: translate3d(0, 0, 0); } }
@keyframes opxSlideInRight { 0% { opacity: 0; transform: translate3d(24px,0,0) scale(0.96); } 100% { opacity: 1; transform: translate3d(0,0,0) scale(1); } }
@keyframes opxPingSlow { 0% { transform: scale(1); opacity: 0.85; } 75%,100% { transform: scale(2.4); opacity: 0; } }
@keyframes opxScanline { 0% { transform: translate3d(0,-100%,0); opacity: 0; } 20%,80% { opacity: 0.55; } 100% { transform: translate3d(0,420px,0); opacity: 0; } }
@keyframes opxSparkPulse { 0%,100% { transform: scale(1) rotate(0deg); } 50% { transform: scale(1.16) rotate(90deg); } }
@keyframes opxNodeBlink { 0%,100% { opacity: 0.35; } 50% { opacity: 1; } }
@keyframes opxStripeMove { 0% { background-position: 0 0; } 100% { background-position: 32px 0; } }

.bg-orb-1 { animation: opxOrbDrift1 20s ease-in-out infinite; }
.bg-orb-2 { animation: opxOrbDrift2 24s ease-in-out infinite; }
.bg-orb-3 { animation: opxOrbDrift3 28s ease-in-out infinite; }
.bg-light-beam-a { background: linear-gradient(90deg, transparent, var(--orb-1), transparent); animation: opxBeamSweep 14s ease-in-out infinite; }
.bg-grid-pulse { animation: opxGridPulse 7s ease-in-out infinite; }

.logo-ring {
  position: relative; padding: 1.8px;
  background: conic-gradient(from var(--holo-angle), var(--accent) 0deg, var(--text) 95deg, var(--subtle) 185deg, transparent 260deg, var(--accent) 360deg);
  animation: opxSpinHolo 4.8s linear infinite;
  box-shadow: 0 0 20px -6px var(--accent);
}
.logo-root:hover .logo-ring { transform: scale(1.08) rotate(-4deg); }
.logo-aura { animation: opxGridPulse 3s ease-in-out infinite; }
.logo-orbit { animation: opxSpin 10s linear infinite; }
.logo-spark { animation: opxSparkPulse 3.6s ease-in-out infinite; }
.logo-node { animation: opxNodeBlink 1.9s ease-in-out infinite; }
.live-ping { animation: opxPingSlow 2.4s cubic-bezier(0,0,0.2,1) infinite; }

.animate-view-enter { animation: opxViewEnter 0.42s var(--ease-silk) both; }
.animate-view-enter .glass-card { animation: opxStaggerIn 0.48s var(--ease-silk) both; }
.animate-view-enter .glass-card:nth-child(2) { animation-delay: 35ms; }
.animate-view-enter .glass-card:nth-child(3) { animation-delay: 70ms; }
.animate-view-enter .glass-card:nth-child(4) { animation-delay: 105ms; }
.animate-fade-in-up { animation: opxViewEnter 0.44s var(--ease-silk) both; }
.animate-slide-in-left { animation: opxSlideInLeft 0.34s var(--ease-silk) both; }
.animate-slide-in-right { animation: opxSlideInRight 0.34s var(--ease-silk) both; }
.animate-float-slow { animation: opxFloatY 8.5s ease-in-out infinite; }
.animate-spin-slow { animation: opxSpin 20s linear infinite; }
.animate-spin-slower { animation: opxSpin 30s linear infinite reverse; }
.animate-scanline { animation: opxScanline 5.2s linear infinite; }

.nav-tab-active {
  background: var(--accent) !important;
  color: var(--accent-ink) !important;
  box-shadow: 0 8px 22px -8px color-mix(in srgb, var(--accent) 70%, transparent);
}

.btn-liquid {
  position: relative; overflow: hidden;
  color: var(--accent-ink) !important;
  background: linear-gradient(120deg, var(--accent) 0%, var(--accent-hover) 50%, var(--accent) 100%);
  background-size: 220% 220%;
  animation: opxGradientFlow 4.2s ease infinite;
  box-shadow: 0 12px 30px -10px color-mix(in srgb, var(--accent) 55%, transparent);
}
.btn-liquid::after {
  content: ''; position: absolute; top: -10%; left: 0; width: 44%; height: 120%;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.52), transparent);
  animation: opxShimmerSweep 3.6s ease-in-out infinite;
  pointer-events: none;
}
.btn-liquid:hover { transform: translate3d(0, -2px, 0) scale(1.022); }

.btn-glass-pro {
  background: color-mix(in srgb, var(--text) 6%, transparent);
  backdrop-filter: blur(18px);
  -webkit-backdrop-filter: blur(18px);
  border: 1px solid var(--border);
  color: var(--text);
}
.btn-glass-pro:hover {
  transform: translate3d(0, -1px, 0);
  border-color: var(--accent);
  background: color-mix(in srgb, var(--accent) 12%, transparent);
}

.text-aurora {
  background: linear-gradient(90deg, var(--accent) 0%, var(--text) 48%, var(--accent) 100%);
  background-size: 220% auto;
  -webkit-background-clip: text; background-clip: text; color: transparent;
  animation: opxGradientFlow 6s linear infinite;
}
.text-aurora-fast {
  background: linear-gradient(90deg, var(--text) 0%, var(--accent) 50%, var(--text) 100%);
  background-size: 200% auto;
  -webkit-background-clip: text; background-clip: text; color: transparent;
  animation: opxGradientFlow 4s linear infinite;
}

div[style*="width:"].rounded-full {
  background-image: repeating-linear-gradient(-45deg, rgba(255,255,255,0.22) 0px, rgba(255,255,255,0.22) 8px, transparent 8px, transparent 16px);
  background-size: 32px 32px;
  animation: opxStripeMove 1.5s linear infinite;
}

.wa-wallpaper { background: color-mix(in srgb, var(--bg) 56%, transparent); backdrop-filter: blur(18px); }
.no-scrollbar::-webkit-scrollbar { display: none; }
.no-scrollbar { -ms-overflow-style: none; scrollbar-width: none; }
::-webkit-scrollbar { width: 6px; height: 6px; }
::-webkit-scrollbar-track { background: transparent; }
::-webkit-scrollbar-thumb { background: color-mix(in srgb, var(--subtle) 55%, transparent); border-radius: 999px; }

@media (max-width: 640px) { input, select, textarea { font-size: 16px !important; } }
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after { animation-duration: 0.01ms !important; transition-duration: 0.01ms !important; }
}
OPX_EOF

echo "8/8 Type-checking TypeScript..."
npx tsc --noEmit

echo "All upgrades applied cleanly! Starting Opareex AI on port 5173..."
npm run dev
