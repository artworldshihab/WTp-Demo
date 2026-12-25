import type { AppDataSnapshot } from '../types';
import { createSeedData } from './seed';

/**
 * Local storage backed data layer for v1.
 * Replace these functions with Supabase / REST API calls for production.
 */
const STORAGE_KEY = 'opareex_wa_utility_v1';

export function loadInitialSnapshot(): AppDataSnapshot {
  try {
    const raw = window.localStorage.getItem(STORAGE_KEY);
    if (raw) {
      const parsed = JSON.parse(raw) as AppDataSnapshot;
      if (
        Array.isArray(parsed.bookings) &&
        Array.isArray(parsed.pastDues) &&
        Array.isArray(parsed.messages)
      ) {
        return parsed;
      }
    }
  } catch {
    // Fall back to fresh seed data.
  }
  return createSeedData();
}

export function persistSnapshot(snapshot: AppDataSnapshot): void {
  try {
    window.localStorage.setItem(STORAGE_KEY, JSON.stringify(snapshot));
  } catch {
    // Safe to ignore storage quota errors in demo mode.
  }
}

export function resetToSeedSnapshot(): AppDataSnapshot {
  const seed = createSeedData();
  persistSnapshot(seed);
  return seed;
}

export function generateId(prefix: string): string {
  return `${prefix}-${Date.now().toString(36)}-${Math.random().toString(36).slice(2, 6)}`;
}

export function nowTimeLabel(): string {
  const t = new Date().toLocaleTimeString('en-US', {
    hour: '2-digit',
    minute: '2-digit',
  });
  return `Today, ${t}`;
}
