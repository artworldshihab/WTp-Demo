export interface ReceiptLine {
  no: string;
  label: string;
  value: string;
}

export interface ThermalReceiptData {
  bannerTitle: string;
  merchantId: string;
  trackingId: string;
  businessName: string;
  businessTagline: string;
  businessContact: string;
  issuedAt: string;
  lines: ReceiptLine[];
  metaRows: { label: string; value: string }[];
  clientName: string;
  clientPhone: string;
  clientAddress: string;
  note: string;
  stampText: string;
  totalLabel?: string;
  totalValue?: string;
}

/**
 * Renders the 80mm thermal receipt to an offscreen high-DPI PNG and downloads it.
 */
export function downloadReceiptPng(receipt: ThermalReceiptData): void {
  const width = 560;
  const height = 980;
  const canvas = document.createElement('canvas');
  canvas.width = width;
  canvas.height = height;
  const ctx = canvas.getContext('2d');
  if (!ctx) return;

  // Background thermal paper
  const grad = ctx.createLinearGradient(0, 0, 0, height);
  grad.addColorStop(0, '#E9E9E2');
  grad.addColorStop(0.08, '#F6F6F0');
  grad.addColorStop(1, '#EEEEF6'.replace('F6', 'E7'));
  ctx.fillStyle = '#F3F3EC';
  ctx.fillRect(0, 0, width, height);

  // Subtle top feed shadow
  const topShade = ctx.createLinearGradient(0, 0, 0, 32);
  topShade.addColorStop(0, 'rgba(0,0,0,0.18)');
  topShade.addColorStop(1, 'rgba(0,0,0,0)');
  ctx.fillStyle = topShade;
  ctx.fillRect(0, 0, width, 32);

  // Logo squircle
  ctx.fillStyle = '#121414';
  ctx.beginPath();
  ctx.roundRect(width / 2 - 28, 34, 56, 56, 14);
  ctx.fill();
  ctx.fillStyle = '#C7FF2E';
  ctx.font = 'bold 28px monospace';
  ctx.textAlign = 'center';
  ctx.fillText('✦', width / 2, 72);

  // Business title
  ctx.fillStyle = '#111111';
  ctx.font = '900 28px system-ui, sans-serif';
  ctx.fillText(receipt.businessName.toUpperCase(), width / 2, 128);

  ctx.fillStyle = '#555555';
  ctx.font = '600 13px monospace';
  ctx.fillText(receipt.businessTagline.toUpperCase(), width / 2, 152);
  ctx.fillText(receipt.businessContact.toUpperCase(), width / 2, 171);

  // Dark Banner
  ctx.fillStyle = '#111111';
  ctx.fillRect(34, 194, width - 68, 38);
  ctx.fillStyle = '#F7F7F1';
  ctx.font = 'bold 16px monospace';
  ctx.fillText(receipt.bannerTitle.toUpperCase(), width / 2, 219);

  // Metadata
  let y = 266;
  ctx.font = '600 14px monospace';
  const drawPair = (l: string, v: string, bold = false) => {
    ctx.textAlign = 'left';
    ctx.fillStyle = '#666666';
    ctx.fillText(l, 38, y);
    ctx.textAlign = 'right';
    ctx.fillStyle = '#111111';
    ctx.font = bold ? 'bold 14px monospace' : '600 14px monospace';
    ctx.fillText(v.slice(0, 34), width - 38, y);
    ctx.font = '600 14px monospace';
    y += 24;
  };

  drawPair('MERCHANT ID', receipt.merchantId, true);
  drawPair('TRACKING ID', receipt.trackingId, true);
  drawPair('ISSUED (BST)', receipt.issuedAt, true);

  // Double rule
  ctx.strokeStyle = '#111111';
  ctx.lineWidth = 2;
  ctx.beginPath();
  ctx.moveTo(34, y);
  ctx.lineTo(width - 34, y);
  ctx.stroke();
  ctx.lineWidth = 1;
  ctx.beginPath();
  ctx.moveTo(34, y + 4);
  ctx.lineTo(width - 34, y + 4);
  ctx.stroke();
  y += 28;

  // Table header
  ctx.textAlign = 'left';
  ctx.fillStyle = '#111111';
  ctx.font = 'bold 13px monospace';
  ctx.fillText('NO   SCOPE / ITEM', 38, y);
  ctx.textAlign = 'right';
  ctx.fillText('STAT / AMT', width - 38, y);
  y += 10;
  ctx.setLineDash([4, 4]);
  ctx.beginPath();
  ctx.moveTo(34, y);
  ctx.lineTo(width - 34, y);
  ctx.stroke();
  ctx.setLineDash([]);
  y += 24;

  // Lines
  receipt.lines.forEach((line) => {
    ctx.textAlign = 'left';
    ctx.fillStyle = '#111111';
    ctx.font = 'bold 14px monospace';
    ctx.fillText(`${line.no}   ${line.label.slice(0, 28)}`, 38, y);
    ctx.textAlign = 'right';
    ctx.fillText(line.value, width - 38, y);
    y += 26;
  });

  if (receipt.totalLabel && receipt.totalValue) {
    y += 4;
    ctx.strokeStyle = '#111111';
    ctx.lineWidth = 1.5;
    ctx.beginPath();
    ctx.moveTo(34, y);
    ctx.lineTo(width - 34, y);
    ctx.stroke();
    y += 26;
    drawPair(receipt.totalLabel, receipt.totalValue, true);
  }

  y += 10;
  ctx.strokeStyle = '#999999';
  ctx.setLineDash([3, 3]);
  ctx.beginPath();
  ctx.moveTo(34, y);
  ctx.lineTo(width - 34, y);
  ctx.stroke();
  ctx.setLineDash([]);
  y += 26;

  receipt.metaRows.forEach((row) => drawPair(row.label, row.value, true));
  y += 12;
  drawPair('CLIENT', receipt.clientName || '-');
  drawPair('PHONE', receipt.clientPhone || '-');
  drawPair('ADDRESS', receipt.clientAddress || '-');

  // Note block
  y += 12;
  ctx.fillStyle = '#111111';
  ctx.fillRect(36, y, 5, 42);
  ctx.fillStyle = 'rgba(0,0,0,0.045)';
  ctx.fillRect(41, y, width - 77, 42);
  ctx.textAlign = 'left';
  ctx.fillStyle = '#333333';
  ctx.font = '600 13px monospace';
  ctx.fillText(receipt.note.slice(0, 48), 54, y + 26);
  y += 68;

  // QR Box (left)
  ctx.fillStyle = '#FFFFFF';
  ctx.fillRect(38, y, 108, 108);
  ctx.strokeStyle = '#111111';
  ctx.lineWidth = 2;
  ctx.strokeRect(38, y, 108, 108);
  ctx.fillStyle = '#111111';
  for (let r = 0; r < 11; r++) {
    for (let c = 0; c < 11; c++) {
      const corner = (r < 3 && c < 3) || (r < 3 && c > 7) || (r > 7 && c < 3);
      if (corner || (r * 7 + c * 13 + receipt.trackingId.length * 3) % 3 === 0) {
        ctx.fillRect(48 + c * 8, y + 10 + r * 8, 7, 7);
      }
    }
  }

  // Tilted Stamp (right)
  ctx.save();
  ctx.translate(345, y + 48);
  ctx.rotate(-0.07);
  ctx.strokeStyle = '#111111';
  ctx.lineWidth = 3;
  ctx.strokeRect(-105, -22, 210, 44);
  ctx.fillStyle = '#111111';
  ctx.font = 'bold 16px monospace';
  ctx.textAlign = 'center';
  ctx.fillText(receipt.stampText, 0, 6);
  ctx.restore();

  ctx.textAlign = 'center';
  ctx.fillStyle = '#666666';
  ctx.font = '600 11px monospace';
  ctx.fillText('SCAN TO TRACK LIVE PROGRESS', 345, y + 92);

  // Barcode
  const by = y + 132;
  let bx = 92;
  ctx.fillStyle = '#111111';
  for (let i = 0; i < 62; i++) {
    const bw = (i * 17 + receipt.trackingId.charCodeAt(i % receipt.trackingId.length)) % 3 === 0 ? 4 : 2;
    const draw = i % 2 === 0 || i % 7 === 0;
    if (draw) ctx.fillRect(bx, by, bw, 46);
    bx += bw + 3;
    if (bx > width - 92) break;
  }

  ctx.font = 'bold 13px monospace';
  ctx.fillStyle = '#222222';
  ctx.fillText(`* ${receipt.trackingId} *`, width / 2, by + 68);
  ctx.font = '600 11px monospace';
  ctx.fillStyle = '#666666';
  ctx.fillText(`THANK YOU FOR BUILDING WITH ${receipt.businessName.toUpperCase()}`, width / 2, by + 90);

  // Trigger download
  const link = document.createElement('a');
  link.download = `${receipt.trackingId}-receipt.png`;
  link.href = canvas.toDataURL('image/png');
  link.click();
}

export function formatBstNow(): string {
  try {
    const d = new Date();
    const datePart = d.toLocaleDateString('en-GB', {
      day: '2-digit',
      month: '2-digit',
      year: 'numeric',
      timeZone: 'Asia/Dhaka',
    });
    const timePart = d.toLocaleTimeString('en-GB', {
      hour: '2-digit',
      minute: '2-digit',
      hour12: false,
      timeZone: 'Asia/Dhaka',
    });
    return `${datePart}, ${timePart} BST`;
  } catch {
    return new Date().toLocaleString();
  }
}
