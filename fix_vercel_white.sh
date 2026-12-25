set -e

# Always start from repo root (/workspaces/WTp-Demo)
if [ "$(basename "$PWD")" = "opareex-wa-ai-agent" ]; then
  cd ..
fi

echo "=== Current repo structure ==="
ls -la

if [ -d "opareex-wa-ai-agent" ]; then
  APP_DIR="opareex-wa-ai-agent"

  echo "1/4 Writing root vercel.json for subfolder app..."
  cat << 'OPX_EOF' > vercel.json
{
  "installCommand": "cd opareex-wa-ai-agent && npm install",
  "buildCommand": "cd opareex-wa-ai-agent && npm run build",
  "outputDirectory": "opareex-wa-ai-agent/dist",
  "rewrites": [
    { "source": "/(.*)", "destination": "/index.html" }
  ]
}
OPX_EOF

  cat << 'OPX_EOF' > opareex-wa-ai-agent/vercel.json
{
  "rewrites": [
    { "source": "/(.*)", "destination": "/index.html" }
  ]
}
OPX_EOF
else
  APP_DIR="."
  echo "1/4 Writing vercel.json..."
  cat << 'OPX_EOF' > vercel.json
{
  "installCommand": "npm install",
  "buildCommand": "npm run build",
  "outputDirectory": "dist",
  "rewrites": [
    { "source": "/(.*)", "destination": "/index.html" }
  ]
}
OPX_EOF
fi

cd "$APP_DIR"

echo "2/4 Ensuring vite.config.ts has base: '/'..."
cat << 'OPX_EOF' > vite.config.ts
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
  base: '/',
  plugins: [react()],
  server: {
    host: true,
    port: 5173,
  },
});
OPX_EOF

echo "3/4 Adding AppErrorBoundary to src/main.tsx (never blank white again!)..."
cat << 'OPX_EOF' > src/main.tsx
import { Component, StrictMode, type ErrorInfo, type ReactNode } from 'react';
import { createRoot } from 'react-dom/client';
import { ThemeProvider } from './data/themes';
import { LanguageProvider } from './data/i18n';
import App from './App';
import './index.css';

interface ErrorState {
  error: Error | null;
}

class AppErrorBoundary extends Component<{ children: ReactNode }, ErrorState> {
  state: ErrorState = { error: null };

  static getDerivedStateFromError(error: Error): ErrorState {
    return { error };
  }

  componentDidCatch(error: Error, info: ErrorInfo) {
    console.error('Opareex runtime error:', error, info);
  }

  render() {
    if (this.state.error) {
      return (
        <div
          style={{
            minHeight: '100vh',
            background: '#0A0A0A',
            color: '#F7F7F1',
            padding: '32px',
            fontFamily: 'monospace',
          }}
        >
          <h1 style={{ color: '#C7FF2E', fontSize: '20px', marginBottom: '12px' }}>
            Runtime Error Detected
          </h1>
          <pre style={{ whiteSpace: 'pre-wrap', fontSize: '13px', opacity: 0.9 }}>
            {this.state.error.message}
          </pre>
          <button
            onClick={() => {
              window.localStorage.clear();
              window.location.reload();
            }}
            style={{
              marginTop: '20px',
              background: '#C7FF2E',
              color: '#0A0A0A',
              border: 'none',
              padding: '10px 18px',
              borderRadius: '10px',
              fontWeight: 700,
              cursor: 'pointer',
            }}
          >
            Clear Cache &amp; Reload
          </button>
        </div>
      );
    }
    return this.props.children;
  }
}

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <AppErrorBoundary>
      <ThemeProvider>
        <LanguageProvider>
          <App />
        </LanguageProvider>
      </ThemeProvider>
    </AppErrorBoundary>
  </StrictMode>
);
OPX_EOF

echo "4/4 Running TypeScript check + Production Vite build..."
npx tsc --noEmit
npm run build

echo "=== Built dist/ contents ==="
ls -la dist dist/assets

echo "=== Checking App.tsx & main.tsx quick status ==="
echo "DONE! Now push to GitHub so Vercel redeploys."
