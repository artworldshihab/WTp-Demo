import type {
  Booking,
  BusinessConfig,
  ChatActionButton,
  DetectedLanguage,
  EscalationRules,
  ServiceItem,
} from '../types';
import { TIME_SLOTS, formatBDT, getNextSevenDays, calcAdvance, STORE_MENU_ITEMS } from './seed';

export interface AIResponseResult {
  reply: string;
  language: DetectedLanguage;
  buttons?: ChatActionButton[];
  escalate?: boolean;
  handoffSummary?: string;
}

export function detectLanguage(text: string): DetectedLanguage {
  if (/[\u0980-\u09FF]/.test(text)) return 'bn';
  const banglishTokens = [
    'koto',
    'dam',
    'ache',
    'ase',
    'lagbe',
    'korbo',
    'korte',
    'chai',
    'hobe',
    'kobe',
    'kokhon',
    'kothay',
    'thikana',
    'ajke',
    'kalke',
    'agamikal',
    'bhai',
    'apu',
    'taka',
    'baki',
    'dhonnobad',
    'assalamu',
    'salaam',
    'plz',
    'ekta',
    'pathao',
    'kinbo',
    'dorkar',
    'somossa',
    'valo',
  ];
  const lower = text.toLowerCase();
  const hits = banglishTokens.filter((w) => lower.includes(w)).length;
  return hits >= 1 ? 'banglish' : 'en';
}

function findAvailableSlots(bookings: Booking[], dateKey: string, limit = 3): string[] {
  const taken = new Set(
    bookings
      .filter((b) => b.dateKey === dateKey && b.status !== 'No-show' && b.status !== 'Cancelled')
      .map((b) => b.time)
  );
  return TIME_SLOTS.filter((slot) => !taken.has(slot)).slice(0, limit);
}

/**
 * Deterministic demo AI engine:
 * - Grounded strictly in business config & services (never invents prices)
 * - Detects Bangla / Banglish / English mixed input
 * - Escalates complaints, medical queries, payment disputes & uncertain media
 */
export function runAIAgent(input: {
  text: string;
  attachmentType?: 'voice' | 'photo';
  business: BusinessConfig;
  rules: EscalationRules;
  services: ServiceItem[];
  bookings: Booking[];
}): AIResponseResult {
  const { text, attachmentType, business, rules, services, bookings } = input;
  const lower = text.toLowerCase();
  const language = detectLanguage(text);
  const days = getNextSevenDays();

  // 1) Escalation: medical / allergy / pain / pregnancy
  const medicalWords = [
    'allergy',
    'rash',
    'pain',
    'burn',
    'infection',
    'pregnant',
    'pregnancy',
    'medicine',
    'doctor',
    'bleeding',
    'swelling',
    'অ্যালার্জি',
    'ব্যথা',
    'প্রেগন্যান্সি',
    'ডাক্তার',
    'ওষুধ',
    'সংক্রমণ',
  ];
  if (rules.medicalToHuman && medicalWords.some((w) => lower.includes(w))) {
    const reply =
      language === 'bn'
        ? 'আপনার স্বাস্থ্য ও নিরাপত্তার কথা ভেবে বিষয়টি আমাদের এক্সপার্ট টিমের কাছে পাঠাচ্ছি। একজন স্পেশালিস্ট খুব শীঘ্রই উত্তর দেবেন।'
        : language === 'banglish'
          ? 'Health/allergy related bishoy tai ami safe side e amader specialist team er kache chat ta pathacchi. Khub shighroi human reply paben.'
          : 'For your safety, I am escalating this health/skin question to our specialist team right away. A human will reply shortly.';
    return {
      reply,
      language,
      escalate: true,
      handoffSummary: `Medical/allergy concern detected: "${text.slice(0, 120)}". Paused AI per escalation rule.`,
    };
  }

  // 2) Escalation: complaint / refund / dispute
  const complaintWords = [
    'complaint',
    'worst',
    'terrible',
    'scam',
    'rude',
    'bad service',
    'disappointed',
    'refund',
    'wrong charge',
    'double charge',
    'payment issue',
    'dispute',
    'money back',
    'অভিযোগ',
    'খারাপ',
    'রিফান্ড',
    'ভুল চার্জ',
    'সমস্যা',
    'ফিরিয়ে',
  ];
  if (
    (rules.complaintToHuman || rules.paymentDisputeToHuman) &&
    complaintWords.some((w) => lower.includes(w))
  ) {
    const reply =
      language === 'bn'
        ? 'অসুবিধার জন্য আমরা আন্তরিকভাবে দুঃখিত। আমি আপনার চ্যাটটি সরাসরি আমাদের ম্যানেজারের কাছে পাঠিয়ে দিয়েছি — উনি দ্রুত সমাধান দেবেন।'
        : language === 'banglish'
          ? 'Ei problem tar jonno khub dukkhito! Ami chat ta direct amader manager er kache forward korchi — khub taratari human team solve korbe.'
          : 'I am really sorry for the trouble. I have paused automation and handed this directly to our manager with a summary so they can resolve it quickly.';
    return {
      reply,
      language,
      escalate: true,
      handoffSummary: `Complaint / payment dispute detected: "${text.slice(0, 120)}". Requires manager follow-up.`,
    };
  }

  // 3) Manual talk-to-human trigger
  if (lower.includes('human') || lower.includes('agent') || lower.includes('manush') || lower.includes('manager')) {
    return {
      reply:
        language === 'bn'
          ? 'অবশ্যই! আমি আপনার চ্যাটটি আমাদের টিমের কাছে পাঠাচ্ছি। একটু অপেক্ষা করুন।'
          : language === 'banglish'
            ? 'Ji sure! Ami chat ta amader team member er kache diye dicchi. Ektu wait korun.'
            : 'Of course! Handing this chat over to our team now. Someone will be right with you.',
      language,
      escalate: true,
      handoffSummary: 'Customer explicitly requested a human team member.',
    };
  }

  // 4) Voice note / photo handling
  if (attachmentType === 'voice') {
    const escalate = rules.unsureMediaToHuman;
    return {
      reply:
        language === 'bn'
          ? 'আপনার ভয়েস নোটটি পেয়েছি। সঠিকভাবে বুঝতে আমাদের টিমকেও চেক করতে দিয়েছি — চাইলে লিখেও জানাতে পারেন।'
          : language === 'banglish'
            ? 'Apnar voice note ta peyechi! Accurate reply er jonno amader team ke check korte diyeci. Chaile text eo likhe dite paren.'
            : 'Received your voice note! I have flagged it for our team to double-check so nothing is missed — feel free to type a quick summary too.',
      language,
      escalate,
      handoffSummary: escalate
        ? 'Voice note received — flagged for human confirmation.'
        : undefined,
    };
  }

  if (attachmentType === 'photo') {
    const escalate = rules.unsureMediaToHuman;
    return {
      reply:
        language === 'bn'
          ? 'ছবিটি পেয়েছি (পেমেন্ট স্ক্রিনশট বা রেফারেন্স লুক)। আমাদের টিম ভেরিফাই করে দ্রুত কনফার্ম করবে।'
          : language === 'banglish'
            ? 'Chobi ta peyechi (payment screenshot/reference look)! Amader team verify kore shighroi confirm korbe.'
            : 'Got your photo! Our team will review/verify it (screenshot or reference style) and confirm shortly.',
      language,
      escalate,
      handoffSummary: escalate
        ? 'Customer shared a photo/screenshot — verify payment or reference.'
        : undefined,
    };
  }

  // 5) Location & Hours
  if (
    lower.includes('hour') ||
    lower.includes('open') ||
    lower.includes('location') ||
    lower.includes('address') ||
    lower.includes('kothay') ||
    lower.includes('thikana') ||
    lower.includes('kokhon') ||
    lower.includes('খোলা') ||
    lower.includes('ঠিকানা')
  ) {
    const reply =
      language === 'bn'
        ? `আমাদের ঠিকানা: ${business.address}। সময়: ${business.hours}। বুকিং করতে চাইলে সার্ভিসের নাম লিখুন।`
        : language === 'banglish'
          ? `Amader location: ${business.address}. Open: ${business.hours}. Booking korte chaile service er nam likhun!`
          : `We are located at ${business.address}. Working hours: ${business.hours}. Let me know if you want to book a slot!`;
    return { reply, language };
  }

  // 6) Order intent (read-back strictly from STORE_MENU_ITEMS)
  if (
    lower.includes('order') ||
    lower.includes('serum') ||
    lower.includes('mask') ||
    lower.includes('kit') ||
    lower.includes('cleanser') ||
    lower.includes('matcha') ||
    lower.includes('sandwich') ||
    lower.includes('kinbo') ||
    lower.includes('অর্ডার')
  ) {
    const matchedItem =
      STORE_MENU_ITEMS.find((m) =>
        m.name
          .toLowerCase()
          .split(' ')
          .some((tok) => tok.length > 3 && lower.includes(tok))
      ) ?? STORE_MENU_ITEMS[0];
    const adv = calcAdvance(matchedItem.price, business.advancePercent);
    const reply =
      language === 'bn'
        ? `অর্ডার রিড-ব্যাক: ১× ${matchedItem.name} (${matchedItem.variant}) — ${formatBDT(matchedItem.price)}। কনফার্ম করতে নিচের বাটনে চাপুন, সাথে bKash/Nagad অ্যাডভান্স (${formatBDT(adv)}) লিংক পাবেন।`
        : language === 'banglish'
          ? `Order read-back: 1× ${matchedItem.name} (${matchedItem.variant}) — ${formatBDT(matchedItem.price)}. Confirm korte niche click korun; bKash/Nagad advance (${formatBDT(adv)}) link chole jabe!`
          : `Order read-back: 1× ${matchedItem.name} (${matchedItem.variant}) — ${formatBDT(matchedItem.price)}. Tap below to confirm and get your bKash/Nagad (${formatBDT(adv)} advance) payment link.`;
    return {
      reply,
      language,
      buttons: [
        {
          label: `Confirm Order • ${formatBDT(matchedItem.price)}`,
          kind: 'confirm_order',
          payload: {
            itemName: matchedItem.name,
            variant: matchedItem.variant,
            price: matchedItem.price,
            address: 'Dhaka (confirm address in chat)',
          },
        },
      ],
    };
  }

  // 7) Service-specific price/booking lookup (strictly from business services)
  const matchedService = services.find((s) => {
    const nameLower = s.name.toLowerCase();
    return (
      lower.includes(nameLower) ||
      nameLower.split(' ').some((tok) => tok.length > 3 && lower.includes(tok))
    );
  });

  if (matchedService) {
    const targetDay = lower.includes('tomorrow') || lower.includes('kalke') || lower.includes('agamikal') || lower.includes('আগামীকাল')
      ? days[1]
      : days[0];
    const freeSlots = findAvailableSlots(bookings, targetDay.key, 3);
    const adv = calcAdvance(matchedService.price, business.advancePercent);
    const slotButtons: ChatActionButton[] = freeSlots.map((slot) => ({
      label: `${targetDay.weekday} • ${slot}`,
      kind: 'slot',
      payload: {
        serviceId: matchedService.id,
        dateKey: targetDay.key,
        dateLabel: targetDay.label,
        time: slot,
      },
    }));

    const reply =
      language === 'bn'
        ? `${matchedService.name} এর চার্জ ${formatBDT(matchedService.price)} (${matchedService.durationMin} মিনিট)। অ্যাডভান্স: ${formatBDT(adv)} (bKash/Nagad)। ${targetDay.weekday} এর ফ্রি স্লট নিচে দিলাম:`
        : language === 'banglish'
          ? `${matchedService.name} er price ${formatBDT(matchedService.price)} (${matchedService.durationMin} min). Advance ${formatBDT(adv)} (bKash/Nagad). ${targetDay.weekday} er free slot gulo:`
          : `${matchedService.name} is ${formatBDT(matchedService.price)} (${matchedService.durationMin} min). Suggested advance: ${formatBDT(adv)} via bKash/Nagad. Free slots for ${targetDay.weekday}:`;

    return {
      reply,
      language,
      buttons: slotButtons.length > 0 ? slotButtons : undefined,
    };
  }

  // 8) General price list or booking request
  if (
    lower.includes('price') ||
    lower.includes('list') ||
    lower.includes('koto') ||
    lower.includes('dam') ||
    lower.includes('book') ||
    lower.includes('slot') ||
    lower.includes('appointment') ||
    lower.includes('দাম') ||
    lower.includes('বুক')
  ) {
    const listText = services
      .map((s) => `• ${s.name}: ${formatBDT(s.price)} (${s.durationMin} min)`)
      .join('\n');
    const first = services[0];
    const todaySlots = findAvailableSlots(bookings, days[0].key, 2);

    const reply =
      language === 'bn'
        ? `আমাদের সার্ভিস লিস্ট (${business.name}):\n${listText}\nকোনটি বুক করতে চান?`
        : language === 'banglish'
          ? `Amader service & price list (${business.name}):\n${listText}\nKonta book korte chan? Direct slot choose korte paren:`
          : `Here are our verified services at ${business.name}:\n${listText}\nPick a service or tap an open slot below:`;

    return {
      reply,
      language,
      buttons:
        first && todaySlots.length > 0
          ? todaySlots.map((slot) => ({
              label: `Book ${first.name} • ${slot}`,
              kind: 'slot' as const,
              payload: {
                serviceId: first.id,
                dateKey: days[0].key,
                dateLabel: days[0].label,
                time: slot,
              },
            }))
          : undefined,
    };
  }

  // 9) Grounded fallback (never invents services/prices)
  const fallback =
    language === 'bn'
      ? `আমি শুধু ${business.name}-এর ভেরিফায়েড ডাটা থেকেই উত্তর দিই। নিচের বাটন থেকে সার্ভিস, বুকিং বা অর্ডার বেছে নিন — অথবা হিউম্যান টিমের সাথে কথা বলুন।`
      : language === 'banglish'
        ? `Ami sudhu ${business.name}-er verified data thekei reply dei, kono guess kori na. Price, slot booking, order ba location jante niche tap korun!`
        : `I only answer from ${business.name}'s verified business data so I never guess prices. Try asking about services, free slots, hours, or ordering — or tap Talk to Human.`;

  return {
    reply: fallback,
    language,
    buttons: [
      { label: 'Price List', kind: 'menu', payload: { text: 'Price list please' } },
      { label: 'Location & Hours', kind: 'menu', payload: { text: 'Location & hours' } },
      { label: 'Talk to Human', kind: 'handoff', payload: { text: 'Talk to human' } },
    ],
  };
}
