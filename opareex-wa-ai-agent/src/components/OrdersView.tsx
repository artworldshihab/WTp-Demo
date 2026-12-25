import { useState, type FormEvent } from 'react';
import { CreditCard, Plus, Printer, Send, ShoppingBag } from 'lucide-react';
import type { OrderItem, OrderStatus, PaidStatus } from '../types';
import { formatBDT } from '../data/seed';
import { useLanguage } from '../data/i18n';

interface OrdersViewProps {
  orders: OrderItem[];
  onCreateOrder: (input: {
    customerName: string;
    phone: string;
    itemName: string;
    variant: string;
    qty: number;
    unitPrice: number;
    address: string;
    paymentMethod: 'bKash' | 'Nagad';
  }) => void;
  onUpdatePaidStatus: (id: string, status: PaidStatus) => void;
  onUpdateOrderStatus: (id: string, status: OrderStatus) => void;
  onSendPaymentLink: (order: OrderItem) => void;
  onPrintOrder: (order: OrderItem) => void;
}

const PAID_STYLE: Record<PaidStatus, string> = {
  Unpaid: 'border-rose-400/35 bg-rose-500/15 text-rose-200',
  'Advance Paid': 'border-[#C7FF2E]/35 bg-[#C7FF2E]/15 text-[#C7FF2E]',
  Paid: 'border-[#C7FF2E]/35 bg-[#C7FF2E]/15 text-[#C7FF2E]',
};

export function OrdersView({
  orders,
  onCreateOrder,
  onUpdatePaidStatus,
  onUpdateOrderStatus,
  onSendPaymentLink,
  onPrintOrder,
}: OrdersViewProps) {
  const { t } = useLanguage();
  const [showForm, setShowForm] = useState(false);
  const [name, setName] = useState('');
  const [phone, setPhone] = useState('');
  const [item, setItem] = useState('');
  const [variant, setVariant] = useState('');
  const [qty, setQty] = useState(1);
  const [price, setPrice] = useState(950);
  const [address, setAddress] = useState('');
  const [method, setMethod] = useState<'bKash' | 'Nagad'>('bKash');

  const submit = (e: FormEvent) => {
    e.preventDefault();
    if (!name.trim() || !phone.trim() || !item.trim() || !address.trim()) return;
    onCreateOrder({
      customerName: name.trim(),
      phone: phone.trim(),
      itemName: item.trim(),
      variant: variant.trim() || 'Standard',
      qty: Math.max(1, Number(qty) || 1),
      unitPrice: Math.max(50, Number(price) || 50),
      address: address.trim(),
      paymentMethod: method,
    });
    setName('');
    setPhone('');
    setItem('');
    setVariant('');
    setQty(1);
    setAddress('');
    setShowForm(false);
  };

  return (
    <div className="mx-auto max-w-7xl px-4 py-7 sm:px-6">
      <div className="flex flex-wrap items-end justify-between gap-3">
        <div>
          <p className="text-xs font-bold uppercase tracking-widest text-[#C7FF2E]">
            Order Management & Payment Links
          </p>
          <h1 className="mt-1 text-2xl font-extrabold text-[#F7F7F1] sm:text-3xl">
            {t.ordersHeading} ({orders.length})
          </h1>
        </div>
        <button
          onClick={() => setShowForm((v) => !v)}
          className="inline-flex items-center gap-1.5 rounded-xl bg-[#C7FF2E] px-4 py-2.5 text-xs font-bold text-[#0A0A0A] hover:bg-[#b5eb1d]"
        >
          <Plus className="h-4 w-4" />
          {showForm ? 'Close Form' : 'New Order'}
        </button>
      </div>

      {showForm && (
        <form
          onSubmit={submit}
          className="glass-card mt-5 grid gap-3 rounded-2xl p-5 sm:grid-cols-2 lg:grid-cols-4"
        >
          <input
            required
            value={name}
            onChange={(e) => setName(e.target.value)}
            placeholder="Customer name"
            className="rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-xs text-[#F7F7F1] outline-none focus:border-[#C7FF2E]"
          />
          <input
            required
            value={phone}
            onChange={(e) => setPhone(e.target.value)}
            placeholder="Phone (017XX-XXXXXX)"
            className="rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-xs text-[#F7F7F1] outline-none focus:border-[#C7FF2E]"
          />
          <input
            required
            value={item}
            onChange={(e) => setItem(e.target.value)}
            placeholder="Item name"
            className="rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-xs text-[#F7F7F1] outline-none focus:border-[#C7FF2E]"
          />
          <input
            value={variant}
            onChange={(e) => setVariant(e.target.value)}
            placeholder="Size / Variant (e.g., 250g Jar)"
            className="rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-xs text-[#F7F7F1] outline-none focus:border-[#C7FF2E]"
          />
          <input
            type="number"
            min={1}
            value={qty}
            onChange={(e) => setQty(Number(e.target.value))}
            placeholder="Qty"
            className="rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-xs text-[#F7F7F1] outline-none"
          />
          <input
            type="number"
            min={50}
            value={price}
            onChange={(e) => setPrice(Number(e.target.value))}
            placeholder="Unit price (৳)"
            className="rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-xs text-[#F7F7F1] outline-none"
          />
          <select
            value={method}
            onChange={(e) => setMethod(e.target.value as 'bKash' | 'Nagad')}
            className="rounded-xl border border-[#C9D0D6]/20 bg-[#0A0A0A] px-3 py-2 text-xs text-[#F7F7F1] outline-none"
          >
            <option value="bKash">bKash</option>
            <option value="Nagad">Nagad</option>
          </select>
          <input
            required
            value={address}
            onChange={(e) => setAddress(e.target.value)}
            placeholder="Delivery address"
            className="rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-xs text-[#F7F7F1] outline-none focus:border-[#C7FF2E] sm:col-span-2 lg:col-span-3"
          />
          <button
            type="submit"
            className="rounded-xl bg-[#C7FF2E] py-2 text-xs font-bold text-[#0A0A0A] hover:bg-[#d6dde3]"
          >
            Create Order
          </button>
        </form>
      )}

      <div className="mt-6 grid gap-4 md:grid-cols-2">
        {orders.map((o) => (
          <div key={o.id} className="glass-card rounded-2xl p-5">
            <div className="flex flex-wrap items-start justify-between gap-2">
              <div>
                <div className="flex items-center gap-2">
                  <span className="inline-flex items-center gap-1 rounded-lg bg-[#C7FF2E]/15 px-2 py-0.5 text-xs font-bold text-[#C7FF2E]">
                    <ShoppingBag className="h-3 w-3" /> {o.orderNumber}
                  </span>
                  <span className="rounded-full bg-[#C9D0D6]/12 px-2 py-0.5 text-[10px] font-semibold text-[#C9D0D6]">
                    {o.source}
                  </span>
                  <span
                    className={`rounded-full border px-2 py-0.5 text-[10px] font-bold ${PAID_STYLE[o.paidStatus]}`}
                  >
                    {o.paidStatus}
                  </span>
                </div>
                <h3 className="mt-2 text-base font-bold text-[#F7F7F1]">{o.customerName}</h3>
                <p className="text-xs text-[#6F7780]">{o.phone}</p>
              </div>
              <div className="text-right">
                <p className="text-xl font-extrabold text-[#C7FF2E]">{formatBDT(o.totalAmount)}</p>
                <p className="text-[11px] text-[#6F7780]">{o.paymentMethod}</p>
              </div>
            </div>

            <div className="mt-3 rounded-xl border border-[#C9D0D6]/14 bg-[#0A0A0A]/60 p-3 text-xs text-[#C9D0D6]">
              <p>
                <strong className="text-[#F7F7F1]">
                  {o.qty}× {o.itemName}
                </strong>{' '}
                — Variant: {o.variant}
              </p>
              <p className="mt-1 text-[#6F7780]">Address: {o.address}</p>
              <p className="mt-1 flex items-center gap-1 text-[#C7FF2E]">
                <CreditCard className="h-3.5 w-3.5" /> {o.paymentLink}
              </p>
            </div>

            <div className="mt-3 flex flex-wrap items-center gap-2">
              <select
                value={o.orderStatus}
                onChange={(e) => onUpdateOrderStatus(o.id, e.target.value as OrderStatus)}
                aria-label="Order status"
                className="rounded-lg border border-[#C9D0D6]/20 bg-[#0A0A0A] px-2.5 py-1.5 text-xs font-semibold text-[#F7F7F1] outline-none"
              >
                {(['New', 'Confirmed', 'Preparing', 'Delivered'] as OrderStatus[]).map((st) => (
                  <option key={st} value={st}>
                    {st}
                  </option>
                ))}
              </select>

              <button
                onClick={() => onPrintOrder(o)}
                className="btn-glass-pro inline-flex items-center gap-1 rounded-lg px-2.5 py-1.5 text-xs font-semibold"
              >
                <Printer className="h-3 w-3" /> Receipt
              </button>
              <button
                onClick={() => onSendPaymentLink(o)}
                className="inline-flex items-center gap-1 rounded-lg bg-[#C7FF2E] px-3 py-1.5 text-xs font-bold text-[#0A0A0A] hover:bg-[#b5eb1d]"
              >
                <Send className="h-3 w-3" /> Send Payment Link
              </button>

              {o.paidStatus !== 'Advance Paid' && o.paidStatus !== 'Paid' && (
                <button
                  onClick={() => onUpdatePaidStatus(o.id, 'Advance Paid')}
                  className="rounded-lg border border-[#C7FF2E]/35 bg-[#C7FF2E]/15 px-2.5 py-1.5 text-xs font-semibold text-[#C7FF2E]"
                >
                  Mark Adv Paid
                </button>
              )}
              {o.paidStatus !== 'Paid' && (
                <button
                  onClick={() => onUpdatePaidStatus(o.id, 'Paid')}
                  className="rounded-lg border border-[#C7FF2E]/35 bg-[#C7FF2E]/15 px-2.5 py-1.5 text-xs font-semibold text-[#C7FF2E]"
                >
                  Mark Paid
                </button>
              )}
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}
