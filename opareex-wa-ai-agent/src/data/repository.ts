import type { AppDataSnapshot } from '../types';
import { createSeedSnapshot } from './seed';

/**
 * Local storage persistence layer for demo mode.
 * Replace loadSnapshot / saveSnapshot / dispatchWhatsAppMessage with
 * Supabase + Meta WhatsApp Cloud API webhook calls when moving to production.
 */
const STORAGE_KEY = 'opareex_wa_ai_agent_v1';

export interface WhatsAppDispatchPayload {
  to: string;
  body: string;
  templateType?: string;
}

export async function dispatchWhatsAppMessageMock(
  payload: WhatsAppDispatchPayload
): Promise<{ status: 'mock_sent'; providerId: string; to: string }> {
  // Future Meta Cloud API call: POST https://graph.facebook.com/v21.0/{PHONE_NUMBER_ID}/messages
  return {
    status: 'mock_sent',
    providerId: `meta_mock_${Date.now().toString(36)}`,
    to: payload.to,
  };
}

export function loadSnapshot(): AppDataSnapshot {
  try {
    const raw = window.localStorage.getItem(STORAGE_KEY);
    if (raw) {
      const parsed = JSON.parse(raw) as AppDataSnapshot;
      if (parsed && parsed.business && Array.isArray(parsed.bookings) && Array.isArray(parsed.conversations)) {
        return parsed;
      }
    }
  } catch {
    // Ignore invalid storage cache.
  }
  return createSeedSnapshot();
}

export function saveSnapshot(snapshot: AppDataSnapshot): void {
  try {
    window.localStorage.setItem(STORAGE_KEY, JSON.stringify(snapshot));
  } catch {
    // Ignore storage quota errors.
  }
}

export function resetSnapshot(): AppDataSnapshot {
  const seed = createSeedSnapshot();
  saveSnapshot(seed);
  return seed;
}

export function genId(prefix: string): string {
  return `${prefix}-${Date.now().toString(36)}-${Math.random().toString(36).slice(2, 6)}`;
}

export function nowLabel(): string {
  return new Date().toLocaleTimeString('en-US', {
    hour: '2-digit',
    minute: '2-digit',
  });
}
