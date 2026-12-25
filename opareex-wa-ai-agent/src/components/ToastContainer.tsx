import { CheckCircle2, Info, AlertTriangle, XCircle, X } from 'lucide-react';
import type { ToastItem } from '../types';

interface ToastContainerProps {
  toasts: ToastItem[];
  onDismiss: (id: string) => void;
}

const STYLES = {
  success: { border: 'border-[#C7FF2E]/40', color: 'text-[#C7FF2E]', Icon: CheckCircle2 },
  info: { border: 'border-[#C9D0D6]/40', color: 'text-[#C9D0D6]', Icon: Info },
  warning: { border: 'border-[#C7FF2E]/40', color: 'text-[#C7FF2E]', Icon: AlertTriangle },
  error: { border: 'border-rose-400/40', color: 'text-rose-400', Icon: XCircle },
};

export function ToastContainer({ toasts, onDismiss }: ToastContainerProps) {
  if (!toasts.length) return null;
  return (
    <div className="pointer-events-none fixed bottom-4 right-4 z-50 flex w-[calc(100vw-2rem)] max-w-sm flex-col gap-2">
      {toasts.map((t) => {
        const { border, color, Icon } = STYLES[t.variant];
        return (
          <div
            key={t.id}
            className={`pointer-events-auto animate-slide-in-right flex items-start gap-3 rounded-2xl border ${border} bg-[#121414]/95 p-3.5 shadow-2xl backdrop-blur-xl`}
          >
            <Icon className={`mt-0.5 h-5 w-5 shrink-0 ${color}`} />
            <div className="min-w-0 flex-1">
              <p className="text-sm font-semibold text-[#F7F7F1]">{t.title}</p>
              {t.description && (
                <p className="mt-0.5 text-xs leading-relaxed text-[#C9D0D6]">{t.description}</p>
              )}
            </div>
            <button
              onClick={() => onDismiss(t.id)}
              className="rounded-lg p-1 text-[#6F7780] hover:bg-[#C9D0D6]/12 hover:text-[#F7F7F1]"
            >
              <X className="h-4 w-4" />
            </button>
          </div>
        );
      })}
    </div>
  );
}
