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
  navClients: string;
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
  navClients: 'Clients / Hisab',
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
    navClients: 'ক্লায়েন্ট / হিসাব',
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
    navClients: 'Clients / Hisab',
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
    navClients: 'क्लाइंट / हिसाब',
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
    navClients: 'العملاء والحساب',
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
    navClients: 'کلائنٹس / حساب',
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
