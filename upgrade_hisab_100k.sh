set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/7 Upgrading LuxuryBackground.tsx (Volumetric Aurora + 3D Horizon Grid + Stardust)..."
cat << 'OPX_EOF' > src/components/LuxuryBackground.tsx
import { useTheme } from '../data/themes';

/**
 * Stunning high-FPS GPU-composited luxury background:
 * - Volumetric tilted aurora curtains
 * - 3D perspective architectural horizon grid floor
 * - Twinkling stardust layer + glowing drifting orbs
 * - Sculptural SVG flowing contours & orbital rings
 * Pure transform + opacity only — silky 60fps across all 10 dark & light themes.
 */
export function LuxuryBackground() {
  const { theme } = useTheme();
  const isLight = theme.mode === 'light';

  return (
    <div
      aria-hidden="true"
      className="pointer-events-none fixed inset-0 z-0 overflow-hidden transition-colors duration-500"
      style={{ backgroundColor: 'var(--bg)' }}
    >
      {/* Volumetric Aurora Silk Curtains */}
      <div className="aurora-curtain-1 absolute -left-[25%] -top-[35%] h-[95%] w-[95%] rounded-full will-change-transform" />
      <div className="aurora-curtain-2 absolute -right-[25%] -top-[20%] h-[90%] w-[85%] rounded-full will-change-transform" />

      {/* Deep Glowing Orbs */}
      <div
        className="bg-orb-1 absolute -left-[14%] -top-[18%] h-[680px] w-[680px] rounded-full will-change-transform"
        style={{ background: 'radial-gradient(circle, var(--orb-1) 0%, transparent 62%)' }}
      />
      <div
        className="bg-orb-2 absolute -right-[14%] top-[8%] h-[660px] w-[660px] rounded-full will-change-transform"
        style={{ background: 'radial-gradient(circle, var(--orb-2) 0%, transparent 64%)' }}
      />
      <div
        className="bg-orb-3 absolute bottom-[-22%] left-[18%] h-[620px] w-[860px] rounded-full will-change-transform"
        style={{ background: 'radial-gradient(circle, var(--orb-3) 0%, transparent 66%)' }}
      />
      <div
        className="bg-orb-4 absolute bottom-[12%] right-[12%] h-[440px] w-[440px] rounded-full will-change-transform"
        style={{ background: 'radial-gradient(circle, var(--orb-1) 0%, transparent 65%)' }}
      />

      {/* Sweeping Volumetric Diagonal Light Beams */}
      <div className="bg-light-beam-a absolute -inset-y-[20%] left-0 w-[28%]" />
      <div className="bg-light-beam-b absolute -inset-y-[20%] left-0 w-[20%]" />

      {/* 3D Perspective Receding Architectural Horizon Floor */}
      <div
        className="absolute inset-x-0 bottom-0 h-[44%] overflow-hidden"
        style={{
          perspective: '520px',
          opacity: isLight ? 0.42 : 0.48,
          maskImage: 'linear-gradient(to top, rgba(0,0,0,0.9) 10%, transparent 98%)',
          WebkitMaskImage: 'linear-gradient(to top, rgba(0,0,0,0.9) 10%, transparent 98%)',
        }}
      >
        <div
          className="horizon-grid-plane absolute -inset-x-[35%] bottom-0 h-[210%]"
          style={{
            backgroundImage:
              'linear-gradient(to right, var(--accent) 1px, transparent 1px), linear-gradient(to bottom, var(--accent) 1px, transparent 1px)',
            backgroundSize: '64px 64px',
            opacity: isLight ? 0.16 : 0.19,
            transform: 'rotateX(68deg)',
            transformOrigin: 'bottom center',
          }}
        />
      </div>

      {/* Flowing SVG Energy Contours + Rotating Orbital Rings */}
      <svg
        className="absolute inset-0 h-full w-full"
        viewBox="0 0 1440 900"
        fill="none"
        preserveAspectRatio="xMidYMid slice"
      >
        <defs>
          <linearGradient id="bgRibbon" x1="0%" y1="0%" x2="100%" y2="0%">
            <stop offset="0%" stopColor="var(--accent)" stopOpacity="0" />
            <stop offset="50%" stopColor="var(--accent)" stopOpacity="0.34" />
            <stop offset="100%" stopColor="var(--secondary)" stopOpacity="0" />
          </linearGradient>
        </defs>
        <path
          d="M-80 280 C 260 60, 560 440, 880 220 C 1150 35, 1340 165, 1540 50"
          stroke="url(#bgRibbon)"
          strokeWidth="2"
          strokeDasharray="24 14"
          className="svg-dash-flow"
        />
        <path
          d="M-100 620 C 200 470, 460 760, 780 560 C 1080 370, 1290 510, 1560 350"
          stroke="var(--secondary)"
          strokeOpacity="0.22"
          strokeWidth="1.2"
          strokeDasharray="14 14"
          className="svg-dash-flow-reverse"
        />
        <circle
          cx="1240"
          cy="170"
          r="220"
          stroke="var(--secondary)"
          strokeOpacity="0.18"
          strokeWidth="1.1"
          strokeDasharray="10 10"
          className="svg-ring-cw"
          style={{ transformOrigin: '1240px 170px' }}
        />
        <circle
          cx="1240"
          cy="170"
          r="310"
          stroke="var(--accent)"
          strokeOpacity="0.2"
          strokeWidth="1.2"
          strokeDasharray="16 14"
          className="svg-ring-ccw"
          style={{ transformOrigin: '1240px 170px' }}
        />
        <circle
          cx="220"
          cy="720"
          r="190"
          stroke="var(--accent)"
          strokeOpacity="0.14"
          strokeWidth="1"
          strokeDasharray="8 12"
          className="svg-ring-cw"
          style={{ transformOrigin: '220px 720px' }}
        />
      </svg>

      {/* Subtle Upper Grid Shimmer */}
      <div
        className="bg-grid-pulse absolute inset-0"
        style={{
          backgroundImage:
            'linear-gradient(to right, var(--border) 1px, transparent 1px), linear-gradient(to bottom, var(--border) 1px, transparent 1px)',
          backgroundSize: '72px 72px',
          opacity: isLight ? 0.42 : 0.25,
          maskImage:
            'radial-gradient(ellipse 85% 65% at 50% 25%, rgba(0,0,0,0.88) 25%, transparent 100%)',
          WebkitMaskImage:
            'radial-gradient(ellipse 85% 65% at 50% 25%, rgba(0,0,0,0.88) 25%, transparent 100%)',
        }}
      />

      {/* Twinkling Stardust Micro Layer */}
      <div
        className="stardust-layer absolute inset-0"
        style={{
          backgroundImage:
            'radial-gradient(var(--accent) 1.15px, transparent 1.15px), radial-gradient(var(--text) 0.9px, transparent 0.9px)',
          backgroundSize: '58px 58px, 92px 92px',
          backgroundPosition: '0 0, 29px 46px',
          opacity: isLight ? 0.22 : 0.28,
        }}
      />
    </div>
  );
}
OPX_EOF

echo "2/7 Adding Aurora Curtain + Stardust + Horizon Plane CSS to src/index.css..."
cat << 'OPX_EOF' >> src/index.css

/* Enhanced Volumetric Aurora + Horizon Grid + Stardust */
@keyframes opxAuroraTilt {
  0%, 100% { transform: translate3d(0, 0, 0) rotate(-12deg) scale(1); opacity: 0.72; }
  50% { transform: translate3d(70px, 35px, 0) rotate(8deg) scale(1.12); opacity: 1; }
}
@keyframes opxStardustTwinkle {
  0%, 100% { opacity: 0.16; }
  50% { opacity: 0.38; }
}
@keyframes opxHorizonScroll {
  0% { background-position: 0 0; }
  100% { background-position: 0 64px; }
}
.aurora-curtain-1 {
  background: radial-gradient(ellipse 65% 48% at 38% 35%, color-mix(in srgb, var(--accent) 26%, transparent), transparent 68%);
  animation: opxAuroraTilt 19s ease-in-out infinite;
}
.aurora-curtain-2 {
  background: radial-gradient(ellipse 60% 44% at 62% 40%, color-mix(in srgb, var(--secondary) 22%, transparent), transparent 70%);
  animation: opxAuroraTilt 23s ease-in-out infinite reverse;
}
.stardust-layer {
  animation: opxStardustTwinkle 5.5s ease-in-out infinite;
  will-change: opacity;
}
.horizon-grid-plane {
  animation: opxHorizonScroll 8s linear infinite;
}
OPX_EOF

echo "3/7 Extending src/types.ts with 'clients', ClientRecord & LedgerEntry..."
python3 - << 'PY_EOF'
with open("src/types.ts", "r", encoding="utf-8") as f:
    code = f.read()

if "| 'clients'" not in code:
    code = code.replace("| 'tasks';", "| 'tasks'\n  | 'clients';")

if "export interface LedgerEntry" not in code:
    code += """
export type LedgerType = 'Income' | 'Expense' | 'Refund';
export type PaymentChannel = 'bKash' | 'Nagad' | 'Cash' | 'Bank';

export interface LedgerEntry {
  id: string;
  date: string;
  type: LedgerType;
  category: string;
  clientName: string;
  amount: number;
  method: PaymentChannel;
  reference: string;
  note?: string;
}

export interface ClientDirectoryRow {
  id: string;
  name: string;
  phone: string;
  source: 'Live' | 'Scale Demo';
  visits: number;
  totalBilled: number;
  totalPaid: number;
  totalDue: number;
  lastSeen: string;
}
"""
with open("src/types.ts", "w", encoding="utf-8") as f:
    f.write(code)
print("types.ts updated.")
PY_EOF

echo "4/7 Adding navClients translation across src/data/i18n.tsx..."
python3 - << 'PY_EOF'
with open("src/data/i18n.tsx", "r", encoding="utf-8") as f:
    code = f.read()

if "navClients:" not in code:
    code = code.replace(
        "navTasks: string;",
        "navTasks: string;\n  navClients: string;",
        1,
    )
    code = code.replace(
        "navTasks: 'Tasks / Work',",
        "navTasks: 'Tasks / Work',\n  navClients: 'Clients / Hisab',",
        1,
    )
    code = code.replace(
        "navTasks: 'কাজ / টাস্ক',",
        "navTasks: 'কাজ / টাস্ক',\n    navClients: 'ক্লায়েন্ট / হিসাব',",
        1,
    )
    code = code.replace(
        "navTasks: 'Kaj / Tasks',",
        "navTasks: 'Kaj / Tasks',\n    navClients: 'Clients / Hisab',",
        1,
    )
    code = code.replace(
        "navTasks: 'टास्क / कार्य',",
        "navTasks: 'टास्क / कार्य',\n    navClients: 'क्लाइंट / हिसाब',",
        1,
    )
    code = code.replace(
        "navTasks: 'المهام والعمل',",
        "navTasks: 'المهام والعمل',\n    navClients: 'العملاء والحساب',",
        1,
    )
    code = code.replace(
        "navTasks: 'ٹاسک / کام',",
        "navTasks: 'ٹاسک / کام',\n    navClients: 'کلائنٹس / حساب',",
        1,
    )
    with open("src/data/i18n.tsx", "w", encoding="utf-8") as f:
        f.write(code)
print("i18n.tsx updated.")
PY_EOF

echo "5/7 Creating 100,000-Client Directory & Zero-Missing Hisab Ledger (src/components/ClientsHisabView.tsx)..."
cat << 'OPX_EOF' > src/components/ClientsHisabView.tsx
import { useMemo, useState, type FormEvent } from 'react';
import {
  CheckCircle2,
  ChevronLeft,
  ChevronRight,
  Download,
  Plus,
  Printer,
  Search,
  Trash2,
  Users,
  Wallet,
  Zap,
} from 'lucide-react';
import type {
  Booking,
  ClientDirectoryRow,
  DueItem,
  LedgerEntry,
  LedgerType,
  OrderItem,
  PaymentChannel,
} from '../types';
import { formatBDT } from '../data/seed';

interface ClientsHisabViewProps {
  bookings: Booking[];
  orders: OrderItem[];
  pastDues: DueItem[];
  ledger: LedgerEntry[];
  onAddLedger: (entry: Omit<LedgerEntry, 'id' | 'date'>) => void;
  onDeleteLedger: (id: string) => void;
  onPrintClient: (client: ClientDirectoryRow) => void;
  onNotify: (title: string, desc?: string) => void;
}

const BD_FIRST = ['Nusrat', 'Farhana', 'Tasnim', 'Samia', 'Maliha', 'Raisa', 'Sabrina', 'Lamia', 'Mehzabin', 'Tanjila', 'Sadia', 'Anika', 'Tahmid', 'Rafiq', 'Arif', 'Sabbir', 'Mehedi', 'Tanvir', 'Nafisa', 'Mim'];
const BD_LAST = ['Jahan', 'Akter', 'Chowdhury', 'Rahman', 'Islam', 'Karim', 'Haque', 'Tabassum', 'Alam', 'Noor', 'Afrin', 'Hossain', 'Ahmed', 'Hasan', 'Siddika', 'Ferdous'];
const PAGE_SIZE = 25;

export function ClientsHisabView({
  bookings,
  orders,
  pastDues,
  ledger,
  onAddLedger,
  onDeleteLedger,
  onPrintClient,
  onNotify,
}: ClientsHisabViewProps) {
  const [subTab, setSubTab] = useState<'clients' | 'ledger'>('clients');
  const [search, setSearch] = useState('');
  const [dueOnly, setDueOnly] = useState(false);
  const [page, setPage] = useState(1);

  // In-memory 100,000-client stress test (never hits localStorage quota!)
  const [stressClients, setStressClients] = useState<ClientDirectoryRow[] | null>(null);
  const [genTimeMs, setGenTimeMs] = useState<number | null>(null);

  // Cashbook / Hisab Manual Entry Form
  const [entryType, setEntryType] = useState<LedgerType>('Income');
  const [entryCategory, setEntryCategory] = useState('Service Payment');
  const [entryClient, setEntryClient] = useState('');
  const [entryAmount, setEntryAmount] = useState('');
  const [entryMethod, setEntryMethod] = useState<PaymentChannel>('bKash');
  const [entryNote, setEntryNote] = useState('');

  // Build REAL live synced client directory from Bookings + Orders + Past Dues
  const liveClients = useMemo<ClientDirectoryRow[]>(() => {
    const map = new Map<string, ClientDirectoryRow>();

    const touch = (name: string, phone: string, lastSeen: string) => {
      const key = phone.replace(/\D/g, '') || name.toLowerCase();
      let row = map.get(key);
      if (!row) {
        row = {
          id: `cli-${key}`,
          name,
          phone,
          source: 'Live',
          visits: 0,
          totalBilled: 0,
          totalPaid: 0,
          totalDue: 0,
          lastSeen,
        };
        map.set(key, row);
      }
      return row;
    };

    bookings.forEach((b) => {
      if (b.status === 'Cancelled' || b.status === 'No-show') return;
      const row = touch(b.customerName, b.phone, b.dateLabel);
      row.visits += 1;
      row.totalBilled += b.price;
      const paid = b.advancePaid ? b.advanceAmount : 0;
      row.totalPaid += paid;
      row.totalDue = Math.max(0, row.totalBilled - row.totalPaid);
    });

    orders.forEach((o) => {
      const row = touch(o.customerName, o.phone, o.createdAt);
      row.visits += 1;
      row.totalBilled += o.totalAmount;
      const paid = o.paidStatus === 'Paid' ? o.totalAmount : o.paidStatus === 'Advance Paid' ? o.advanceAmount : 0;
      row.totalPaid += paid;
      row.totalDue = Math.max(0, row.totalBilled - row.totalPaid);
    });

    pastDues.forEach((d) => {
      const row = touch(d.customerName, d.phone, `${d.daysOverdue}d overdue`);
      row.totalBilled += d.amount;
      row.totalDue = Math.max(0, row.totalBilled - row.totalPaid);
    });

    return Array.from(map.values()).sort((a, b) => b.totalDue - a.totalDue);
  }, [bookings, orders, pastDues]);

  const activeDataset = stressClients ?? liveClients;

  // Single-pass O(n) pre-aggregated financial totals (instant even for 100,000 rows!)
  const totals = useMemo(() => {
    let billed = 0;
    let paid = 0;
    let due = 0;
    let dueClients = 0;
    for (let i = 0; i < activeDataset.length; i++) {
      const c = activeDataset[i];
      billed += c.totalBilled;
      paid += c.totalPaid;
      due += c.totalDue;
      if (c.totalDue > 0) dueClients += 1;
    }
    const diff = Math.abs(billed - paid - due);
    return { count: activeDataset.length, billed, paid, due, dueClients, diff };
  }, [activeDataset]);

  // Cashbook Ledger Totals (ZERO missing taka!)
  const ledgerTotals = useMemo(() => {
    let income = 0;
    let expense = 0;
    let refund = 0;
    ledger.forEach((e) => {
      if (e.type === 'Income') income += e.amount;
      else if (e.type === 'Expense') expense += e.amount;
      else refund += e.amount;
    });
    return { income, expense, refund, netCash: income - expense - refund };
  }, [ledger]);

  // Fast filtered view + pagination (DOM always renders max 25 rows!)
  const filteredRows = useMemo(() => {
    const q = search.trim().toLowerCase();
    if (!q && !dueOnly) return activeDataset;
    const out: ClientDirectoryRow[] = [];
    for (let i = 0; i < activeDataset.length; i++) {
      const c = activeDataset[i];
      if (dueOnly && c.totalDue <= 0) continue;
      if (q && !c.name.toLowerCase().includes(q) && !c.phone.includes(q)) continue;
      out.push(c);
    }
    return out;
  }, [activeDataset, search, dueOnly]);

  const totalPages = Math.max(1, Math.ceil(filteredRows.length / PAGE_SIZE));
  const safePage = Math.min(page, totalPages);
  const visibleRows = filteredRows.slice((safePage - 1) * PAGE_SIZE, safePage * PAGE_SIZE);

  const handleLoad100k = () => {
    const t0 = performance.now();
    const list: ClientDirectoryRow[] = new Array(100000);
    for (let i = 0; i < 100000; i++) {
      const name = `${BD_FIRST[i % BD_FIRST.length]} ${BD_LAST[(i * 7) % BD_LAST.length]} #${i + 1}`;
      const phone = `017${String((10000000 + i * 37) % 90000000)}`;
      const billed = 600 + ((i * 350) % 12000);
      const paid = i % 3 === 0 ? billed : Math.round(billed * 0.45);
      list[i] = {
        id: `scale-${i}`,
        name,
        phone,
        source: 'Scale Demo',
        visits: 1 + (i % 9),
        totalBilled: billed,
        totalPaid: paid,
        totalDue: billed - paid,
        lastSeen: i % 4 === 0 ? 'Today' : `${1 + (i % 28)}d ago`,
      };
    }
    setStressClients(list);
    setGenTimeMs(Math.round(performance.now() - t0));
    setPage(1);
    onNotify('100,000 clients indexed!', 'Windowed pagination keeps scrolling & search at 60fps.');
  };

  const handleExportCsv = () => {
    const rows = subTab === 'clients' ? filteredRows.slice(0, 5000) : ledger;
    let csv = '';
    if (subTab === 'clients') {
      csv = 'Name,Phone,Visits,Total Billed,Total Paid,Total Due,Last Seen\n';
      (rows as ClientDirectoryRow[]).forEach((c) => {
        csv += `"${c.name}","${c.phone}",${c.visits},${c.totalBilled},${c.totalPaid},${c.totalDue},"${c.lastSeen}"\n`;
      });
    } else {
      csv = 'Date,Type,Category,Client,Amount,Method,Reference,Note\n';
      (rows as LedgerEntry[]).forEach((l) => {
        csv += `"${l.date}","${l.type}","${l.category}","${l.clientName}",${l.amount},"${l.method}","${l.reference}","${l.note || ''}"\n`;
      });
    }
    const blob = new Blob([csv], { type: 'text/csv;charset=utf-8;' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = subTab === 'clients' ? 'opareex-clients-hisab.csv' : 'opareex-cashbook-ledger.csv';
    a.click();
    URL.revokeObjectURL(url);
    onNotify('CSV exported!', 'Ready for Excel / Accountant audit.');
  };

  const handleAddLedgerSubmit = (e: FormEvent) => {
    e.preventDefault();
    const amt = Number(entryAmount);
    if (!amt || amt <= 0) return;
    onAddLedger({
      type: entryType,
      category: entryCategory.trim() || entryType,
      clientName: entryClient.trim() || 'Walk-in / General',
      amount: amt,
      method: entryMethod,
      reference: `LDG-${Date.now().toString(36).slice(-5).toUpperCase()}`,
      note: entryNote.trim(),
    });
    setEntryAmount('');
    setEntryClient('');
    setEntryNote('');
  };

  return (
    <div className="mx-auto max-w-7xl px-4 py-6 sm:px-6">
      {/* Header */}
      <div className="flex flex-wrap items-end justify-between gap-3">
        <div>
          <p className="text-xs font-bold uppercase tracking-widest" style={{ color: 'var(--accent)' }}>
            100K-Scale Engine • Zero-Missing Accounting
          </p>
          <h1 className="mt-1 text-2xl font-extrabold sm:text-3xl" style={{ color: 'var(--text)' }}>
            Clients &amp; Complete Hisab Ledger
          </h1>
        </div>

        <div className="flex flex-wrap items-center gap-2">
          {stressClients ? (
            <button
              onClick={() => { setStressClients(null); setGenTimeMs(null); setPage(1); }}
              className="btn-glass-pro rounded-xl px-3.5 py-2 text-xs font-bold"
            >
              Back to Live Clients ({liveClients.length})
            </button>
          ) : (
            <button
              onClick={handleLoad100k}
              className="btn-liquid inline-flex items-center gap-1.5 rounded-xl px-3.5 py-2 text-xs font-extrabold"
            >
              <Zap className="h-3.5 w-3.5" /> Test 100,000 Clients
            </button>
          )}
          <button
            onClick={handleExportCsv}
            className="btn-glass-pro inline-flex items-center gap-1.5 rounded-xl px-3.5 py-2 text-xs font-bold"
          >
            <Download className="h-3.5 w-3.5" /> Export CSV
          </button>
        </div>
      </div>

      {/* Zero-Missing Reconciliation Strip */}
      <div className="glass-card mt-5 grid grid-cols-2 gap-3 rounded-2xl p-4 sm:grid-cols-3 lg:grid-cols-6">
        <div>
          <p className="text-[10.5px] font-semibold" style={{ color: 'var(--subtle)' }}>Total Clients</p>
          <p className="mt-1 text-xl font-extrabold tabular-nums" style={{ color: 'var(--text)' }}>
            {totals.count.toLocaleString('en-US')}
          </p>
        </div>
        <div>
          <p className="text-[10.5px] font-semibold" style={{ color: 'var(--subtle)' }}>Total Billed</p>
          <p className="mt-1 text-xl font-extrabold tabular-nums" style={{ color: 'var(--text)' }}>
            {formatBDT(totals.billed)}
          </p>
        </div>
        <div>
          <p className="text-[10.5px] font-semibold" style={{ color: 'var(--subtle)' }}>Collected / Paid</p>
          <p className="mt-1 text-xl font-extrabold tabular-nums" style={{ color: 'var(--accent)' }}>
            {formatBDT(totals.paid)}
          </p>
        </div>
        <div>
          <p className="text-[10.5px] font-semibold" style={{ color: 'var(--subtle)' }}>Due Remaining</p>
          <p className="mt-1 text-xl font-extrabold tabular-nums text-rose-400">
            {formatBDT(totals.due)}
          </p>
        </div>
        <div>
          <p className="text-[10.5px] font-semibold" style={{ color: 'var(--subtle)' }}>Cashbook Net</p>
          <p className="mt-1 text-xl font-extrabold tabular-nums" style={{ color: 'var(--text)' }}>
            {formatBDT(ledgerTotals.netCash)}
          </p>
        </div>
        <div className="flex flex-col justify-center">
          <span
            className="inline-flex w-fit items-center gap-1 rounded-full px-2.5 py-1 text-[10px] font-extrabold"
            style={{ backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' }}
          >
            <CheckCircle2 className="h-3 w-3" />
            {totals.diff === 0 ? '৳0 Missing' : `Diff ${formatBDT(totals.diff)}`}
          </span>
          <p className="mt-1 text-[10px]" style={{ color: 'var(--subtle)' }}>
            {genTimeMs !== null ? `100K loaded in ${genTimeMs}ms` : `${totals.dueClients.toLocaleString()} with due`}
          </p>
        </div>
      </div>

      {/* Sub Tabs */}
      <div className="mt-5 flex flex-wrap items-center justify-between gap-3">
        <div className="flex gap-1.5 rounded-xl border p-1" style={{ borderColor: 'var(--border)', backgroundColor: 'var(--surface)' }}>
          <button
            onClick={() => setSubTab('clients')}
            className={`inline-flex items-center gap-1.5 rounded-lg px-4 py-2 text-xs font-bold ${
              subTab === 'clients' ? 'nav-tab-active' : ''
            }`}
            style={subTab === 'clients' ? undefined : { color: 'var(--muted)' }}
          >
            <Users className="h-3.5 w-3.5" /> Clients Directory ({totals.count.toLocaleString()})
          </button>
          <button
            onClick={() => setSubTab('ledger')}
            className={`inline-flex items-center gap-1.5 rounded-lg px-4 py-2 text-xs font-bold ${
              subTab === 'ledger' ? 'nav-tab-active' : ''
            }`}
            style={subTab === 'ledger' ? undefined : { color: 'var(--muted)' }}
          >
            <Wallet className="h-3.5 w-3.5" /> Cashbook / Hisab ({ledger.length})
          </button>
        </div>
      </div>

      {subTab === 'clients' ? (
        <div className="glass-card mt-4 overflow-hidden rounded-2xl">
          <div className="flex flex-wrap items-center justify-between gap-3 border-b p-4" style={{ borderColor: 'var(--border)' }}>
            <div className="relative w-full sm:w-72">
              <Search className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2" style={{ color: 'var(--subtle)' }} />
              <input
                value={search}
                onChange={(e) => { setSearch(e.target.value); setPage(1); }}
                placeholder={`Search across ${totals.count.toLocaleString()} clients...`}
                className="w-full rounded-xl border py-2 pl-9 pr-3 text-xs outline-none"
              />
            </div>
            <label className="inline-flex cursor-pointer items-center gap-2 text-xs font-semibold" style={{ color: 'var(--muted)' }}>
              <input
                type="checkbox"
                checked={dueOnly}
                onChange={(e) => { setDueOnly(e.target.checked); setPage(1); }}
                className="h-4 w-4 rounded accent-[#C7FF2E]"
              />
              Show due balances only ({totals.dueClients.toLocaleString()})
            </label>
          </div>

          <div className="overflow-x-auto">
            <table className="w-full min-w-[680px] text-left text-xs">
              <thead className="border-b uppercase tracking-wider" style={{ borderColor: 'var(--border)', color: 'var(--subtle)' }}>
                <tr>
                  <th className="px-4 py-3">Client</th>
                  <th className="px-4 py-3">Phone</th>
                  <th className="px-4 py-3 text-right">Visits</th>
                  <th className="px-4 py-3 text-right">Billed</th>
                  <th className="px-4 py-3 text-right">Paid</th>
                  <th className="px-4 py-3 text-right">Due</th>
                  <th className="px-4 py-3 text-right">Receipt</th>
                </tr>
              </thead>
              <tbody className="divide-y" style={{ borderColor: 'var(--border)' }}>
                {visibleRows.map((c) => (
                  <tr key={c.id} className="transition hover:bg-white/[0.03]">
                    <td className="px-4 py-3 font-bold" style={{ color: 'var(--text)' }}>
                      {c.name}
                      <span className="ml-2 text-[10px] font-normal" style={{ color: 'var(--subtle)' }}>{c.lastSeen}</span>
                    </td>
                    <td className="px-4 py-3 font-mono" style={{ color: 'var(--muted)' }}>{c.phone}</td>
                    <td className="px-4 py-3 text-right tabular-nums" style={{ color: 'var(--muted)' }}>{c.visits}</td>
                    <td className="px-4 py-3 text-right font-semibold tabular-nums" style={{ color: 'var(--text)' }}>{formatBDT(c.totalBilled)}</td>
                    <td className="px-4 py-3 text-right font-bold tabular-nums" style={{ color: 'var(--accent)' }}>{formatBDT(c.totalPaid)}</td>
                    <td className="px-4 py-3 text-right font-bold tabular-nums" style={{ color: c.totalDue > 0 ? '#fb7185' : 'var(--subtle)' }}>{formatBDT(c.totalDue)}</td>
                    <td className="px-4 py-3 text-right">
                      <button
                        onClick={() => onPrintClient(c)}
                        className="btn-glass-pro inline-flex items-center gap-1 rounded-lg px-2.5 py-1 text-[10px] font-bold"
                      >
                        <Printer className="h-3 w-3" /> Print
                      </button>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>

          {/* Instant Windowed Pagination Controls */}
          <div className="flex flex-wrap items-center justify-between gap-2 border-t px-4 py-3 text-xs" style={{ borderColor: 'var(--border)', color: 'var(--muted)' }}>
            <span>
              Showing {((safePage - 1) * PAGE_SIZE + 1).toLocaleString()}–{Math.min(safePage * PAGE_SIZE, filteredRows.length).toLocaleString()} of{' '}
              <strong style={{ color: 'var(--text)' }}>{filteredRows.length.toLocaleString()}</strong> clients
            </span>
            <div className="flex items-center gap-2">
              <button
                disabled={safePage <= 1}
                onClick={() => setPage((p) => Math.max(1, p - 1))}
                className="btn-glass-pro inline-flex items-center gap-1 rounded-lg px-2.5 py-1 disabled:opacity-35"
              >
                <ChevronLeft className="h-3.5 w-3.5" /> Prev
              </button>
              <span className="font-mono font-bold" style={{ color: 'var(--text)' }}>
                {safePage.toLocaleString()} / {totalPages.toLocaleString()}
              </span>
              <button
                disabled={safePage >= totalPages}
                onClick={() => setPage((p) => Math.min(totalPages, p + 1))}
                className="btn-glass-pro inline-flex items-center gap-1 rounded-lg px-2.5 py-1 disabled:opacity-35"
              >
                Next <ChevronRight className="h-3.5 w-3.5" />
              </button>
            </div>
          </div>
        </div>
      ) : (
        <div className="mt-4 space-y-4">
          {/* Cashbook Quick Add */}
          <form onSubmit={handleAddLedgerSubmit} className="glass-card grid gap-2.5 rounded-2xl p-4 sm:grid-cols-2 lg:grid-cols-6">
            <select value={entryType} onChange={(e) => setEntryType(e.target.value as LedgerType)} className="rounded-xl border px-3 py-2 text-xs font-bold outline-none">
              <option>Income</option>
              <option>Expense</option>
              <option>Refund</option>
            </select>
            <input value={entryCategory} onChange={(e) => setEntryCategory(e.target.value)} placeholder="Category (Rent, Supply, Payment)" className="rounded-xl border px-3 py-2 text-xs outline-none" />
            <input value={entryClient} onChange={(e) => setEntryClient(e.target.value)} placeholder="Client / Vendor" className="rounded-xl border px-3 py-2 text-xs outline-none" />
            <input required type="number" min={1} value={entryAmount} onChange={(e) => setEntryAmount(e.target.value)} placeholder="Amount (৳)" className="rounded-xl border px-3 py-2 text-xs outline-none" />
            <select value={entryMethod} onChange={(e) => setEntryMethod(e.target.value as PaymentChannel)} className="rounded-xl border px-3 py-2 text-xs font-bold outline-none">
              <option>bKash</option>
              <option>Nagad</option>
              <option>Cash</option>
              <option>Bank</option>
            </select>
            <button type="submit" className="btn-liquid inline-flex items-center justify-center gap-1 rounded-xl py-2 text-xs font-extrabold">
              <Plus className="h-4 w-4" /> Record Entry
            </button>
            <input value={entryNote} onChange={(e) => setEntryNote(e.target.value)} placeholder="Optional note / TrxID..." className="rounded-xl border px-3 py-2 text-xs outline-none sm:col-span-2 lg:col-span-6" />
          </form>

          {/* Summary Row */}
          <div className="grid grid-cols-3 gap-3 text-center text-xs">
            <div className="glass-card rounded-xl p-3">
              <p style={{ color: 'var(--subtle)' }}>Total In (Income)</p>
              <p className="mt-1 text-lg font-extrabold" style={{ color: 'var(--accent)' }}>{formatBDT(ledgerTotals.income)}</p>
            </div>
            <div className="glass-card rounded-xl p-3">
              <p style={{ color: 'var(--subtle)' }}>Out (Expense + Refund)</p>
              <p className="mt-1 text-lg font-extrabold text-rose-400">{formatBDT(ledgerTotals.expense + ledgerTotals.refund)}</p>
            </div>
            <div className="glass-card rounded-xl p-3">
              <p style={{ color: 'var(--subtle)' }}>Net Cash in Hand</p>
              <p className="mt-1 text-lg font-extrabold" style={{ color: 'var(--text)' }}>{formatBDT(ledgerTotals.netCash)}</p>
            </div>
          </div>

          <div className="glass-card overflow-hidden rounded-2xl">
            <div className="overflow-x-auto">
              <table className="w-full min-w-[660px] text-left text-xs">
                <thead className="border-b uppercase tracking-wider" style={{ borderColor: 'var(--border)', color: 'var(--subtle)' }}>
                  <tr>
                    <th className="px-4 py-3">Ref / Date</th>
                    <th className="px-4 py-3">Type</th>
                    <th className="px-4 py-3">Category &amp; Note</th>
                    <th className="px-4 py-3">Client / Party</th>
                    <th className="px-4 py-3">Method</th>
                    <th className="px-4 py-3 text-right">Amount</th>
                    <th className="px-4 py-3 text-right">Del</th>
                  </tr>
                </thead>
                <tbody className="divide-y" style={{ borderColor: 'var(--border)' }}>
                  {ledger.map((l) => (
                    <tr key={l.id}>
                      <td className="px-4 py-3 font-mono" style={{ color: 'var(--muted)' }}>
                        <div className="font-bold" style={{ color: 'var(--text)' }}>{l.reference}</div>
                        <div className="text-[10px]">{l.date}</div>
                      </td>
                      <td className="px-4 py-3">
                        <span
                          className="rounded-full px-2 py-0.5 text-[10px] font-extrabold"
                          style={
                            l.type === 'Income'
                              ? { backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' }
                              : { backgroundColor: 'rgba(244,63,94,0.18)', color: '#fb7185' }
                          }
                        >
                          {l.type}
                        </span>
                      </td>
                      <td className="px-4 py-3" style={{ color: 'var(--text)' }}>
                        <div className="font-semibold">{l.category}</div>
                        {l.note && <div className="text-[10px]" style={{ color: 'var(--subtle)' }}>{l.note}</div>}
                      </td>
                      <td className="px-4 py-3" style={{ color: 'var(--muted)' }}>{l.clientName}</td>
                      <td className="px-4 py-3 font-semibold" style={{ color: 'var(--muted)' }}>{l.method}</td>
                      <td className="px-4 py-3 text-right font-extrabold tabular-nums" style={{ color: l.type === 'Income' ? 'var(--accent)' : '#fb7185' }}>
                        {l.type === 'Income' ? '+' : '-'}{formatBDT(l.amount)}
                      </td>
                      <td className="px-4 py-3 text-right">
                        <button onClick={() => onDeleteLedger(l.id)} className="opacity-60 hover:text-rose-400 hover:opacity-100" style={{ color: 'var(--muted)' }}>
                          <Trash2 className="h-3.5 w-3.5" />
                        </button>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
OPX_EOF

echo "6/7 Wiring Clients / Hisab + Overdue Due Settlement into Sidebar, BookingView & App.tsx..."
python3 - << 'PY_EOF'
# 1. Sidebar.tsx -> add Clients / Hisab nav link
with open("src/components/Sidebar.tsx", "r", encoding="utf-8") as f:
    sb = f.read()

if "BookOpen" not in sb:
    sb = sb.replace("Bot,", "BookOpen,\n  Bot,")
    sb = sb.replace(
        "{ id: 'dashboard', label: t.navDashboard, icon: LayoutDashboard },",
        "{ id: 'dashboard', label: t.navDashboard, icon: LayoutDashboard },\n    { id: 'clients', label: t.navClients || 'Clients / Hisab', icon: BookOpen },",
        1,
    )
    with open("src/components/Sidebar.tsx", "w", encoding="utf-8") as f:
        f.write(sb)

# 2. BookingView.tsx -> add Mark Paid button for overdue dues
with open("src/components/BookingView.tsx", "r", encoding="utf-8") as f:
    bv = f.read()

if "onSettleDue" not in bv:
    bv = bv.replace(
        "onSendDueReminder: (due: DueItem) => void;",
        "onSendDueReminder: (due: DueItem) => void;\n  onSettleDue: (due: DueItem) => void;",
    )
    bv = bv.replace(
        "onSendDueReminder,\n",
        "onSendDueReminder,\n  onSettleDue,\n",
        1,
    )
    bv = bv.replace(
        """                    <button
                      onClick={() => onSendDueReminder(due)}
                      className="mt-2.5 flex w-full items-center justify-center gap-1.5 rounded-lg bg-[#FF7A1A] py-2 text-xs font-bold text-white hover:bg-orange-500"
                    >
                      <Send className="h-3.5 w-3.5" /> Queue Due Reminder
                    </button>""",
        """                    <div className="mt-2.5 flex gap-2">
                      <button
                        onClick={() => onSendDueReminder(due)}
                        className="btn-liquid flex flex-1 items-center justify-center gap-1 rounded-lg py-2 text-[11px] font-extrabold"
                      >
                        <Send className="h-3 w-3" /> Remind
                      </button>
                      <button
                        onClick={() => onSettleDue(due)}
                        className="btn-glass-pro flex-1 rounded-lg py-2 text-[11px] font-bold"
                      >
                        Mark Paid
                      </button>
                    </div>""",
    )
    # Also handle already-rethemed className variant if needed
    bv = bv.replace(
        """                    <button
                      onClick={() => onSendDueReminder(due)}
                      className="mt-2.5 flex w-full items-center justify-center gap-1.5 rounded-lg bg-[#C7FF2E] py-2 text-xs font-bold text-[#0A0A0A] hover:bg-[#b5eb1d]"
                    >
                      <Send className="h-3.5 w-3.5" /> Queue Due Reminder
                    </button>""",
        """                    <div className="mt-2.5 flex gap-2">
                      <button
                        onClick={() => onSendDueReminder(due)}
                        className="btn-liquid flex flex-1 items-center justify-center gap-1 rounded-lg py-2 text-[11px] font-extrabold"
                      >
                        <Send className="h-3 w-3" /> Remind
                      </button>
                      <button
                        onClick={() => onSettleDue(due)}
                        className="btn-glass-pro flex-1 rounded-lg py-2 text-[11px] font-bold"
                      >
                        Mark Paid
                      </button>
                    </div>""",
    )
    with open("src/components/BookingView.tsx", "w", encoding="utf-8") as f:
        f.write(bv)

# 3. App.tsx -> wire ledger state, automatic accounting entries, settle due, & ClientsHisabView
with open("src/App.tsx", "r", encoding="utf-8") as f:
    app = f.read()

if "ClientsHisabView" not in app:
    app = app.replace(
        "  DueItem,\n",
        "  ClientDirectoryRow,\n  DueItem,\n  LedgerEntry,\n",
        1,
    )
    app = app.replace(
        "import { WorkManagerView } from './components/WorkManagerView';",
        "import { WorkManagerView } from './components/WorkManagerView';\nimport { ClientsHisabView } from './components/ClientsHisabView';",
        1,
    )
    app = app.replace(
        "const TASKS_KEY = 'opareex_tasks_v1';",
        """const TASKS_KEY = 'opareex_tasks_v1';
const LEDGER_KEY = 'opareex_ledger_v1';

const SEED_LEDGER: LedgerEntry[] = [
  { id: 'lg-1', date: 'Today, 09:15 AM', type: 'Income', category: 'Bridal Advance', clientName: 'Nusrat Jahan', amount: 2500, method: 'bKash', reference: 'BK-9182' },
  { id: 'lg-2', date: 'Today, 10:20 AM', type: 'Income', category: 'Order #1041 Advance', clientName: 'Anika Hossain', amount: 400, method: 'bKash', reference: 'BK-9204' },
  { id: 'lg-3', date: 'Today, 11:05 AM', type: 'Income', category: 'QR Order #1042', clientName: 'Tahmidul Islam', amount: 840, method: 'Nagad', reference: 'NG-4410' },
  { id: 'lg-4', date: 'Today, 12:00 PM', type: 'Expense', category: 'Studio Supplies', clientName: 'Dhanmondi Mart', amount: 950, method: 'Cash', reference: 'EXP-108', note: 'Hair mask refill' },
];""",
        1,
    )
    app = app.replace(
        "const [tasks, setTasks] = useState<WorkTask[]>(() => loadJSON(TASKS_KEY, SEED_TASKS));",
        "const [tasks, setTasks] = useState<WorkTask[]>(() => loadJSON(TASKS_KEY, SEED_TASKS));\n  const [ledger, setLedger] = useState<LedgerEntry[]>(() => loadJSON(LEDGER_KEY, SEED_LEDGER));",
        1,
    )
    app = app.replace(
        "try { window.localStorage.setItem(TASKS_KEY, JSON.stringify(tasks)); } catch { /* ignore */ }",
        "try { window.localStorage.setItem(TASKS_KEY, JSON.stringify(tasks)); } catch { /* ignore */ }\n  }, [tasks]);\n  useEffect(() => {\n    try { window.localStorage.setItem(LEDGER_KEY, JSON.stringify(ledger)); } catch { /* ignore */ }\n  }, [ledger]);\n  useEffect(() => {",
        1,
    )
    # Fix duplicate effect closure cleanly: instead insert separate effect safely
    app = app.replace(
        "  }, [tasks]);\n  useEffect(() => {\n    try { window.localStorage.setItem(LEDGER_KEY, JSON.stringify(ledger)); } catch { /* ignore */ }\n  }, [ledger]);\n  useEffect(() => {\n  }, [tasks]);",
        "  }, [tasks]);\n  useEffect(() => {\n    try { window.localStorage.setItem(LEDGER_KEY, JSON.stringify(ledger)); } catch { /* ignore */ }\n  }, [ledger]);",
        1,
    )
    app = app.replace(
        "setTasks(SEED_TASKS);",
        "setTasks(SEED_TASKS);\n    setLedger(SEED_LEDGER);",
        1,
    )
    app = app.replace(
        "toast('Advance marked paid');",
        """const bk = state.bookings.find((x) => x.id === id);
                  if (bk) {
                    setLedger((prev) => [{ id: genId('lg'), date: nowLabel(), type: 'Income', category: 'Booking Advance', clientName: bk.customerName, amount: bk.advanceAmount, method: 'bKash', reference: `BK-${bk.id.slice(-4).toUpperCase()}` }, ...prev]);
                  }
                  toast('Advance paid & logged in Hisab');""",
        1,
    )
    app = app.replace(
        "onSendDueReminder={handleSendDueReminder}",
        """onSendDueReminder={handleSendDueReminder}
                onSettleDue={(due) => {
                  setState((prev) => ({ ...prev, pastDues: prev.pastDues.filter((d) => d.id !== due.id) }));
                  setLedger((prev) => [{ id: genId('lg'), date: nowLabel(), type: 'Income', category: 'Due Recovered', clientName: due.customerName, amount: due.amount, method: 'bKash', reference: `DUE-${due.id.slice(-4).toUpperCase()}` }, ...prev]);
                  toast('Due settled & added to Hisab!', `${formatBDT(due.amount)} from ${due.customerName}`);
                }}""",
        1,
    )
    app = app.replace(
        "{activeTab === 'tasks' && (",
        """{activeTab === 'clients' && (
              <ClientsHisabView
                bookings={state.bookings}
                orders={state.orders}
                pastDues={state.pastDues}
                ledger={ledger}
                onAddLedger={(inp) => {
                  setLedger((prev) => [{ ...inp, id: genId('lg'), date: nowLabel() }, ...prev]);
                  toast(`${inp.type} recorded in Hisab`, `${formatBDT(inp.amount)} • ${inp.clientName}`);
                }}
                onDeleteLedger={(id) => {
                  setLedger((prev) => prev.filter((l) => l.id !== id));
                  toast('Ledger entry removed', undefined, 'warning');
                }}
                onPrintClient={(c: ClientDirectoryRow) => {
                  setActiveReceipt({
                    bannerTitle: 'CLIENT HISAB STATEMENT',
                    merchantId: 'OPX-BD-2026 // ST-01',
                    trackingId: `OPX-HISAB-${c.phone.slice(-4)}`,
                    businessName: state.business.name,
                    businessTagline: state.business.tagline,
                    businessContact: `${state.business.area} · bKash ${state.business.bkashNumber}`,
                    issuedAt: formatBstNow(),
                    lines: [
                      { no: '01', label: `Total Visits: ${c.visits}`, value: formatBDT(c.totalBilled) },
                      { no: '02', label: 'Total Paid / Advance', value: formatBDT(c.totalPaid) },
                    ],
                    totalLabel: 'DUE BALANCE',
                    totalValue: formatBDT(c.totalDue),
                    metaRows: [
                      { label: 'TOTAL BILLED', value: formatBDT(c.totalBilled) },
                      { label: 'TOTAL PAID', value: formatBDT(c.totalPaid) },
                      { label: 'STATUS', value: c.totalDue === 0 ? 'CLEARED' : 'DUE PENDING' },
                    ],
                    clientName: c.name,
                    clientPhone: c.phone,
                    clientAddress: state.business.area,
                    note: 'Complete statement verified via Opareex Hisab Engine.',
                    stampText: c.totalDue === 0 ? 'VERIFIED // PAID' : 'VERIFIED // DUE',
                  });
                }}
                onNotify={(title, desc) => toast(title, desc)}
              />
            )}

            {activeTab === 'tasks' && (""",
        1,
    )
    with open("src/App.tsx", "w", encoding="utf-8") as f:
        f.write(app)

print("Clients / Hisab wired cleanly!")
PY_EOF

echo "7/7 Running FULL AUDIT: TypeScript check + Production Vite build..."
npx tsc --noEmit
npm run build

echo "Audit passed with 0 errors! Starting app on port 5173..."
npm run dev
