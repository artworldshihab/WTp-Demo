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
