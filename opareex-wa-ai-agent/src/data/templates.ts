import type { BusinessConfig, MessageType } from '../types';

export function buildWhatsAppTemplate(
  type: MessageType,
  business: BusinessConfig,
  params: {
    name: string;
    service?: string;
    date?: string;
    time?: string;
    amount?: number;
    orderNumber?: string;
    itemName?: string;
    variant?: string;
    paymentLink?: string;
  }
): string {
  const {
    name,
    service = 'appointment',
    date = '',
    time = '',
    amount = 0,
    orderNumber = '#0000',
    itemName = 'order',
    variant = '',
    paymentLink = `${business.paymentLinkBase}/pay`,
  } = params;

  switch (type) {
    case 'confirmation':
      return `Assalamu Alaikum ${name}! Apnar booking confirm hoyeche ✅ ${service}, ${date} ${time} te, ${business.name}, ${business.area}. Advance pathiye slot lock rakhun — bKash: ${business.bkashNumber} / Nagad: ${business.nagadNumber}. Dhonnobad!`;

    case 'reminder_1d':
      return `Reminder: Agamikal ${time} te apnar ${service} booking ache ${business.name} te. Somoy moto ashle amra ready thakbo In Sha Allah.`;

    case 'reminder_2h':
      return `Apnar booking ar 2 ghonta pore (${time}). Location: ${business.area}. Kono problem hole ei number e janaben.`;

    case 'due_reminder':
      return `Assalamu Alaikum ${name}, apnar ৳${amount.toLocaleString('en-US')} due baki ache. bKash (Personal): ${business.bkashNumber} e pathiye screenshot din, please. Dhonnobad!`;

    case 'review_request':
      return `Dhonnobad ${name}! Service valo lagle Google e ekta choto review dile khub upokar hobe ⭐ ${business.reviewLink}`;

    case 'order_confirm':
      return `Assalamu Alaikum ${name}! Order ${orderNumber} confirm hoyeche ✅ Item: ${itemName}${variant ? ` (${variant})` : ''}. Total: ৳${amount.toLocaleString('en-US')}. Payment link (bKash/Nagad): ${paymentLink} — Dhonnobad, ${business.name}!`;
  }
}

export const MESSAGE_TYPE_META: Record<
  MessageType,
  { label: string; badgeClass: string }
> = {
  confirmation: {
    label: 'Booking Confirmation',
    badgeClass: 'bg-[#C9D0D6]/15 text-[#C9D0D6] border-[#C9D0D6]/30',
  },
  reminder_1d: {
    label: '1-Day Reminder',
    badgeClass: 'bg-[#C9D0D6]/15 text-[#C9D0D6] border-sky-500/30',
  },
  reminder_2h: {
    label: '2-Hour Reminder',
    badgeClass: 'bg-[#6F7780]/15 text-[#C9D0D6] border-[#6F7780]/30',
  },
  due_reminder: {
    label: 'Due Reminder (bKash)',
    badgeClass: 'bg-[#C7FF2E]/15 text-[#C7FF2E] border-[#C7FF2E]/35',
  },
  review_request: {
    label: 'Review Request',
    badgeClass: 'bg-[#C7FF2E]/15 text-[#C7FF2E] border-[#C7FF2E]/35',
  },
  order_confirm: {
    label: 'Order Confirmation',
    badgeClass: 'bg-[#C7FF2E]/15 text-[#C7FF2E] border-emerald-500/30',
  },
};
