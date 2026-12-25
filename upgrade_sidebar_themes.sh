set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/8 Updating src/types.ts with WorkTask & 'tasks' view..."
python3 - << 'PY_EOF'
with open("src/types.ts", "r", encoding="utf-8") as f:
    code = f.read()

if "| 'tasks'" not in code:
    code = code.replace("| 'auth';", "| 'auth'\n  | 'tasks';")

if "export interface WorkTask" not in code:
    code += """
export type TaskPriority = 'High' | 'Normal' | 'Low';
export type TaskStatus = 'To Do' | 'In Progress' | 'Done';
export type TaskCategory = 'Booking' | 'Follow-up' | 'Payment' | 'Order' | 'Team';

export interface WorkTask {
  id: string;
  title: string;
  category: TaskCategory;
  priority: TaskPriority;
  status: TaskStatus;
  assignee: string;
  dueLabel: string;
  createdAt: string;
}
"""

with open("src/types.ts", "w", encoding="utf-8") as f:
    f.write(code)
print("types.ts updated.")
PY_EOF

echo "2/8 Creating 10-Theme Engine (src/data/themes.tsx)..."
cat << 'OPX_EOF' > src/data/themes.tsx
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
OPX_EOF

echo "3/8 Creating smooth animated CustomCursor (src/components/CustomCursor.tsx)..."
cat << 'OPX_EOF' > src/components/CustomCursor.tsx
import { useEffect, useRef } from 'react';

/**
 * Silky 60fps custom cursor (desktop fine pointers only):
 * - Crisp center dot
 * - Spring-lerped outer ring that morphs/expands over interactive targets
 * - Click ripple wave on pointerdown
 */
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
    let rx = tx;
    let ry = ty;
    let visible = false;
    let hovering = false;
    let pressed = false;
    let rafId = 0;

    const show = () => {
      if (!visible) {
        visible = true;
        dot.style.opacity = '1';
        ring.style.opacity = '1';
      }
    };

    const onMove = (e: PointerEvent) => {
      tx = e.clientX;
      ty = e.clientY;
      show();
      const target = e.target as HTMLElement | null;
      hovering = Boolean(
        target?.closest('button, a, input, select, textarea, [role="button"], .glass-card-hover')
      );
      dot.style.transform = `translate3d(${tx - 4}px, ${ty - 4}px, 0) scale(${pressed ? 0.65 : hovering ? 1.5 : 1})`;
    };

    const onDown = (e: PointerEvent) => {
      pressed = true;
      ripple.style.left = `${e.clientX}px`;
      ripple.style.top = `${e.clientY}px`;
      ripple.classList.remove('cursor-ripple-active');
      void ripple.offsetWidth;
      ripple.classList.add('cursor-ripple-active');
    };

    const onUp = () => {
      pressed = false;
    };

    const onLeave = () => {
      visible = false;
      dot.style.opacity = '0';
      ring.style.opacity = '0';
    };

    const tick = () => {
      rx += (tx - rx) * 0.14;
      ry += (ty - ry) * 0.14;
      const scale = pressed ? 0.8 : hovering ? 1.55 : 1;
      ring.style.transform = `translate3d(${rx - 20}px, ${ry - 20}px, 0) scale(${scale})`;
      ring.style.borderColor = hovering ? 'var(--accent)' : 'var(--muted)';
      ring.style.backgroundColor = hovering
        ? 'color-mix(in srgb, var(--accent) 14%, transparent)'
        : 'transparent';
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
        className="fixed left-0 top-0 h-2 w-2 rounded-full opacity-0 will-change-transform"
        style={{
          backgroundColor: 'var(--accent)',
          boxShadow: '0 0 12px var(--accent)',
          transition: 'opacity 0.25s ease',
        }}
      />
      <div
        ref={ringRef}
        className="fixed left-0 top-0 h-10 w-10 rounded-full border-[1.5px] opacity-0 will-change-transform"
        style={{
          borderColor: 'var(--muted)',
          transition: 'opacity 0.25s ease, background-color 0.25s ease, border-color 0.2s ease',
        }}
      />
      <div ref={rippleRef} className="cursor-ripple" />
    </div>
  );
}
OPX_EOF

echo "4/8 Upgrading LuxuryBackground with theme-adaptive interactive Canvas particles..."
cat << 'OPX_EOF' > src/components/LuxuryBackground.tsx
import { useEffect, useRef } from 'react';
import { useTheme } from '../data/themes';
import { usePointerSpotlight } from '../hooks/useSmoothMotion';

interface Particle {
  x: number;
  y: number;
  vx: number;
  vy: number;
  r: number;
}

/**
 * Attractive, smooth, theme-reactive living background:
 * - Soft drifting aurora mesh orbs synced to CSS theme variables
 * - Subtle interactive 60fps Canvas constellation reacting gently to cursor
 * - Architectural grid shimmer
 */
export function LuxuryBackground() {
  const { theme } = useTheme();
  const spotRef = useRef<HTMLDivElement>(null);
  const canvasRef = useRef<HTMLCanvasElement>(null);
  usePointerSpotlight(spotRef);

  useEffect(() => {
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    const rgb = theme.particleRgb;
    const isMobile = window.innerWidth < 768;
    const count = isMobile ? 22 : 46;
    const maxDist = isMobile ? 95 : 135;

    let w = (canvas.width = window.innerWidth);
    let h = (canvas.height = window.innerHeight);
    let mouseX = -999;
    let mouseY = -999;
    let rafId = 0;

    const particles: Particle[] = Array.from({ length: count }, () => ({
      x: Math.random() * w,
      y: Math.random() * h,
      vx: (Math.random() - 0.5) * 0.42,
      vy: (Math.random() - 0.5) * 0.42,
      r: 1.2 + Math.random() * 1.8,
    }));

    const onResize = () => {
      w = canvas.width = window.innerWidth;
      h = canvas.height = window.innerHeight;
    };
    const onMove = (e: PointerEvent) => {
      mouseX = e.clientX;
      mouseY = e.clientY;
    };
    const onLeave = () => {
      mouseX = -999;
      mouseY = -999;
    };

    const draw = () => {
      ctx.clearRect(0, 0, w, h);

      for (let i = 0; i < particles.length; i++) {
        const p = particles[i];
        p.x += p.vx;
        p.y += p.vy;
        if (p.x < 0 || p.x > w) p.vx *= -1;
        if (p.y < 0 || p.y > h) p.vy *= -1;

        ctx.beginPath();
        ctx.arc(p.x, p.y, p.r, 0, Math.PI * 2);
        ctx.fillStyle = `rgba(${rgb}, 0.52)`;
        ctx.fill();

        for (let j = i + 1; j < particles.length; j++) {
          const q = particles[j];
          const dx = p.x - q.x;
          const dy = p.y - q.y;
          const dist = Math.hypot(dx, dy);
          if (dist < maxDist) {
            ctx.beginPath();
            ctx.moveTo(p.x, p.y);
            ctx.lineTo(q.x, q.y);
            ctx.strokeStyle = `rgba(${rgb}, ${(1 - dist / maxDist) * 0.22})`;
            ctx.lineWidth = 0.8;
            ctx.stroke();
          }
        }

        const mdx = p.x - mouseX;
        const mdy = p.y - mouseY;
        const mdist = Math.hypot(mdx, mdy);
        if (mdist < 165) {
          ctx.beginPath();
          ctx.moveTo(p.x, p.y);
          ctx.lineTo(mouseX, mouseY);
          ctx.strokeStyle = `rgba(${rgb}, ${(1 - mdist / 165) * 0.36})`;
          ctx.lineWidth = 1;
          ctx.stroke();
        }
      }

      rafId = window.requestAnimationFrame(draw);
    };

    window.addEventListener('resize', onResize, { passive: true });
    window.addEventListener('pointermove', onMove, { passive: true });
    document.addEventListener('mouseleave', onLeave);
    rafId = window.requestAnimationFrame(draw);

    return () => {
      window.removeEventListener('resize', onResize);
      window.removeEventListener('pointermove', onMove);
      document.removeEventListener('mouseleave', onLeave);
      window.cancelAnimationFrame(rafId);
    };
  }, [theme.particleRgb]);

  return (
    <div
      aria-hidden="true"
      className="pointer-events-none fixed inset-0 z-0 overflow-hidden transition-colors duration-500"
      style={{ backgroundColor: 'var(--bg)' }}
    >
      {/* Drifting Aurora Mesh Pools (100% theme-variable driven) */}
      <div
        className="bg-orb-1 absolute -left-[16%] -top-[18%] h-[560px] w-[560px] rounded-full will-change-transform sm:h-[720px] sm:w-[720px]"
        style={{ background: 'radial-gradient(circle, var(--orb-1) 0%, transparent 68%)' }}
      />
      <div
        className="bg-orb-2 absolute -right-[14%] top-[8%] h-[520px] w-[520px] rounded-full will-change-transform sm:h-[680px] sm:w-[680px]"
        style={{ background: 'radial-gradient(circle, var(--orb-2) 0%, transparent 70%)' }}
      />
      <div
        className="bg-orb-3 absolute bottom-[-20%] left-[20%] h-[520px] w-[680px] rounded-full will-change-transform sm:h-[640px] sm:w-[860px]"
        style={{ background: 'radial-gradient(circle, var(--orb-3) 0%, transparent 72%)' }}
      />

      {/* Cursor spotlight */}
      <div
        ref={spotRef}
        className="hidden h-[480px] w-[480px] rounded-full will-change-transform md:block"
        style={{
          position: 'absolute',
          left: 0,
          top: 0,
          background:
            'radial-gradient(circle, var(--orb-1) 0%, transparent 68%)',
        }}
      />

      {/* Subtle architectural grid */}
      <div
        className="bg-grid-pulse absolute inset-0"
        style={{
          backgroundImage:
            'linear-gradient(to right, var(--border) 1px, transparent 1px), linear-gradient(to bottom, var(--border) 1px, transparent 1px)',
          backgroundSize: '64px 64px',
          opacity: theme.mode === 'light' ? 0.55 : 0.35,
          maskImage:
            'radial-gradient(ellipse 92% 85% at 50% 42%, rgba(0,0,0,0.9) 35%, transparent 100%)',
          WebkitMaskImage:
            'radial-gradient(ellipse 92% 85% at 50% 42%, rgba(0,0,0,0.9) 35%, transparent 100%)',
        }}
      />

      {/* Interactive Constellation Particle Canvas */}
      <canvas ref={canvasRef} className="absolute inset-0 h-full w-full opacity-80" />

      {/* Gliding ambient sheen beam */}
      <div className="bg-light-beam-a absolute -inset-y-[20%] left-0 w-[34%]" />
    </div>
  );
}
OPX_EOF

echo "5/8 Updating BrandLogo to react to all 10 themes..."
cat << 'OPX_EOF' > src/components/BrandLogo.tsx
interface BrandLogoProps {
  compact?: boolean;
  showWordmark?: boolean;
}

export function BrandLogo({ compact = false, showWordmark = true }: BrandLogoProps) {
  return (
    <div className="logo-root inline-flex items-center gap-2.5 select-none">
      <div className={`logo-ring ${compact ? 'h-9 w-9 rounded-[11px]' : 'h-10 w-10 rounded-[13px]'}`}>
        <div
          className={`relative flex h-full w-full items-center justify-center overflow-hidden ${
            compact ? 'rounded-[9.5px]' : 'rounded-[11.5px]'
          }`}
          style={{ backgroundColor: 'var(--bg)' }}
        >
          <div
            className="logo-aura pointer-events-none absolute inset-0"
            style={{
              background:
                'radial-gradient(circle at 50% 45%, var(--orb-1) 0%, transparent 78%)',
            }}
          />
          <svg
            viewBox="0 0 36 36"
            className={`relative z-10 ${compact ? 'h-5 w-5' : 'h-6 w-6'}`}
            fill="none"
          >
            <circle
              cx="18"
              cy="18"
              r="14"
              stroke="var(--accent)"
              strokeOpacity="0.5"
              strokeWidth="1.2"
              strokeDasharray="4 4"
              className="logo-orbit"
              style={{ transformOrigin: '18px 18px' }}
            />
            <path
              d="M18 6.5C11.65 6.5 6.5 11.42 6.5 17.5C6.5 19.62 7.13 21.6 8.22 23.28L6.8 29L12.78 27.62C14.36 28.39 16.13 28.82 18 28.82C24.35 28.82 29.5 23.9 29.5 17.82C29.5 11.74 24.35 6.5 18 6.5Z"
              stroke="var(--text)"
              strokeWidth="1.7"
              strokeLinejoin="round"
              fill="var(--orb-1)"
            />
            <path
              d="M18 11.2L19.55 15.85L24.2 17.4L19.55 18.95L18 23.6L16.45 18.95L11.8 17.4L16.45 15.85L18 11.2Z"
              fill="var(--accent)"
              className="logo-spark"
              style={{ transformOrigin: '18px 17.4px' }}
            />
            <circle cx="24.2" cy="11.2" r="1.4" fill="var(--text)" className="logo-node" />
          </svg>
        </div>

        <span className="absolute -right-0.5 -top-0.5 z-20 flex h-2.5 w-2.5">
          <span
            className="live-ping absolute inline-flex h-full w-full rounded-full"
            style={{ backgroundColor: 'var(--accent)' }}
          />
          <span
            className="relative inline-flex h-2.5 w-2.5 rounded-full border"
            style={{ backgroundColor: 'var(--accent)', borderColor: 'var(--bg)' }}
          />
        </span>
      </div>

      {showWordmark && (
        <div className="min-w-0">
          <div className="flex items-center gap-1.5">
            <span className="text-aurora-fast truncate text-[15px] font-extrabold leading-none tracking-tight">
              Opareex
            </span>
            <span
              className="rounded-md px-1.5 py-0.5 text-[9px] font-extrabold uppercase tracking-wider"
              style={{
                backgroundColor: 'var(--accent)',
                color: 'var(--accent-ink)',
              }}
            >
              AI
            </span>
          </div>
          <p className="mt-1 truncate text-[10.5px] font-medium leading-none text-[#6F7780]">
            WhatsApp Utility • 24/7
          </p>
        </div>
      )}
    </div>
  );
}
OPX_EOF

echo "6/8 Creating collapsible Left Sidebar (src/components/Sidebar.tsx) & WorkManagerView..."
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
    { id: 'tasks', label: 'Tasks / Work', icon: CheckSquare, badge: pendingTasksCount },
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
      {/* Theme Switcher Button */}
      <button
        onClick={() => setThemeOpen(true)}
        className={`btn-glass-pro flex w-full items-center gap-2.5 rounded-xl px-3 py-2 text-xs font-semibold ${
          isMini ? 'justify-center px-2' : 'justify-between'
        }`}
        style={{ color: 'var(--text)' }}
      >
        <span className="flex items-center gap-2">
          <Palette className="h-4 w-4 shrink-0" style={{ color: 'var(--accent)' }} />
          {!isMini && <span className="truncate">{theme.name}</span>}
        </span>
        {!isMini && (
          <span
            className="h-3.5 w-3.5 shrink-0 rounded-full border border-white/30"
            style={{ backgroundColor: theme.accent }}
          />
        )}
      </button>

      {/* Language Picker Button */}
      <button
        onClick={() => setLangOpen(true)}
        className={`btn-glass-pro flex w-full items-center gap-2.5 rounded-xl px-3 py-2 text-xs font-semibold ${
          isMini ? 'justify-center px-2' : 'justify-between'
        }`}
        style={{ color: 'var(--text)' }}
      >
        <span className="flex items-center gap-2">
          <Languages className="h-4 w-4 shrink-0" style={{ color: 'var(--accent)' }} />
          {!isMini && <span className="truncate">{meta.nativeName}</span>}
        </span>
        {!isMini && <span>{meta.flag}</span>}
      </button>

      {/* Account / Login */}
      {authUser ? (
        <div
          className={`flex items-center gap-2 rounded-xl border px-2.5 py-2 ${
            isMini ? 'justify-center' : 'justify-between'
          }`}
          style={{ borderColor: 'var(--border)', backgroundColor: 'var(--surface)' }}
        >
          <button
            onClick={() => handleNav('dashboard')}
            className="flex min-w-0 items-center gap-2 text-left"
          >
            <UserCircle2 className="h-5 w-5 shrink-0" style={{ color: 'var(--accent)' }} />
            {!isMini && (
              <div className="min-w-0">
                <p className="truncate text-xs font-bold" style={{ color: 'var(--text)' }}>
                  {authUser.name}
                </p>
                <p className="truncate text-[10px]" style={{ color: 'var(--subtle)' }}>
                  {authUser.businessName}
                </p>
              </div>
            )}
          </button>
          {!isMini && (
            <button
              onClick={onLogout}
              title={t.logout}
              className="rounded-lg p-1.5 opacity-75 hover:opacity-100"
              style={{ color: 'var(--text)' }}
            >
              <LogOut className="h-3.5 w-3.5" />
            </button>
          )}
        </div>
      ) : (
        <button
          onClick={() => handleNav('auth')}
          className="btn-liquid flex w-full items-center justify-center gap-2 rounded-xl px-3 py-2.5 text-xs font-extrabold"
        >
          <LogIn className="h-4 w-4 shrink-0" />
          {!isMini && (
            <span>
              {t.login} / {t.register}
            </span>
          )}
        </button>
      )}

      {!isMini && (
        <button
          onClick={onReset}
          className="flex w-full items-center justify-center gap-1.5 rounded-xl py-1.5 text-[11px] font-medium opacity-70 hover:opacity-100"
          style={{ color: 'var(--muted)' }}
        >
          <RotateCcw className="h-3 w-3" /> Reset Demo Data
        </button>
      )}
    </div>
  );

  return (
    <>
      {/* DESKTOP LEFT VERTICAL SIDEBAR */}
      <aside
        className={`liquid-dock sticky top-0 z-40 hidden h-[100dvh] shrink-0 flex-col border-y-0 border-l-0 p-3 transition-[width] duration-300 lg:flex ${
          collapsed ? 'w-[78px]' : 'w-[258px]'
        }`}
        style={{ transitionTimingFunction: 'cubic-bezier(0.22, 1, 0.36, 1)' }}
      >
        {/* Brand + Collapse Toggle */}
        <div
          className={`mb-4 flex items-center ${
            collapsed ? 'justify-center' : 'justify-between'
          } gap-2 px-1 pt-1`}
        >
          <button onClick={() => handleNav('landing')} className="min-w-0 text-left">
            <BrandLogo compact={collapsed} showWordmark={!collapsed} />
          </button>
          {!collapsed && (
            <button
              onClick={onToggleCollapse}
              title="Collapse sidebar"
              className="rounded-lg border p-1.5 hover:opacity-100"
              style={{ borderColor: 'var(--border)', color: 'var(--muted)' }}
            >
              <ChevronLeft className="h-4 w-4" />
            </button>
          )}
        </div>

        {collapsed && (
          <button
            onClick={onToggleCollapse}
            title="Expand sidebar"
            className="mx-auto mb-3 rounded-lg border p-1.5"
            style={{ borderColor: 'var(--border)', color: 'var(--muted)' }}
          >
            <ChevronRight className="h-4 w-4" />
          </button>
        )}

        {/* Navigation Links */}
        <nav aria-label="Sidebar" className="flex-1 space-y-1 overflow-y-auto pr-0.5">
          {navItems.map((item) => {
            const Icon = item.icon;
            const active = activeTab === item.id;
            return (
              <button
                key={item.id}
                onClick={() => handleNav(item.id)}
                title={collapsed ? item.label : undefined}
                className={`group flex w-full items-center gap-3 rounded-xl px-3 py-2.5 text-sm font-semibold transition-all duration-300 ${
                  collapsed ? 'justify-center px-2' : 'justify-between'
                } ${active ? 'nav-tab-active font-extrabold' : ''}`}
                style={active ? undefined : { color: 'var(--muted)' }}
              >
                <span className="flex min-w-0 items-center gap-3">
                  <Icon className="h-4 w-4 shrink-0 transition-transform duration-300 group-hover:scale-110" />
                  {!collapsed && <span className="truncate">{item.label}</span>}
                </span>
                {!collapsed && item.badge !== undefined && item.badge > 0 && (
                  <span
                    className="inline-flex min-w-[20px] items-center justify-center rounded-full px-1.5 py-0.5 text-[10px] font-extrabold leading-none"
                    style={
                      active
                        ? { backgroundColor: 'var(--accent-ink)', color: 'var(--accent)' }
                        : { backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' }
                    }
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

      {/* MOBILE COMPACT TOP BAR (< lg) */}
      <header className="sticky top-0 z-40 px-2.5 pt-2 lg:hidden">
        <div className="liquid-dock flex items-center justify-between gap-2 rounded-2xl px-3 py-2">
          <div className="flex items-center gap-2">
            <button
              onClick={() => setMobileOpen(true)}
              aria-label="Open menu"
              className="rounded-xl border p-2"
              style={{ borderColor: 'var(--border)', color: 'var(--text)' }}
            >
              <Menu className="h-4 w-4" />
            </button>
            <button onClick={() => handleNav('landing')}>
              <BrandLogo compact showWordmark={false} />
            </button>
          </div>
          <div className="flex items-center gap-1.5">
            <button
              onClick={() => setThemeOpen(true)}
              aria-label="Change theme"
              className="flex items-center gap-1.5 rounded-xl border px-2.5 py-1.5 text-xs font-semibold"
              style={{ borderColor: 'var(--border)', color: 'var(--text)' }}
            >
              <span
                className="h-3.5 w-3.5 rounded-full"
                style={{ backgroundColor: theme.accent }}
              />
              <Palette className="h-3.5 w-3.5" />
            </button>
            <button
              onClick={() => setLangOpen(true)}
              aria-label="Change language"
              className="rounded-xl border px-2.5 py-1.5 text-xs font-semibold"
              style={{ borderColor: 'var(--border)', color: 'var(--text)' }}
            >
              {meta.flag}
            </button>
            {!authUser && (
              <button
                onClick={() => handleNav('auth')}
                className="btn-liquid rounded-xl px-2.5 py-1.5 text-xs font-extrabold"
              >
                {t.login}
              </button>
            )}
          </div>
        </div>
      </header>

      {/* MOBILE SLIDE-OUT LEFT DRAWER */}
      {mobileOpen && (
        <div className="fixed inset-0 z-50 flex lg:hidden">
          <div
            className="absolute inset-0 bg-black/60 backdrop-blur-sm"
            onClick={() => setMobileOpen(false)}
          />
          <aside className="liquid-dock animate-slide-in-left relative z-10 flex h-full w-[276px] max-w-[85vw] flex-col p-4">
            <div className="mb-5 flex items-center justify-between">
              <BrandLogo compact />
              <button
                onClick={() => setMobileOpen(false)}
                className="rounded-lg border p-1.5"
                style={{ borderColor: 'var(--border)', color: 'var(--text)' }}
              >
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
                    className={`flex w-full items-center justify-between rounded-xl px-3.5 py-2.5 text-sm font-semibold ${
                      active ? 'nav-tab-active font-extrabold' : ''
                    }`}
                    style={active ? undefined : { color: 'var(--muted)' }}
                  >
                    <span className="flex items-center gap-3">
                      <Icon className="h-4 w-4" />
                      {item.label}
                    </span>
                    {item.badge !== undefined && item.badge > 0 && (
                      <span
                        className="rounded-full px-1.5 py-0.5 text-[10px] font-extrabold"
                        style={
                          active
                            ? { backgroundColor: 'var(--accent-ink)', color: 'var(--accent)' }
                            : { backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' }
                        }
                      >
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
                className={`relative flex min-w-[58px] flex-1 flex-col items-center gap-0.5 rounded-xl px-1.5 py-1.5 text-[10px] font-semibold ${
                  active ? 'nav-tab-active font-extrabold' : ''
                }`}
                style={active ? undefined : { color: 'var(--muted)' }}
              >
                <Icon className="h-4 w-4" />
                <span className="truncate">{item.label.split(' ')[0]}</span>
              </button>
            );
          })}
        </div>
      </nav>

      {/* THEME PICKER MODAL (10 CURATED DARK & LIGHT PALETTES) */}
      {themeOpen && (
        <div className="fixed inset-0 z-[70] flex items-center justify-center p-4">
          <div
            className="absolute inset-0 bg-black/65 backdrop-blur-md"
            onClick={() => setThemeOpen(false)}
          />
          <div className="glass-card animate-view-enter relative z-10 max-h-[88dvh] w-full max-w-2xl overflow-y-auto rounded-3xl p-5 sm:p-6">
            <div className="flex items-center justify-between gap-3">
              <div>
                <h2 className="text-lg font-extrabold" style={{ color: 'var(--text)' }}>
                  Choose Website Theme (10 Palettes)
                </h2>
                <p className="text-xs" style={{ color: 'var(--subtle)' }}>
                  Dark & Light luxury color patterns — updates logo, cursor, glass & background live.
                </p>
              </div>
              <button
                onClick={() => setThemeOpen(false)}
                className="rounded-xl border p-2"
                style={{ borderColor: 'var(--border)', color: 'var(--text)' }}
              >
                <X className="h-4 w-4" />
              </button>
            </div>

            <div className="mt-5 grid gap-3 sm:grid-cols-2">
              {THEMES.map((th) => {
                const selected = th.id === theme.id;
                return (
                  <button
                    key={th.id}
                    onClick={() => {
                      setThemeId(th.id);
                      setThemeOpen(false);
                    }}
                    className={`flex items-center justify-between rounded-2xl border p-3.5 text-left transition ${
                      selected ? 'ring-2' : ''
                    }`}
                    style={{
                      backgroundColor: th.bg,
                      borderColor: selected ? th.accent : th.border,
                      boxShadow: selected ? `0 0 26px -10px ${th.accent}` : undefined,
                    }}
                  >
                    <div>
                      <div className="flex items-center gap-2">
                        <span className="text-sm font-extrabold" style={{ color: th.text }}>
                          {th.name}
                        </span>
                        <span
                          className="rounded-full px-2 py-0.5 text-[9px] font-extrabold uppercase"
                          style={{ backgroundColor: th.accent, color: th.accentInk }}
                        >
                          {th.tag}
                        </span>
                      </div>
                      <div className="mt-2.5 flex items-center gap-1.5">
                        {[th.bg, th.accent, th.secondary, th.text, th.subtle].map((hex) => (
                          <span
                            key={hex}
                            title={hex}
                            className="h-5 w-5 rounded-full border border-black/20 shadow-inner"
                            style={{ backgroundColor: hex }}
                          />
                        ))}
                      </div>
                    </div>
                    {selected && (
                      <span
                        className="flex h-7 w-7 shrink-0 items-center justify-center rounded-full"
                        style={{ backgroundColor: th.accent, color: th.accentInk }}
                      >
                        <Check className="h-4 w-4" />
                      </span>
                    )}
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
          <div
            className="absolute inset-0 bg-black/65 backdrop-blur-md"
            onClick={() => setLangOpen(false)}
          />
          <div className="glass-card animate-view-enter relative z-10 w-full max-w-md rounded-3xl p-5">
            <div className="mb-4 flex items-center justify-between">
              <h2 className="text-base font-extrabold" style={{ color: 'var(--text)' }}>
                Select Language (12)
              </h2>
              <button
                onClick={() => setLangOpen(false)}
                className="rounded-xl border p-1.5"
                style={{ borderColor: 'var(--border)', color: 'var(--text)' }}
              >
                <X className="h-4 w-4" />
              </button>
            </div>
            <div className="grid max-h-[60dvh] grid-cols-2 gap-2 overflow-y-auto">
              {LANGUAGES.map((l) => (
                <button
                  key={l.code}
                  onClick={() => {
                    setLang(l.code);
                    setLangOpen(false);
                  }}
                  className="flex items-center justify-between rounded-xl border px-3 py-2.5 text-xs font-semibold"
                  style={
                    lang === l.code
                      ? {
                          backgroundColor: 'var(--accent)',
                          color: 'var(--accent-ink)',
                          borderColor: 'var(--accent)',
                        }
                      : {
                          backgroundColor: 'var(--surface)',
                          color: 'var(--text)',
                          borderColor: 'var(--border)',
                        }
                  }
                >
                  <span className="flex items-center gap-2 truncate">
                    <span>{l.flag}</span>
                    <span className="truncate">{l.nativeName}</span>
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

cat << 'OPX_EOF' > src/components/WorkManagerView.tsx
import { useMemo, useState, type FormEvent } from 'react';
import {
  ArrowRight,
  CheckCircle2,
  Circle,
  Columns3,
  List,
  Plus,
  Search,
  Trash2,
  User,
} from 'lucide-react';
import type {
  DueItem,
  StaffMember,
  TaskCategory,
  TaskPriority,
  TaskStatus,
  ViewTab,
  WorkTask,
} from '../types';
import { formatBDT } from '../data/seed';

interface WorkManagerViewProps {
  tasks: WorkTask[];
  staff: StaffMember[];
  pastDues: DueItem[];
  attentionCount: number;
  queuedCount: number;
  onAddTask: (task: Omit<WorkTask, 'id' | 'createdAt' | 'status'>) => void;
  onSetStatus: (id: string, status: TaskStatus) => void;
  onDeleteTask: (id: string) => void;
  onNavigate: (tab: ViewTab) => void;
}

const PRIORITIES: TaskPriority[] = ['High', 'Normal', 'Low'];
const CATEGORIES: TaskCategory[] = ['Booking', 'Follow-up', 'Payment', 'Order', 'Team'];
const STATUSES: TaskStatus[] = ['To Do', 'In Progress', 'Done'];

export function WorkManagerView({
  tasks,
  staff,
  pastDues,
  attentionCount,
  queuedCount,
  onAddTask,
  onSetStatus,
  onDeleteTask,
  onNavigate,
}: WorkManagerViewProps) {
  const [layout, setLayout] = useState<'board' | 'list'>('board');
  const [search, setSearch] = useState('');
  const [categoryFilter, setCategoryFilter] = useState<'All' | TaskCategory>('All');

  const [title, setTitle] = useState('');
  const [priority, setPriority] = useState<TaskPriority>('Normal');
  const [category, setCategory] = useState<TaskCategory>('Follow-up');
  const [assignee, setAssignee] = useState(staff[0]?.name ?? 'Owner');
  const [dueLabel, setDueLabel] = useState('Today');

  const filtered = useMemo(() => {
    const q = search.trim().toLowerCase();
    return tasks
      .filter((t) => categoryFilter === 'All' || t.category === categoryFilter)
      .filter(
        (t) =>
          !q ||
          t.title.toLowerCase().includes(q) ||
          t.assignee.toLowerCase().includes(q) ||
          t.category.toLowerCase().includes(q)
      );
  }, [tasks, search, categoryFilter]);

  const todoCount = tasks.filter((t) => t.status === 'To Do').length;
  const progCount = tasks.filter((t) => t.status === 'In Progress').length;
  const doneCount = tasks.filter((t) => t.status === 'Done').length;
  const overdueTotal = pastDues.reduce((s, d) => s + d.amount, 0);

  const handleSubmit = (e: FormEvent) => {
    e.preventDefault();
    if (!title.trim()) return;
    onAddTask({
      title: title.trim(),
      priority,
      category,
      assignee,
      dueLabel,
    });
    setTitle('');
  };

  const nextStatus = (status: TaskStatus): TaskStatus =>
    status === 'To Do' ? 'In Progress' : status === 'In Progress' ? 'Done' : 'To Do';

  return (
    <div className="mx-auto max-w-7xl px-4 py-6 sm:px-6">
      {/* Header */}
      <div className="flex flex-wrap items-end justify-between gap-3">
        <div>
          <p className="text-xs font-bold uppercase tracking-widest text-[#C7FF2E]">
            Easy Work Management System
          </p>
          <h1 className="mt-1 text-2xl font-extrabold text-[#F7F7F1] sm:text-3xl">
            Daily Tasks, Follow-ups & Team Board
          </h1>
        </div>

        <div className="flex items-center gap-1 rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] p-1">
          <button
            onClick={() => setLayout('board')}
            className={`inline-flex items-center gap-1.5 rounded-lg px-3 py-1.5 text-xs font-bold ${
              layout === 'board' ? 'nav-tab-active' : 'text-[#C9D0D6]'
            }`}
          >
            <Columns3 className="h-3.5 w-3.5" /> Board
          </button>
          <button
            onClick={() => setLayout('list')}
            className={`inline-flex items-center gap-1.5 rounded-lg px-3 py-1.5 text-xs font-bold ${
              layout === 'list' ? 'nav-tab-active' : 'text-[#C9D0D6]'
            }`}
          >
            <List className="h-3.5 w-3.5" /> List
          </button>
        </div>
      </div>

      {/* Live Action Shortcuts */}
      <div className="mt-5 grid grid-cols-2 gap-3 lg:grid-cols-4">
        <button
          onClick={() => onNavigate('inbox')}
          className="glass-card glass-card-hover rounded-2xl p-4 text-left"
        >
          <p className="text-[11px] font-semibold text-[#6F7780]">Human Handoffs</p>
          <p className="mt-1 text-2xl font-extrabold text-[#F7F7F1]">{attentionCount}</p>
          <p className="mt-1 text-[11px] font-bold text-[#C7FF2E]">Open Inbox →</p>
        </button>
        <button
          onClick={() => onNavigate('booking')}
          className="glass-card glass-card-hover rounded-2xl p-4 text-left"
        >
          <p className="text-[11px] font-semibold text-[#6F7780]">Queued Reminders</p>
          <p className="mt-1 text-2xl font-extrabold text-[#F7F7F1]">{queuedCount}</p>
          <p className="mt-1 text-[11px] font-bold text-[#C7FF2E]">Send Queue →</p>
        </button>
        <button
          onClick={() => onNavigate('booking')}
          className="glass-card glass-card-hover rounded-2xl p-4 text-left"
        >
          <p className="text-[11px] font-semibold text-[#6F7780]">Overdue Dues</p>
          <p className="mt-1 text-2xl font-extrabold text-[#F7F7F1]">{formatBDT(overdueTotal)}</p>
          <p className="mt-1 text-[11px] font-bold text-[#C7FF2E]">Collect via bKash →</p>
        </button>
        <div className="glass-card rounded-2xl p-4">
          <p className="text-[11px] font-semibold text-[#6F7780]">Task Progress</p>
          <p className="mt-1 text-2xl font-extrabold text-[#F7F7F1]">
            {doneCount}/{tasks.length}
          </p>
          <p className="mt-1 text-[11px] text-[#C9D0D6]">
            {todoCount} To Do • {progCount} Active
          </p>
        </div>
      </div>

      {/* Quick Add Task Bar */}
      <form
        onSubmit={handleSubmit}
        className="glass-card mt-5 grid gap-2.5 rounded-2xl p-4 sm:grid-cols-2 lg:grid-cols-12"
      >
        <input
          type="text"
          value={title}
          onChange={(e) => setTitle(e.target.value)}
          placeholder="Add new task (e.g., Call Nusrat for bridal trial confirmation)..."
          className="rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] px-3.5 py-2.5 text-sm text-[#F7F7F1] placeholder-[#6F7780] outline-none focus:border-[#C7FF2E] sm:col-span-2 lg:col-span-4"
        />
        <select
          value={category}
          onChange={(e) => setCategory(e.target.value as TaskCategory)}
          className="rounded-xl border border-[#C9D0D6]/20 bg-[#0A0A0A] px-3 py-2.5 text-xs font-semibold text-[#F7F7F1] outline-none lg:col-span-2"
        >
          {CATEGORIES.map((c) => (
            <option key={c}>{c}</option>
          ))}
        </select>
        <select
          value={priority}
          onChange={(e) => setPriority(e.target.value as TaskPriority)}
          className="rounded-xl border border-[#C9D0D6]/20 bg-[#0A0A0A] px-3 py-2.5 text-xs font-semibold text-[#F7F7F1] outline-none lg:col-span-1"
        >
          {PRIORITIES.map((p) => (
            <option key={p}>{p}</option>
          ))}
        </select>
        <select
          value={assignee}
          onChange={(e) => setAssignee(e.target.value)}
          className="rounded-xl border border-[#C9D0D6]/20 bg-[#0A0A0A] px-3 py-2.5 text-xs font-semibold text-[#F7F7F1] outline-none lg:col-span-2"
        >
          <option value="Owner">Owner</option>
          {staff.map((st) => (
            <option key={st.id} value={st.name}>
              {st.name}
            </option>
          ))}
        </select>
        <select
          value={dueLabel}
          onChange={(e) => setDueLabel(e.target.value)}
          className="rounded-xl border border-[#C9D0D6]/20 bg-[#0A0A0A] px-3 py-2.5 text-xs font-semibold text-[#F7F7F1] outline-none lg:col-span-1"
        >
          <option>Today</option>
          <option>Tomorrow</option>
          <option>This Week</option>
        </select>
        <button
          type="submit"
          className="btn-liquid inline-flex items-center justify-center gap-1.5 rounded-xl px-4 py-2.5 text-xs font-extrabold sm:col-span-2 lg:col-span-2"
        >
          <Plus className="h-4 w-4" /> Add Task
        </button>
      </form>

      {/* Filters */}
      <div className="mt-4 flex flex-wrap items-center justify-between gap-3">
        <div className="no-scrollbar flex items-center gap-1.5 overflow-x-auto">
          {(['All', ...CATEGORIES] as const).map((c) => (
            <button
              key={c}
              onClick={() => setCategoryFilter(c)}
              className={`shrink-0 rounded-full border px-3 py-1 text-xs font-semibold ${
                categoryFilter === c
                  ? 'nav-tab-active border-transparent font-extrabold'
                  : 'border-[#C9D0D6]/20 text-[#C9D0D6]'
              }`}
            >
              {c}
            </button>
          ))}
        </div>
        <div className="relative w-full sm:w-56">
          <Search className="pointer-events-none absolute left-3 top-1/2 h-3.5 w-3.5 -translate-y-1/2 text-[#6F7780]" />
          <input
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            placeholder="Search work..."
            className="w-full rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] py-2 pl-8 pr-3 text-xs text-[#F7F7F1] placeholder-[#6F7780] outline-none focus:border-[#C7FF2E]"
          />
        </div>
      </div>

      {/* BOARD OR LIST */}
      {layout === 'board' ? (
        <div className="mt-5 grid gap-4 lg:grid-cols-3">
          {STATUSES.map((col) => {
            const colTasks = filtered.filter((t) => t.status === col);
            return (
              <div key={col} className="glass-card rounded-2xl p-4">
                <div className="mb-3 flex items-center justify-between">
                  <h2 className="text-sm font-extrabold text-[#F7F7F1]">{col}</h2>
                  <span className="rounded-full bg-[#C7FF2E]/15 px-2 py-0.5 text-[11px] font-bold text-[#C7FF2E]">
                    {colTasks.length}
                  </span>
                </div>
                <div className="space-y-2.5">
                  {colTasks.length === 0 ? (
                    <p className="rounded-xl border border-dashed border-[#C9D0D6]/20 py-6 text-center text-xs text-[#6F7780]">
                      No tasks in {col}
                    </p>
                  ) : (
                    colTasks.map((task) => (
                      <div
                        key={task.id}
                        className="rounded-xl border border-[#C9D0D6]/18 bg-[#F7F7F1]/[0.04] p-3.5 transition hover:border-[#C7FF2E]/50"
                      >
                        <div className="flex items-start justify-between gap-2">
                          <span
                            className={`rounded-full px-2 py-0.5 text-[10px] font-bold ${
                              task.priority === 'High'
                                ? 'bg-[#C7FF2E] text-[#0A0A0A]'
                                : task.priority === 'Normal'
                                  ? 'bg-[#C9D0D6]/20 text-[#F7F7F1]'
                                  : 'bg-[#6F7780]/25 text-[#C9D0D6]'
                            }`}
                          >
                            {task.priority}
                          </span>
                          <span className="text-[10px] font-semibold text-[#6F7780]">
                            {task.dueLabel}
                          </span>
                        </div>
                        <p
                          className={`mt-2 text-sm font-bold ${
                            task.status === 'Done'
                              ? 'text-[#6F7780] line-through'
                              : 'text-[#F7F7F1]'
                          }`}
                        >
                          {task.title}
                        </p>
                        <div className="mt-2 flex flex-wrap items-center justify-between gap-2 text-[11px] text-[#C9D0D6]">
                          <span className="inline-flex items-center gap-1">
                            <User className="h-3 w-3 text-[#C7FF2E]" /> {task.assignee}
                          </span>
                          <span className="rounded-md bg-[#F7F7F1]/[0.06] px-1.5 py-0.5 text-[10px]">
                            {task.category}
                          </span>
                        </div>
                        <div className="mt-3 flex items-center justify-between border-t border-[#C9D0D6]/12 pt-2.5">
                          <button
                            onClick={() => onSetStatus(task.id, nextStatus(task.status))}
                            className="inline-flex items-center gap-1 text-[11px] font-bold text-[#C7FF2E] hover:underline"
                          >
                            {task.status === 'Done' ? 'Reopen' : `Move to ${nextStatus(task.status)}`}
                            <ArrowRight className="h-3 w-3" />
                          </button>
                          <button
                            onClick={() => onDeleteTask(task.id)}
                            aria-label="Delete task"
                            className="text-[#6F7780] hover:text-rose-400"
                          >
                            <Trash2 className="h-3.5 w-3.5" />
                          </button>
                        </div>
                      </div>
                    ))
                  )}
                </div>
              </div>
            );
          })}
        </div>
      ) : (
        <div className="glass-card mt-5 divide-y divide-[#C9D0D6]/12 rounded-2xl">
          {filtered.map((task) => {
            const done = task.status === 'Done';
            return (
              <div
                key={task.id}
                className="flex flex-wrap items-center justify-between gap-3 px-4 py-3.5"
              >
                <div className="flex min-w-0 items-center gap-3">
                  <button
                    onClick={() => onSetStatus(task.id, done ? 'To Do' : 'Done')}
                    className="shrink-0 text-[#C7FF2E]"
                  >
                    {done ? <CheckCircle2 className="h-5 w-5" /> : <Circle className="h-5 w-5" />}
                  </button>
                  <div className="min-w-0">
                    <p
                      className={`truncate text-sm font-bold ${
                        done ? 'text-[#6F7780] line-through' : 'text-[#F7F7F1]'
                      }`}
                    >
                      {task.title}
                    </p>
                    <p className="text-[11px] text-[#6F7780]">
                      {task.category} • {task.assignee} • {task.dueLabel}
                    </p>
                  </div>
                </div>
                <div className="flex items-center gap-2">
                  <select
                    value={task.status}
                    onChange={(e) => onSetStatus(task.id, e.target.value as TaskStatus)}
                    className="rounded-lg border border-[#C9D0D6]/20 bg-[#0A0A0A] px-2.5 py-1 text-xs font-semibold text-[#F7F7F1]"
                  >
                    {STATUSES.map((s) => (
                      <option key={s}>{s}</option>
                    ))}
                  </select>
                  <button
                    onClick={() => onDeleteTask(task.id)}
                    className="rounded-lg p-1.5 text-[#6F7780] hover:text-rose-400"
                  >
                    <Trash2 className="h-4 w-4" />
                  </button>
                </div>
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
}
OPX_EOF

echo "7/8 Upgrading src/index.css with universal CSS-variable theme engine & cursor effects..."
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
  --surface: rgba(20, 22, 20, 0.62);
  --surface-solid: #121412;
  --accent: #c7ff2e;
  --accent-hover: #d6ff61;
  --accent-ink: #0a0a0a;
  --secondary: #c9d0d6;
  --text: #f7f7f1;
  --muted: #c9d0d6;
  --subtle: #6f7780;
  --border: rgba(201, 208, 214, 0.18);
  --orb-1: rgba(199, 255, 46, 0.2);
  --orb-2: rgba(201, 208, 214, 0.16);
  --orb-3: rgba(111, 119, 128, 0.18);
  --ease-silk: cubic-bezier(0.16, 1, 0.3, 1);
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
    transition: background-color 0.45s var(--ease-silk), color 0.35s var(--ease-silk);
  }
  button:not(:disabled) {
    transition:
      transform 0.3s var(--ease-spring),
      background-color 0.28s var(--ease-silk),
      border-color 0.28s var(--ease-silk),
      box-shadow 0.32s var(--ease-silk),
      color 0.22s var(--ease-silk);
  }
  button:not(:disabled):active { transform: scale(0.955); }
}

/* Universal Theme Remapping for all existing views (instant dark + light switching!) */
.bg-\[\#0A0A0A\] { background-color: var(--bg) !important; }
.bg-\[\#0A0A0A\]\/55, .bg-\[\#0A0A0A\]\/70, .bg-\[\#0A0A0A\]\/75, .bg-\[\#0A0A0A\]\/80, .bg-\[\#0A0A0A\]\/92 {
  background-color: color-mix(in srgb, var(--bg) 78%, transparent) !important;
}
.bg-\[\#C7FF2E\] { background-color: var(--accent) !important; color: var(--accent-ink) !important; }
.bg-\[\#C7FF2E\]\/10, .bg-\[\#C7FF2E\]\/12, .bg-\[\#C7FF2E\]\/15 {
  background-color: color-mix(in srgb, var(--accent) 15%, transparent) !important;
}
.text-\[\#C7FF2E\] { color: var(--accent) !important; }
.text-\[\#F7F7F1\] { color: var(--text) !important; }
.text-\[\#C9D0D6\], .text-\[\#C9D0D6\]\/85 { color: var(--muted) !important; }
.text-\[\#6F7780\] { color: var(--subtle) !important; }
.border-\[\#C7FF2E\], .border-\[\#C7FF2E\]\/35, .border-\[\#C7FF2E\]\/40, .border-\[\#C7FF2E\]\/50 {
  border-color: color-mix(in srgb, var(--accent) 55%, transparent) !important;
}
.border-\[\#C9D0D6\]\/12, .border-\[\#C9D0D6\]\/14, .border-\[\#C9D0D6\]\/15, .border-\[\#C9D0D6\]\/18, .border-\[\#C9D0D6\]\/20, .border-\[\#C9D0D6\]\/25, .border-\[\#C9D0D6\]\/28, .border-\[\#C9D0D6\]\/35 {
  border-color: var(--border) !important;
}
.bg-\[\#F7F7F1\]\/\[0\.015\], .bg-\[\#F7F7F1\]\/\[0\.018\], .bg-\[\#F7F7F1\]\/\[0\.025\], .bg-\[\#F7F7F1\]\/\[0\.03\], .bg-\[\#F7F7F1\]\/\[0\.04\], .bg-\[\#F7F7F1\]\/\[0\.05\], .bg-\[\#F7F7F1\]\/\[0\.06\], .bg-\[\#F7F7F1\]\/\[0\.08\] {
  background-color: color-mix(in srgb, var(--text) 6%, transparent) !important;
}
[data-theme-mode="light"] input,
[data-theme-mode="light"] select,
[data-theme-mode="light"] textarea {
  background-color: rgba(255, 255, 255, 0.85) !important;
  color: var(--text) !important;
  border-color: var(--border) !important;
}
[data-theme-mode="light"] .bg-\[\#1B2410\],
[data-theme-mode="light"] .bg-\[\#161818\],
[data-theme-mode="light"] .bg-\[\#121414\],
[data-theme-mode="light"] .bg-\[\#151717\] {
  background-color: color-mix(in srgb, var(--accent) 12%, var(--surface-solid)) !important;
  color: var(--text) !important;
}

/* Custom Cursor Click Ripple */
.cursor-ripple {
  position: fixed;
  width: 12px;
  height: 12px;
  border-radius: 999px;
  border: 2px solid var(--accent);
  transform: translate(-50%, -50%) scale(0);
  opacity: 0;
  pointer-events: none;
}
.cursor-ripple-active {
  animation: opxCursorRipple 0.55s var(--ease-silk) forwards;
}
@keyframes opxCursorRipple {
  0% { transform: translate(-50%, -50%) scale(0.4); opacity: 0.9; }
  100% { transform: translate(-50%, -50%) scale(5.5); opacity: 0; }
}

/* Hide default cursor on desktop only where custom cursor is active */
@media (pointer: fine) and (min-width: 1024px) {
  body, button, a { cursor: none; }
  input, textarea, select { cursor: text; }
}

/* Scroll Progress Bar */
.scroll-progress-bar {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 2.5px;
  z-index: 60;
  transform-origin: left center;
  transform: scaleX(0);
  background: linear-gradient(90deg, var(--accent), var(--text), var(--accent));
  box-shadow: 0 0 12px var(--accent);
  pointer-events: none;
}

[data-reveal] {
  opacity: 0;
  transform: translate3d(0, 22px, 0) scale(0.985);
  transition: opacity 0.7s var(--ease-silk), transform 0.7s var(--ease-silk);
}
[data-reveal].is-revealed {
  opacity: 1;
  transform: translate3d(0, 0, 0) scale(1);
}

@keyframes opxGradientFlow { 0%,100% { background-position: 0% 50%; } 50% { background-position: 100% 50%; } }
@keyframes opxShimmerSweep { 0% { transform: translate3d(-160%,0,0) skewX(-22deg); } 50%,100% { transform: translate3d(280%,0,0) skewX(-22deg); } }
@keyframes opxSpin { to { transform: rotate(360deg); } }
@keyframes opxSpinHolo { to { --holo-angle: 360deg; } }
@keyframes opxFloatY { 0%,100% { transform: translate3d(0,0,0); } 50% { transform: translate3d(0,-10px,0); } }
@keyframes opxOrbDrift1 { 0%,100% { transform: translate3d(0,0,0) scale(1); } 50% { transform: translate3d(85px,55px,0) scale(1.15); } }
@keyframes opxOrbDrift2 { 0%,100% { transform: translate3d(0,0,0) scale(1); } 50% { transform: translate3d(-80px,65px,0) scale(1.12); } }
@keyframes opxOrbDrift3 { 0%,100% { transform: translate3d(0,0,0) scale(0.96); } 50% { transform: translate3d(95px,-60px,0) scale(1.18); } }
@keyframes opxBeamSweep { 0% { transform: translate3d(-140%,0,0) skewX(-24deg); opacity: 0; } 25%,75% { opacity: 0.65; } 100% { transform: translate3d(460%,0,0) skewX(-24deg); opacity: 0; } }
@keyframes opxGridPulse { 0%,100% { opacity: 0.35; } 50% { opacity: 0.68; } }
@keyframes opxViewEnter {
  0% { opacity: 0; transform: translate3d(0, 16px, 0) scale(0.992); filter: blur(4px); }
  100% { opacity: 1; transform: translate3d(0, 0, 0) scale(1); filter: blur(0); }
}
@keyframes opxSlideInLeft {
  0% { transform: translate3d(-100%, 0, 0); }
  100% { transform: translate3d(0, 0, 0); }
}
@keyframes opxSlideInRight {
  0% { opacity: 0; transform: translate3d(24px,0,0) scale(0.96); }
  100% { opacity: 1; transform: translate3d(0,0,0) scale(1); }
}
@keyframes opxPingSlow { 0% { transform: scale(1); opacity: 0.85; } 75%,100% { transform: scale(2.4); opacity: 0; } }
@keyframes opxScanline { 0% { transform: translate3d(0,-100%,0); opacity: 0; } 20%,80% { opacity: 0.6; } 100% { transform: translate3d(0,420px,0); opacity: 0; } }
@keyframes opxSparkPulse { 0%,100% { transform: scale(1) rotate(0deg); } 50% { transform: scale(1.18) rotate(90deg); } }
@keyframes opxNodeBlink { 0%,100% { opacity: 0.35; } 50% { opacity: 1; } }
@keyframes opxStripeMove { 0% { background-position: 0 0; } 100% { background-position: 32px 0; } }

.bg-orb-1 { animation: opxOrbDrift1 18s ease-in-out infinite; }
.bg-orb-2 { animation: opxOrbDrift2 22s ease-in-out infinite; }
.bg-orb-3 { animation: opxOrbDrift3 26s ease-in-out infinite; }
.bg-light-beam-a {
  background: linear-gradient(90deg, transparent, var(--orb-1), transparent);
  animation: opxBeamSweep 13s ease-in-out infinite;
}
.bg-grid-pulse { animation: opxGridPulse 6.5s ease-in-out infinite; }

.logo-ring {
  position: relative;
  padding: 1.8px;
  background: conic-gradient(from var(--holo-angle), var(--accent) 0deg, var(--text) 95deg, var(--subtle) 185deg, transparent 260deg, var(--accent) 360deg);
  animation: opxSpinHolo 4.4s linear infinite;
  box-shadow: 0 0 22px -6px var(--accent);
  transition: transform 0.35s var(--ease-spring);
}
.logo-root:hover .logo-ring { transform: scale(1.1) rotate(-5deg); }
.logo-aura { animation: opxGridPulse 2.8s ease-in-out infinite; }
.logo-orbit { animation: opxSpin 9s linear infinite; }
.logo-spark { animation: opxSparkPulse 3.4s ease-in-out infinite; }
.logo-node { animation: opxNodeBlink 1.8s ease-in-out infinite; }
.live-ping { animation: opxPingSlow 2.2s cubic-bezier(0,0,0.2,1) infinite; }

.animate-view-enter { animation: opxViewEnter 0.52s var(--ease-silk) both; }
.animate-fade-in-up { animation: opxViewEnter 0.52s var(--ease-silk) both; }
.animate-slide-in-left { animation: opxSlideInLeft 0.35s var(--ease-silk) both; }
.animate-slide-in-right { animation: opxSlideInRight 0.36s var(--ease-silk) both; }
.animate-float-slow { animation: opxFloatY 8s ease-in-out infinite; }
.animate-spin-slow { animation: opxSpin 18s linear infinite; }
.animate-spin-slower { animation: opxSpin 28s linear infinite reverse; }
.animate-scanline { animation: opxScanline 5s linear infinite; }

/* Liquid Glass Surfaces (theme-reactive!) */
.glass-card {
  background: var(--surface);
  backdrop-filter: blur(22px) saturate(160%);
  -webkit-backdrop-filter: blur(22px) saturate(160%);
  border: 1px solid var(--border);
  box-shadow: inset 0 1px 0 0 color-mix(in srgb, var(--text) 16%, transparent), 0 18px 46px -22px rgba(0,0,0,0.55);
  transition: transform 0.36s var(--ease-silk), border-color 0.28s var(--ease-silk), box-shadow 0.36s var(--ease-silk), background-color 0.4s ease;
}
.glass-card-hover { position: relative; overflow: hidden; }
.glass-card-hover::before {
  content: '';
  position: absolute;
  inset: 0;
  background: linear-gradient(115deg, transparent 20%, color-mix(in srgb, var(--accent) 22%, transparent) 50%, transparent 75%);
  transform: translate3d(-150%,0,0) skewX(-20deg);
  transition: transform 0.72s var(--ease-silk);
  pointer-events: none;
}
.glass-card-hover:hover {
  transform: translate3d(0, -5px, 0) scale(1.012);
  border-color: var(--accent);
  box-shadow: 0 26px 60px -22px color-mix(in srgb, var(--accent) 32%, transparent);
}
.glass-card-hover:hover::before { transform: translate3d(155%,0,0) skewX(-20deg); }

.liquid-dock {
  background: color-mix(in srgb, var(--surface-solid) 84%, transparent);
  backdrop-filter: blur(28px) saturate(180%);
  -webkit-backdrop-filter: blur(28px) saturate(180%);
  border: 1px solid var(--border);
  box-shadow: 0 18px 48px -20px rgba(0, 0, 0, 0.55);
  transition: background-color 0.4s ease, border-color 0.4s ease;
}
.mobile-bottom-dock {
  background: color-mix(in srgb, var(--surface-solid) 92%, transparent);
  backdrop-filter: blur(28px) saturate(190%);
  -webkit-backdrop-filter: blur(28px) saturate(190%);
  border-top: 1px solid var(--border);
  padding-bottom: max(0.5rem, env(safe-area-inset-bottom));
}

.nav-tab-active {
  background: var(--accent) !important;
  color: var(--accent-ink) !important;
  box-shadow: 0 8px 24px -8px color-mix(in srgb, var(--accent) 75%, transparent);
}

.btn-liquid {
  position: relative;
  overflow: hidden;
  color: var(--accent-ink) !important;
  background: linear-gradient(120deg, var(--accent) 0%, var(--accent-hover) 50%, var(--accent) 100%);
  background-size: 220% 220%;
  animation: opxGradientFlow 4s ease infinite;
  box-shadow: 0 14px 34px -10px color-mix(in srgb, var(--accent) 60%, transparent);
}
.btn-liquid::after {
  content: '';
  position: absolute;
  top: -10%;
  left: 0;
  width: 44%;
  height: 120%;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.55), transparent);
  animation: opxShimmerSweep 3.4s ease-in-out infinite;
  pointer-events: none;
}
.btn-liquid:hover { transform: translate3d(0, -2px, 0) scale(1.025); }

.btn-glass-pro {
  background: color-mix(in srgb, var(--text) 6%, transparent);
  border: 1px solid var(--border);
  color: var(--text);
}
.btn-glass-pro:hover {
  border-color: var(--accent);
  background: color-mix(in srgb, var(--accent) 12%, transparent);
}

.holo-border {
  border-radius: 1.3rem;
  padding: 2px;
  background: conic-gradient(from var(--holo-angle), var(--accent) 0deg, var(--text) 90deg, var(--subtle) 180deg, var(--accent) 360deg);
  animation: opxSpinHolo 6s linear infinite;
}
.holo-inner {
  border-radius: calc(1.3rem - 2px);
  background: var(--surface-solid);
  transition: background-color 0.4s ease;
}

.text-aurora {
  background: linear-gradient(90deg, var(--accent) 0%, var(--text) 45%, var(--secondary) 75%, var(--accent) 100%);
  background-size: 220% auto;
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
  animation: opxGradientFlow 5.8s linear infinite;
}
.text-aurora-fast {
  background: linear-gradient(90deg, var(--text) 0%, var(--accent) 50%, var(--text) 100%);
  background-size: 200% auto;
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
  animation: opxGradientFlow 3.8s linear infinite;
}

div[style*="width:"].rounded-full {
  background-image: repeating-linear-gradient(-45deg, rgba(255,255,255,0.2) 0px, rgba(255,255,255,0.2) 8px, transparent 8px, transparent 16px);
  background-size: 32px 32px;
  animation: opxStripeMove 1.5s linear infinite;
}

.wa-wallpaper {
  background: color-mix(in srgb, var(--bg) 82%, transparent);
}

.no-scrollbar::-webkit-scrollbar { display: none; }
.no-scrollbar { -ms-overflow-style: none; scrollbar-width: none; }
::-webkit-scrollbar { width: 6px; height: 6px; }
::-webkit-scrollbar-track { background: var(--bg); }
::-webkit-scrollbar-thumb { background: var(--subtle); border-radius: 999px; }

@media (max-width: 640px) {
  input, select, textarea { font-size: 16px !important; }
}
OPX_EOF

echo "8/8 Wiring ThemeProvider, Left Sidebar, CustomCursor & WorkManager in main.tsx & App.tsx..."
cat << 'OPX_EOF' > src/main.tsx
import { StrictMode } from 'react';
import { createRoot } from 'react-dom/client';
import { ThemeProvider } from './data/themes';
import { LanguageProvider } from './data/i18n';
import App from './App';
import './index.css';

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <ThemeProvider>
      <LanguageProvider>
        <App />
      </LanguageProvider>
    </ThemeProvider>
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
  TaskStatus,
  ToastItem,
  ViewTab,
  WorkTask,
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
import { Sidebar } from './components/Sidebar';
import { CustomCursor } from './components/CustomCursor';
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
import { WorkManagerView } from './components/WorkManagerView';

const AUTH_USER_KEY = 'opareex_auth_user_v1';
const AUTH_ACCOUNTS_KEY = 'opareex_auth_accounts_v1';
const TASKS_KEY = 'opareex_tasks_v1';

const SEED_TASKS: WorkTask[] = [
  {
    id: 'tk-1',
    title: 'Reply to Sadia Afrin skin allergy question',
    category: 'Follow-up',
    priority: 'High',
    status: 'To Do',
    assignee: 'Dr. Tania Karim',
    dueLabel: 'Today',
    createdAt: '09:30 AM',
  },
  {
    id: 'tk-2',
    title: 'Collect ৳3,500 bridal balance from Mehzabin',
    category: 'Payment',
    priority: 'High',
    status: 'In Progress',
    assignee: 'Owner',
    dueLabel: 'Today',
    createdAt: '10:00 AM',
  },
  {
    id: 'tk-3',
    title: 'Confirm tomorrow 11 AM bridal makeup prep kit',
    category: 'Booking',
    priority: 'Normal',
    status: 'To Do',
    assignee: 'Naila Ferdous',
    dueLabel: 'Tomorrow',
    createdAt: '11:15 AM',
  },
  {
    id: 'tk-4',
    title: 'Dispatch Order #1041 Vitamin C Serum to Banani',
    category: 'Order',
    priority: 'Normal',
    status: 'Done',
    assignee: 'Owner',
    dueLabel: 'Today',
    createdAt: '08:45 AM',
  },
];

function loadJSON<T>(key: string, fallback: T): T {
  try {
    const raw = window.localStorage.getItem(key);
    return raw ? (JSON.parse(raw) as T) : fallback;
  } catch {
    return fallback;
  }
}

export function App() {
  const [state, setState] = useState<AppDataSnapshot>(() => loadSnapshot());
  const [activeTab, setActiveTab] = useState<ViewTab>('landing');
  const [sidebarCollapsed, setSidebarCollapsed] = useState(false);
  const [toasts, setToasts] = useState<ToastItem[]>([]);
  const [authUser, setAuthUser] = useState<AuthUser | null>(() => loadJSON(AUTH_USER_KEY, null));
  const [accounts, setAccounts] = useState<StoredAccount[]>(() => loadJSON(AUTH_ACCOUNTS_KEY, []));
  const [tasks, setTasks] = useState<WorkTask[]>(() => loadJSON(TASKS_KEY, SEED_TASKS));
  const progressRef = useRef<HTMLDivElement>(null);

  useScrollProgress(progressRef, activeTab);
  useRevealOnScroll(activeTab);

  useEffect(() => saveSnapshot(state), [state]);
  useEffect(() => {
    try {
      if (authUser) window.localStorage.setItem(AUTH_USER_KEY, JSON.stringify(authUser));
      else window.localStorage.removeItem(AUTH_USER_KEY);
    } catch { /* ignore */ }
  }, [authUser]);
  useEffect(() => {
    try { window.localStorage.setItem(AUTH_ACCOUNTS_KEY, JSON.stringify(accounts)); } catch { /* ignore */ }
  }, [accounts]);
  useEffect(() => {
    try { window.localStorage.setItem(TASKS_KEY, JSON.stringify(tasks)); } catch { /* ignore */ }
  }, [tasks]);

  const dismissToast = useCallback((id: string) => {
    setToasts((prev) => prev.filter((t) => t.id !== id));
  }, []);

  const toast = useCallback(
    (title: string, description?: string, variant: ToastItem['variant'] = 'success') => {
      const id = genId('toast');
      setToasts((prev) => [...prev.slice(-3), { id, title, description, variant }]);
      window.setTimeout(() => setToasts((prev) => prev.filter((t) => t.id !== id)), 4000);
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
  const pendingTasksCount = useMemo(
    () => tasks.filter((t) => t.status !== 'Done').length,
    [tasks]
  );

  const handleReset = () => {
    setState(resetSnapshot());
    setTasks(SEED_TASKS);
    toast('Demo reset', 'Restored fresh demo bookings, orders & tasks.', 'info');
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
    toast(`Booked for ${input.customerName}`, `${svc.name} • ${input.dateLabel} ${input.time}.`);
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
      if (status === 'Done' && !prev.queuedMessages.some((m) => m.bookingId === id && m.type === 'review_request')) {
        nextQueue = [
          {
            id: genId('q'),
            bookingId: id,
            type: 'review_request',
            customerName: target.customerName,
            phone: target.phone,
            scheduledFor: 'Post-service (Ready)',
            status: 'Queued',
            body: buildWhatsAppTemplate('review_request', prev.business, { name: target.customerName }),
            createdAt: nowLabel(),
          },
          ...prev.queuedMessages,
        ];
      }
      return { ...prev, bookings: nextBookings, queuedMessages: nextQueue };
    });
    toast(`Booking ${status}`, target.customerName, status === 'Done' ? 'info' : 'success');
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
      body: buildWhatsAppTemplate('due_reminder', state.business, { name: due.customerName, amount: due.amount }),
      createdAt: nowLabel(),
    };
    setState((prev) => ({
      ...prev,
      queuedMessages: [msg, ...prev.queuedMessages],
      pastDues: prev.pastDues.map((d) => (d.id === due.id ? { ...d, lastRemindedAt: 'Just now' } : d)),
      followUpsSent: prev.followUpsSent + 1,
    }));
    toast('Due reminder queued', `${formatBDT(due.amount)} bKash reminder ready.`, 'warning');
  };

  const handleSendQueued = async (id: string) => {
    const target = state.queuedMessages.find((m) => m.id === id);
    if (!target || target.status === 'Sent') return;
    await dispatchWhatsAppMessageMock({ to: target.phone, body: target.body, templateType: target.type });
    setState((prev) => ({
      ...prev,
      queuedMessages: prev.queuedMessages.map((m) => (m.id === id ? { ...m, status: 'Sent', sentAt: nowLabel() } : m)),
    }));
    toast('Sent (Mock Meta API)', `Delivered to ${target.customerName}.`);
  };

  const handleInboxSend = (convId: string, text: string, asSender: 'customer' | 'human', attachmentType?: 'voice' | 'photo') => {
    const conv = state.conversations.find((c) => c.id === convId);
    if (!conv) return;
    const newMsg = {
      id: genId('cm'),
      sender: asSender,
      text,
      time: nowLabel(),
      attachmentType,
      attachmentLabel: attachmentType === 'voice' ? 'Voice note' : attachmentType === 'photo' ? 'Photo' : undefined,
    };
    if (asSender === 'human') {
      setState((prev) => ({
        ...prev,
        conversations: prev.conversations.map((c) =>
          c.id === convId ? { ...c, mode: 'human', needsAttention: false, lastMessageTime: 'Just now', messages: [...c.messages, newMsg] } : c
        ),
      }));
      toast('Team reply sent (Mock)');
      return;
    }
    if (conv.mode === 'ai') {
      const res = runAIAgent({ text, attachmentType, business: state.business, rules: state.rules, services: state.services, bookings: state.bookings });
      const aiMsg = { id: genId('cm-ai'), sender: 'ai' as const, text: res.reply, time: nowLabel(), language: res.language, buttons: res.buttons };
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
          c.id === convId ? { ...c, needsAttention: true, lastMessageTime: 'Just now', messages: [...c.messages, newMsg] } : c
        ),
      }));
      toast('New customer message', 'AI is paused (Human Mode).', 'info');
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
        const confirmText = buildWhatsAppTemplate('confirmation', state.business, { name: conv.customerName, service: bk.serviceName, date: bk.dateLabel, time: bk.time });
        setState((prev) => ({
          ...prev,
          conversations: prev.conversations.map((c) =>
            c.id === convId
              ? { ...c, messages: [...c.messages, { id: genId('cm'), sender: 'customer', text: btn.label, time: nowLabel() }, { id: genId('cm-ai'), sender: 'ai', text: confirmText, time: nowLabel() }] }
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
      const text = buildWhatsAppTemplate('order_confirm', state.business, { name: conv.customerName, orderNumber: ord.orderNumber, itemName: ord.itemName, variant: ord.variant, amount: ord.totalAmount, paymentLink: ord.paymentLink });
      setState((prev) => ({
        ...prev,
        conversations: prev.conversations.map((c) =>
          c.id === convId
            ? { ...c, messages: [...c.messages, { id: genId('cm'), sender: 'customer', text: btn.label, time: nowLabel() }, { id: genId('cm-ai'), sender: 'ai', text, time: nowLabel() }] }
            : c
        ),
      }));
      return;
    }
    handleInboxSend(convId, btn.payload.text || btn.label, 'customer');
  };

  return (
    <div className="relative min-h-[100dvh]" style={{ color: 'var(--text)' }}>
      <div ref={progressRef} className="scroll-progress-bar" />
      <CustomCursor />
      <LuxuryBackground />

      {/* App Shell: Left Sidebar + Right Scrollable Workspace */}
      <div className="relative z-10 flex min-h-[100dvh] flex-col lg:flex-row">
        <Sidebar
          activeTab={activeTab}
          onSelect={navigate}
          attentionCount={attentionCount}
          queuedCount={queuedCount}
          pendingTasksCount={pendingTasksCount}
          collapsed={sidebarCollapsed}
          onToggleCollapse={() => setSidebarCollapsed((c) => !c)}
          onReset={handleReset}
          authUser={authUser}
          onLogout={() => {
            setAuthUser(null);
            toast('Signed out', 'Back in guest demo mode.', 'info');
            navigate('landing');
          }}
        />

        <div className="min-w-0 flex-1">
          <main key={activeTab} className="animate-view-enter pb-28 lg:pb-14">
            {activeTab === 'landing' && (
              <LandingView
                onNavigate={navigate}
                onFreeDemo={() => {
                  toast('Live demo ready', 'Try AI Setup or open Tasks / Work board.', 'info');
                  navigate('agent');
                }}
              />
            )}

            {activeTab === 'tasks' && (
              <WorkManagerView
                tasks={tasks}
                staff={state.staff}
                pastDues={state.pastDues}
                attentionCount={attentionCount}
                queuedCount={queuedCount}
                onAddTask={(inp) => {
                  setTasks((prev) => [{ ...inp, id: genId('tk'), status: 'To Do', createdAt: nowLabel() }, ...prev]);
                  toast('Task added', inp.title);
                }}
                onSetStatus={(id: string, status: TaskStatus) => {
                  setTasks((prev) => prev.map((t) => (t.id === id ? { ...t, status } : t)));
                  toast(`Task moved to ${status}`, undefined, 'info');
                }}
                onDeleteTask={(id: string) => {
                  setTasks((prev) => prev.filter((t) => t.id !== id));
                  toast('Task removed', undefined, 'warning');
                }}
                onNavigate={navigate}
              />
            )}

            {activeTab === 'auth' && (
              <AuthView
                existingAccounts={accounts}
                onLoginSuccess={(user) => {
                  setAuthUser(user);
                  toast(`Welcome back, ${user.name}!`, `Signed into ${user.businessName}.`);
                  navigate('dashboard');
                }}
                onRegisterSuccess={(account) => {
                  const { password: _, ...safeUser } = account;
                  setAccounts((prev) => [account, ...prev]);
                  setAuthUser(safeUser);
                  setState((prev) => ({ ...prev, business: { ...prev.business, name: account.businessName, industry: account.industry } }));
                  toast('Workspace created!', `${account.businessName} is ready.`);
                  navigate('dashboard');
                }}
                onForgotPassword={() => toast('Demo mode', 'Use 1-Click Demo Login or Register.', 'info')}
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
                onToggleMode={(id) => {
                  setState((prev) => ({
                    ...prev,
                    conversations: prev.conversations.map((c) =>
                      c.id === id ? { ...c, mode: c.mode === 'ai' ? 'human' : 'ai', needsAttention: c.mode === 'ai' ? c.needsAttention : false } : c
                    ),
                  }));
                  toast('Chat mode toggled', undefined, 'info');
                }}
                onSendMessage={handleInboxSend}
                onClickActionButton={handleInboxActionButton}
                onUpdateNotes={(id, notes) =>
                  setState((prev) => ({ ...prev, conversations: prev.conversations.map((c) => (c.id === id ? { ...c, notes } : c)) }))
                }
                onAddTag={(id, tag) =>
                  setState((prev) => ({
                    ...prev,
                    conversations: prev.conversations.map((c) => (c.id === id && !c.tags.includes(tag) ? { ...c, tags: [...c.tags, tag] } : c)),
                  }))
                }
                onRemoveTag={(id, tag) =>
                  setState((prev) => ({
                    ...prev,
                    conversations: prev.conversations.map((c) => (c.id === id ? { ...c, tags: c.tags.filter((t) => t !== tag) } : c)),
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
                onMarkAdvancePaid={(id) => {
                  setState((prev) => ({
                    ...prev,
                    bookings: prev.bookings.map((b) => (b.id === id ? { ...b, advancePaid: true, status: b.status === 'Pending' ? 'Confirmed' : b.status } : b)),
                  }));
                  toast('Advance marked paid');
                }}
                onSendDueReminder={handleSendDueReminder}
                onSendQueued={handleSendQueued}
                onSendAllQueued={() => {
                  const count = state.queuedMessages.filter((m) => m.status === 'Queued').length;
                  if (!count) return;
                  setState((prev) => ({
                    ...prev,
                    queuedMessages: prev.queuedMessages.map((m) => (m.status === 'Queued' ? { ...m, status: 'Sent', sentAt: nowLabel() } : m)),
                  }));
                  toast(`${count} messages sent (Mock)`);
                }}
              />
            )}

            {activeTab === 'orders' && (
              <OrdersView
                orders={state.orders}
                onCreateOrder={(inp) => createOrderInternal({ ...inp, source: 'Manual' })}
                onUpdatePaidStatus={(id: string, paidStatus: PaidStatus) => {
                  setState((prev) => ({ ...prev, orders: prev.orders.map((o) => (o.id === id ? { ...o, paidStatus } : o)) }));
                  toast(`Order payment: ${paidStatus}`);
                }}
                onUpdateOrderStatus={(id: string, orderStatus: OrderStatus) => {
                  setState((prev) => ({ ...prev, orders: prev.orders.map((o) => (o.id === id ? { ...o, orderStatus } : o)) }));
                  toast(`Order status: ${orderStatus}`, undefined, 'info');
                }}
                onSendPaymentLink={(order) => {
                  setState((prev) => ({
                    ...prev,
                    queuedMessages: [
                      {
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
                      },
                      ...prev.queuedMessages,
                    ],
                  }));
                  toast('Payment link queued', order.orderNumber);
                }}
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
                  setState((prev) => ({ ...prev, services: [...prev.services, { ...svc, id: genId('svc'), staffIds: [prev.staff[0]?.id || 'st-1'] }] }));
                  toast('Service added', svc.name);
                }}
                onDeleteService={(id) => {
                  setState((prev) => ({ ...prev, services: prev.services.filter((s) => s.id !== id) }));
                  toast('Service removed', undefined, 'warning');
                }}
                onAiReplyUsed={() => setState((prev) => ({ ...prev, aiRepliesUsed: prev.aiRepliesUsed + 1 }))}
                onTestBookSlot={(btn) => {
                  if (!btn.payload.serviceId || !btn.payload.dateKey || !btn.payload.time) return 'Please pick a valid slot.';
                  const bk = createBookingInternal({ serviceId: btn.payload.serviceId, dateKey: btn.payload.dateKey, dateLabel: btn.payload.dateLabel || btn.payload.dateKey, time: btn.payload.time, customerName: authUser?.name || 'Demo Test User', phone: authUser?.phone || '01700-112233' });
                  if (!bk) return 'Slot already booked! Pick another time.';
                  return buildWhatsAppTemplate('confirmation', state.business, { name: bk.customerName, service: bk.serviceName, date: bk.dateLabel, time: bk.time });
                }}
                onTestConfirmOrder={(btn) => {
                  const ord = createOrderInternal({ customerName: authUser?.name || 'Demo Test User', phone: authUser?.phone || '01700-112233', itemName: btn.payload.itemName || 'Glow Vitamin C Serum', variant: btn.payload.variant || 'Standard', qty: 1, unitPrice: btn.payload.price || 1250, address: btn.payload.address || 'Dhanmondi, Dhaka', paymentMethod: 'bKash', source: 'WhatsApp AI' });
                  return buildWhatsAppTemplate('order_confirm', state.business, { name: ord.customerName, orderNumber: ord.orderNumber, itemName: ord.itemName, variant: ord.variant, amount: ord.totalAmount, paymentLink: ord.paymentLink });
                }}
              />
            )}

            {activeTab === 'website' && (
              <WebsiteQrView
                business={state.business}
                services={state.services}
                bookings={state.bookings}
                onPublicBook={(inp) => Boolean(createBookingInternal(inp))}
                onQrOrder={(item: MenuItem, table: string, customerName: string, phone: string) =>
                  createOrderInternal({ customerName, phone, itemName: item.name, variant: `${item.variant} • ${table}`, qty: 1, unitPrice: item.price, address: `QR Menu • ${table}, ${state.business.area}`, paymentMethod: 'bKash', source: 'QR Menu' })
                }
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
        </div>
      </div>

      <ToastContainer toasts={toasts} onDismiss={dismissToast} />
    </div>
  );
}

export default App;
OPX_EOF

echo "Checking TypeScript..."
npx tsc --noEmit

echo "Starting upgraded Sidebar + 10 Themes + Custom Cursor + Work Manager app on port 5173..."
npm run dev
