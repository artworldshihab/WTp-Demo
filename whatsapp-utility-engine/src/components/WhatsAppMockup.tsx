import { CheckCheck, ShieldCheck, Phone, MoreVertical } from 'lucide-react';

interface WhatsAppMockupProps {
  message: string;
  businessName?: string;
  timestamp?: string;
  secondaryMessage?: string;
  compact?: boolean;
}

export function WhatsAppMockup({
  message,
  businessName = 'Sparkle Studio',
  timestamp = 'Just now',
  secondaryMessage,
  compact = false,
}: WhatsAppMockupProps) {
  return (
    <div
      className={`mx-auto w-full ${
        compact ? 'max-w-[320px]' : 'max-w-[340px]'
      } overflow-hidden rounded-[2rem] border-[6px] border-slate-800/90 bg-[#0B141A] shadow-2xl shadow-black/70 ring-1 ring-white/10`}
    >
      <div className="flex items-center justify-between bg-[#1F2C34] px-3.5 py-2.5">
        <div className="flex items-center gap-2.5">
          <div className="flex h-8 w-8 items-center justify-center rounded-full bg-gradient-to-br from-[#FF7A1A] to-orange-600 text-xs font-bold text-white">
            SS
          </div>
          <div>
            <div className="flex items-center gap-1">
              <p className="text-xs font-semibold text-white">{businessName}</p>
              <ShieldCheck className="h-3.5 w-3.5 text-[#14B8A6]" />
            </div>
            <p className="text-[10px] text-emerald-300/90">Business Account • Auto</p>
          </div>
        </div>
        <div className="flex items-center gap-2 text-slate-300">
          <Phone className="h-3.5 w-3.5" />
          <MoreVertical className="h-3.5 w-3.5" />
        </div>
      </div>

      <div className="wa-wallpaper flex min-h-[200px] flex-col justify-end gap-2.5 p-3.5">
        <div className="mx-auto mb-1 rounded-lg bg-[#182229]/90 px-2.5 py-1 text-[10px] font-medium text-slate-300">
          Today
        </div>

        <div className="max-w-[92%] self-start rounded-2xl rounded-tl-sm bg-[#202C33] px-3 py-2.5 text-[12.5px] leading-relaxed text-[#E9EDEF] shadow-md">
          <p className="whitespace-pre-line">{message}</p>
          <div className="mt-1.5 flex items-center justify-end gap-1 text-[10px] text-slate-400">
            <span>{timestamp}</span>
            <CheckCheck className="h-3.5 w-3.5 text-sky-400" />
          </div>
        </div>

        {secondaryMessage && (
          <div className="max-w-[88%] self-start rounded-2xl rounded-tl-sm border border-[#14B8A6]/20 bg-[#005C4B]/70 px-3 py-2 text-[11.5px] leading-relaxed text-emerald-50 shadow">
            <p>{secondaryMessage}</p>
            <div className="mt-1 flex items-center justify-end gap-1 text-[10px] text-emerald-200/80">
              <span>Queued</span>
              <CheckCheck className="h-3 w-3" />
            </div>
          </div>
        )}
      </div>

      <div className="flex items-center gap-2 bg-[#1F2C34] px-3 py-2">
        <div className="flex-1 rounded-full bg-[#2A3942] px-3 py-1.5 text-[11px] text-slate-400">
          Type a message
        </div>
        <div className="flex h-7 w-7 items-center justify-center rounded-full bg-[#00A884] text-[10px] font-bold text-white">
          WA
        </div>
      </div>
    </div>
  );
}
