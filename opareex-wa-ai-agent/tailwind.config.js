/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{js,ts,jsx,tsx}'],
  theme: {
    extend: {
      fontFamily: {
        sans: ['"Plus Jakarta Sans"', 'Inter', '"Hind Siliguri"', 'system-ui', 'sans-serif'],
        bn: ['"Hind Siliguri"', '"Plus Jakarta Sans"', 'sans-serif'],
      },
      colors: {
        obsidian: '#0A0A0A',
        limevolt: '#C7FF2E',
        ivory: '#F7F7F1',
        mist: '#C9D0D6',
        steel: '#6F7780',
      },
      animation: {
        'fade-in-up': 'fadeInUp 0.55s cubic-bezier(0.16, 1, 0.3, 1) forwards',
        'view-enter': 'viewEnter 0.5s cubic-bezier(0.16, 1, 0.3, 1) forwards',
        'slide-in-right': 'slideInRight 0.38s cubic-bezier(0.16, 1, 0.3, 1) forwards',
        'float': 'floatY 6s ease-in-out infinite',
        'float-slow': 'floatY 9s ease-in-out infinite',
        'float-reverse': 'floatYReverse 8s ease-in-out infinite',
        'gradient-x': 'gradientX 6s ease infinite',
        'pulse-soft': 'pulseSoft 4s ease-in-out infinite',
        'orb-1': 'orbDrift1 18s ease-in-out infinite',
        'orb-2': 'orbDrift2 22s ease-in-out infinite',
        'orb-3': 'orbDrift3 26s ease-in-out infinite',
        'orb-4': 'orbDrift4 20s ease-in-out infinite',
        'spin-slow': 'spin 18s linear infinite',
        'spin-slower': 'spin 30s linear infinite reverse',
        'shimmer-sweep': 'shimmerSweep 3.8s ease-in-out infinite',
        'scanline': 'scanline 5.5s linear infinite',
        'ping-slow': 'pingSlow 2.6s cubic-bezier(0, 0, 0.2, 1) infinite',
      },
      keyframes: {
        fadeInUp: {
          '0%': { opacity: '0', transform: 'translateY(16px) scale(0.985)', filter: 'blur(4px)' },
          '100%': { opacity: '1', transform: 'translateY(0) scale(1)', filter: 'blur(0)' },
        },
        viewEnter: {
          '0%': { opacity: '0', transform: 'translateY(12px) scale(0.992)', filter: 'blur(6px)' },
          '100%': { opacity: '1', transform: 'translateY(0) scale(1)', filter: 'blur(0)' },
        },
        slideInRight: {
          '0%': { opacity: '0', transform: 'translateX(26px) scale(0.96)' },
          '100%': { opacity: '1', transform: 'translateX(0) scale(1)' },
        },
        floatY: {
          '0%, 100%': { transform: 'translateY(0px)' },
          '50%': { transform: 'translateY(-12px)' },
        },
        floatYReverse: {
          '0%, 100%': { transform: 'translateY(0px) rotate(0deg)' },
          '50%': { transform: 'translateY(10px) rotate(1.5deg)' },
        },
        gradientX: {
          '0%, 100%': { backgroundPosition: '0% 50%' },
          '50%': { backgroundPosition: '100% 50%' },
        },
        pulseSoft: {
          '0%, 100%': { opacity: '0.45' },
          '50%': { opacity: '0.9' },
        },
        orbDrift1: {
          '0%, 100%': { transform: 'translate3d(0, 0, 0) scale(1)' },
          '33%': { transform: 'translate3d(90px, -60px, 0) scale(1.12)' },
          '66%': { transform: 'translate3d(-60px, 70px, 0) scale(0.92)' },
        },
        orbDrift2: {
          '0%, 100%': { transform: 'translate3d(0, 0, 0) scale(1)' },
          '33%': { transform: 'translate3d(-80px, 80px, 0) scale(1.15)' },
          '66%': { transform: 'translate3d(70px, -50px, 0) scale(0.9)' },
        },
        orbDrift3: {
          '0%, 100%': { transform: 'translate3d(0, 0, 0) scale(1)' },
          '50%': { transform: 'translate3d(110px, 60px, 0) scale(1.18)' },
        },
        orbDrift4: {
          '0%, 100%': { transform: 'translate3d(0, 0, 0) scale(0.95)' },
          '50%': { transform: 'translate3d(-90px, -70px, 0) scale(1.15)' },
        },
        shimmerSweep: {
          '0%': { transform: 'translateX(-140%) skewX(-22deg)' },
          '55%, 100%': { transform: 'translateX(240%) skewX(-22deg)' },
        },
        scanline: {
          '0%': { transform: 'translateY(-100%)', opacity: '0' },
          '15%, 85%': { opacity: '0.55' },
          '100%': { transform: 'translateY(420px)', opacity: '0' },
        },
        pingSlow: {
          '75%, 100%': { transform: 'scale(2.2)', opacity: '0' },
        },
      },
    },
  },
  plugins: [],
};
