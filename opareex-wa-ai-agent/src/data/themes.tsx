import { createContext, useContext, useEffect, useState, type ReactNode } from 'react';

export type ThemeId =
  | 'acid-obsidian'
  | 'emerald-midnight'
  | 'royal-gold'
  | 'cyber-violet'
  | 'sunset-ember'
  | 'oceanic-teal'
  | 'crimson-velvet'
  | 'monochrome-pro'
  | 'arctic-frost'
  | 'sandstone-light';

export interface ThemeSpec {
  id: ThemeId;
  name: string;
  tag: string;
  mode: 'dark' | 'light';
  bg: string;
  surface: string;
  surfaceSolid: string;
  accent: string;
  accentHover: string;
  accentInk: string;
  secondary: string;
  text: string;
  muted: string;
  subtle: string;
  border: string;
  orb1: string;
  orb2: string;
  orb3: string;
  particleRgb: string; // e.g. "199,255,46"
}

export const THEMES: ThemeSpec[] = [
  {
    id: 'acid-obsidian',
    name: 'Acid Obsidian',
    tag: 'Signature',
    mode: 'dark',
    bg: '#0A0A0A',
    surface: 'rgba(20, 22, 20, 0.62)',
    surfaceSolid: '#121412',
    accent: '#C7FF2E',
    accentHover: '#D6FF61',
    accentInk: '#0A0A0A',
    secondary: '#C9D0D6',
    text: '#F7F7F1',
    muted: '#C9D0D6',
    subtle: '#6F7780',
    border: 'rgba(201, 208, 214, 0.18)',
    orb1: 'rgba(199, 255, 46, 0.20)',
    orb2: 'rgba(201, 208, 214, 0.16)',
    orb3: 'rgba(111, 119, 128, 0.18)',
    particleRgb: '199,255,46',
  },
  {
    id: 'emerald-midnight',
    name: 'Emerald Midnight',
    tag: 'Fintech',
    mode: 'dark',
    bg: '#05110E',
    surface: 'rgba(10, 29, 24, 0.64)',
    surfaceSolid: '#0B201A',
    accent: '#10B981',
    accentHover: '#34D399',
    accentInk: '#04120E',
    secondary: '#6EE7B7',
    text: '#ECFDF5',
    muted: '#A7D8C5',
    subtle: '#5E8577',
    border: 'rgba(110, 231, 183, 0.18)',
    orb1: 'rgba(16, 185, 129, 0.22)',
    orb2: 'rgba(52, 211, 153, 0.14)',
    orb3: 'rgba(6, 78, 59, 0.30)',
    particleRgb: '52,211,153',
  },
  {
    id: 'royal-gold',
    name: 'Royal Gold Noir',
    tag: 'Luxury',
    mode: 'dark',
    bg: '#0B0A08',
    surface: 'rgba(24, 21, 15, 0.68)',
    surfaceSolid: '#17140F',
    accent: '#F5C542',
    accentHover: '#FFD666',
    accentInk: '#100E09',
    secondary: '#E0C98D',
    text: '#FAF6E9',
    muted: '#CFC3A7',
    subtle: '#84785E',
    border: 'rgba(245, 197, 66, 0.22)',
    orb1: 'rgba(245, 197, 66, 0.20)',
    orb2: 'rgba(224, 201, 141, 0.14)',
    orb3: 'rgba(120, 92, 34, 0.24)',
    particleRgb: '245,197,66',
  },
  {
    id: 'cyber-violet',
    name: 'Cyber Violet',
    tag: 'AI SaaS',
    mode: 'dark',
    bg: '#090714',
    surface: 'rgba(22, 16, 42, 0.64)',
    surfaceSolid: '#141027',
    accent: '#A78BFA',
    accentHover: '#C4B5FD',
    accentInk: '#0B0718',
    secondary: '#22D3EE',
    text: '#F5F3FF',
    muted: '#C8C1E6',
    subtle: '#7B729C',
    border: 'rgba(167, 139, 250, 0.22)',
    orb1: 'rgba(139, 92, 246, 0.26)',
    orb2: 'rgba(34, 211, 238, 0.18)',
    orb3: 'rgba(88, 28, 135, 0.24)',
    particleRgb: '167,139,250',
  },
  {
    id: 'sunset-ember',
    name: 'Sunset Ember',
    tag: 'Warm',
    mode: 'dark',
    bg: '#0F0908',
    surface: 'rgba(32, 18, 15, 0.66)',
    surfaceSolid: '#1D110E',
    accent: '#FF6B35',
    accentHover: '#FF8859',
    accentInk: '#120806',
    secondary: '#FBBF24',
    text: '#FFF5F0',
    muted: '#DEC4B8',
    subtle: '#947368',
    border: 'rgba(255, 107, 53, 0.22)',
    orb1: 'rgba(255, 107, 53, 0.22)',
    orb2: 'rgba(251, 191, 36, 0.14)',
    orb3: 'rgba(154, 52, 18, 0.22)',
    particleRgb: '255,107,53',
  },
  {
    id: 'oceanic-teal',
    name: 'Oceanic Teal',
    tag: 'Modern',
    mode: 'dark',
    bg: '#061117',
    surface: 'rgba(12, 28, 38, 0.64)',
    surfaceSolid: '#0B1C26',
    accent: '#2DD4BF',
    accentHover: '#5EEAD4',
    accentInk: '#041216',
    secondary: '#38BDF8',
    text: '#F0FDFA',
    muted: '#B5D2DA',
    subtle: '#648391',
    border: 'rgba(45, 212, 191, 0.2)',
    orb1: 'rgba(45, 212, 191, 0.22)',
    orb2: 'rgba(56, 189, 248, 0.17)',
    orb3: 'rgba(14, 116, 144, 0.22)',
    particleRgb: '45,212,191',
  },
  {
    id: 'crimson-velvet',
    name: 'Crimson Velvet',
    tag: 'Bold',
    mode: 'dark',
    bg: '#100709',
    surface: 'rgba(34, 14, 20, 0.68)',
    surfaceSolid: '#1E0D12',
    accent: '#FB7185',
    accentHover: '#FDA4AF',
    accentInk: '#160508',
    secondary: '#F472B6',
    text: '#FFF1F2',
    muted: '#DEC0C5',
    subtle: '#8F6870',
    border: 'rgba(251, 113, 133, 0.22)',
    orb1: 'rgba(251, 113, 133, 0.22)',
    orb2: 'rgba(244, 114, 182, 0.15)',
    orb3: 'rgba(136, 19, 55, 0.26)',
    particleRgb: '251,113,133',
  },
  {
    id: 'monochrome-pro',
    name: 'Monochrome Pro',
    tag: 'Minimal',
    mode: 'dark',
    bg: '#0C0C0C',
    surface: 'rgba(26, 26, 26, 0.7)',
    surfaceSolid: '#161616',
    accent: '#FFFFFF',
    accentHover: '#E5E5E5',
    accentInk: '#0A0A0A',
    secondary: '#D4D4D4',
    text: '#FAFAFA',
    muted: '#C2C2C2',
    subtle: '#737373',
    border: 'rgba(255, 255, 255, 0.18)',
    orb1: 'rgba(255, 255, 255, 0.14)',
    orb2: 'rgba(163, 163, 163, 0.12)',
    orb3: 'rgba(82, 82, 82, 0.18)',
    particleRgb: '255,255,255',
  },
  {
    id: 'arctic-frost',
    name: 'Arctic Frost',
    tag: 'Light',
    mode: 'light',
    bg: '#F2F5FA',
    surface: 'rgba(255, 255, 255, 0.76)',
    surfaceSolid: '#FFFFFF',
    accent: '#2563EB',
    accentHover: '#1D4ED8',
    accentInk: '#FFFFFF',
    secondary: '#0EA5E9',
    text: '#0F172A',
    muted: '#334155',
    subtle: '#64748B',
    border: 'rgba(15, 23, 42, 0.13)',
    orb1: 'rgba(37, 99, 235, 0.14)',
    orb2: 'rgba(14, 165, 233, 0.14)',
    orb3: 'rgba(148, 163, 184, 0.22)',
    particleRgb: '37,99,235',
  },
  {
    id: 'sandstone-light',
    name: 'Sandstone Cream',
    tag: 'Light',
    mode: 'light',
    bg: '#F5EFE6',
    surface: 'rgba(255, 252, 246, 0.80)',
    surfaceSolid: '#FFFDF8',
    accent: '#D97706',
    accentHover: '#B45309',
    accentInk: '#FFFFFF',
    secondary: '#78716C',
    text: '#1C1917',
    muted: '#44403C',
    subtle: '#78716C',
    border: 'rgba(28, 25, 23, 0.13)',
    orb1: 'rgba(217, 119, 6, 0.14)',
    orb2: 'rgba(245, 158, 11, 0.12)',
    orb3: 'rgba(168, 162, 158, 0.22)',
    particleRgb: '180,83,9',
  },
];

const STORAGE_THEME = 'opareex_theme_v1';

interface ThemeContextValue {
  theme: ThemeSpec;
  setThemeId: (id: ThemeId) => void;
}

const ThemeContext = createContext<ThemeContextValue>({
  theme: THEMES[0],
  setThemeId: () => undefined,
});

export function ThemeProvider({ children }: { children: ReactNode }) {
  const [themeId, setThemeId] = useState<ThemeId>(() => {
    try {
      const saved = window.localStorage.getItem(STORAGE_THEME) as ThemeId | null;
      if (saved && THEMES.some((th) => th.id === saved)) return saved;
    } catch {
      // ignore
    }
    return 'acid-obsidian';
  });

  const theme = THEMES.find((th) => th.id === themeId) ?? THEMES[0];

  useEffect(() => {
    const r = document.documentElement;
    r.dataset.theme = theme.id;
    r.dataset.themeMode = theme.mode;
    r.style.setProperty('--bg', theme.bg);
    r.style.setProperty('--surface', theme.surface);
    r.style.setProperty('--surface-solid', theme.surfaceSolid);
    r.style.setProperty('--accent', theme.accent);
    r.style.setProperty('--accent-hover', theme.accentHover);
    r.style.setProperty('--accent-ink', theme.accentInk);
    r.style.setProperty('--secondary', theme.secondary);
    r.style.setProperty('--text', theme.text);
    r.style.setProperty('--muted', theme.muted);
    r.style.setProperty('--subtle', theme.subtle);
    r.style.setProperty('--border', theme.border);
    r.style.setProperty('--orb-1', theme.orb1);
    r.style.setProperty('--orb-2', theme.orb2);
    r.style.setProperty('--orb-3', theme.orb3);
    try {
      window.localStorage.setItem(STORAGE_THEME, theme.id);
    } catch {
      // ignore
    }
  }, [theme]);

  return (
    <ThemeContext.Provider value={{ theme, setThemeId }}>
      {children}
    </ThemeContext.Provider>
  );
}

export function useTheme() {
  return useContext(ThemeContext);
}
