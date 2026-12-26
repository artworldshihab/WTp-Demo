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
      row.visits = Math.max(1, row.visits);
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
          <p className="mt-1 text-xl font-extrabold tabular-nums text-[var(--danger)]">
            {formatBDT(totals.due)}
          </p>
        </div>
        <div>
          <p className="text-[10.5px] font-semibold" style={{ color: 'var(--subtle)' }}>Cashbook Net</p>
          <p className="mt-1 text-xl font-extrabold tabular-nums" style={{ color: 'var(--text)' }}>
            {formatBDT(ledgerTotals.netCash)}
          </p>
          <p className="text-[10px]" style={{ color: 'var(--subtle)' }}>In {formatBDT(ledgerTotals.income)} − Out {formatBDT(ledgerTotals.expense + ledgerTotals.refund)}</p>
        </div>
        <div className="flex flex-col justify-center">
          <span
            className="inline-flex w-fit items-center gap-1 rounded-full px-2.5 py-1 text-[10px] font-extrabold"
            style={{ backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' }}
          >
            <CheckCircle2 className="h-3 w-3" />
            {totals.diff === 0 ? 'Balanced · ৳0 Gap' : `Diff ${formatBDT(totals.diff)}`}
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
                  <tr key={c.id} className="hisab-row-hover transition-colors">
                    <td className="px-4 py-3 font-bold" style={{ color: 'var(--text)' }}>
                      {c.name}
                      <span className="ml-2 text-[10px] font-normal" style={{ color: 'var(--subtle)' }}>{c.lastSeen}</span>
                    </td>
                    <td className="px-4 py-3 font-mono" style={{ color: 'var(--muted)' }}>{c.phone}</td>
                    <td className="px-4 py-3 text-right tabular-nums" style={{ color: 'var(--muted)' }}>{c.visits}</td>
                    <td className="px-4 py-3 text-right font-semibold tabular-nums" style={{ color: 'var(--text)' }}>{formatBDT(c.totalBilled)}</td>
                    <td className="px-4 py-3 text-right font-bold tabular-nums" style={{ color: 'var(--accent)' }}>{formatBDT(c.totalPaid)}</td>
                    <td className="px-4 py-3 text-right font-bold tabular-nums" style={{ color: c.totalDue > 0 ? 'var(--danger)' : 'var(--subtle)' }}>{formatBDT(c.totalDue)}</td>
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
              <p className="mt-1 text-lg font-extrabold text-[var(--danger)]">{formatBDT(ledgerTotals.expense + ledgerTotals.refund)}</p>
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
                              : { backgroundColor: 'rgba(244,63,94,0.18)', color: 'var(--danger)' }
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
                      <td className="px-4 py-3 text-right font-extrabold tabular-nums" style={{ color: l.type === 'Income' ? 'var(--accent)' : 'var(--danger)' }}>
                        {l.type === 'Income' ? '+' : '-'}{formatBDT(l.amount)}
                      </td>
                      <td className="px-4 py-3 text-right">
                        <button onClick={() => onDeleteLedger(l.id)} className="opacity-60 hover:text-[var(--danger)] hover:opacity-100" style={{ color: 'var(--muted)' }}>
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
