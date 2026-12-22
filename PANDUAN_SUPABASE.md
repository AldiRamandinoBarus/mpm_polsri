# 🗄️ Panduan Integrasi Database Supabase - Website MPM Polsri

## 📋 Setup Supabase Project

### 1. Buat Project Baru
1. Buka https://supabase.com
2. Login/Register → Klik "New Project"
3. Isi informasi:
   - Name: `mpm-polsri`
   - Database Password: (simpan aman!)
   - Region: Singapore (terdekat Indonesia)
4. Tunggu 2-3 menit hingga ready

### 2. Dapatkan Credentials
1. Buka Settings → API
2. Copy:
   - Project URL: `https://xxxxx.supabase.co`
   - anon public key: `eyJhbGci...`

---

## 📊 Deploy Database Schema

### Via SQL Editor:
1. Buka SQL Editor di Supabase Dashboard
2. Copy seluruh isi file `supabase-schema.sql`
3. Paste dan klik "Run"
4. Verifikasi tabel terbuat di Table Editor

### Tabel yang Dibuat:
- ✅ org_units, org_members, org_tupoksi, org_sub_fields, org_proker
- ✅ legal_documents
- ✅ aspiration_tickets, ticket_history
- ✅ agenda_events
- ✅ kas_members, kas_transactions, kas_settings
- ✅ absen_records, absen_schedules

---

## ⚙️ Konfigurasi Website

### 1. Edit `supabase-config.js`:
```javascript
const SUPABASE_URL = 'https://your-project.supabase.co';
const SUPABASE_ANON_KEY = 'your-anon-key-here';
```

### 2. Tambahkan di `index.html` sebelum `</head>`:
```html
<!-- Supabase Client -->
<script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2"></script>
<script src="supabase-config.js"></script>
<script src="supabase-api.js"></script>
```

---

## 🔄 Replace localStorage dengan Supabase

### Contoh: Aspirasi Tickets

**BEFORE:**
```javascript
function saveNewTicket(ticket) {
  const stored = JSON.parse(localStorage.getItem('mpm_polsri_tickets') || '[]');
  stored.unshift(ticket);
  localStorage.setItem('mpm_polsri_tickets', JSON.stringify(stored));
}
```

**AFTER:**
```javascript
async function saveNewTicket(ticketData) {
  const result = await submitAspiration(ticketData);
  if (result.success) {
    showToast('Berhasil', `Tiket ${result.code} dibuat!`, 'success');
    return result.code;
  } else {
    showToast('Gagal', result.error, 'error');
    return null;
  }
}
```

---

## 🧪 Testing API

Jalankan di Browser Console:

```javascript
// Test 1: Fetch tickets
fetchAllTickets().then(tickets => {
  console.log('Total:', tickets.length);
  console.table(tickets);
});

// Test 2: Submit aspirasi
submitAspiration({
  isAnonim: false,
  nama: 'Test User',
  nim: '062430801999',
  jurusan: 'Teknik Komputer',
  kategori: 'Fasilitas Kampus',
  judul: 'Test Aspirasi',
  deskripsi: 'Test deskripsi'
}).then(console.log);

// Test 3: Fetch kas members
fetchKasMembers().then(members => {
  console.table(members);
});
```

---

## 🔒 Security (Row Level Security)

Database sudah dilengkapi RLS:
- ✅ Public: submit aspirasi, read produk hukum
- ✅ Member: view data sendiri (kas, absen)
- ✅ Admin: full CRUD semua data

---

## 📚 API Functions Available

### Aspirasi:
- `submitAspiration(ticketData)` - Submit tiket baru
- `fetchTicketByCode(code)` - Track tiket
- `fetchAllTickets(limit)` - Ambil semua tiket
- `updateTicketStatus(id, step, note)` - Update status (admin)

### Kas:
- `fetchKasMembers()` - Ambil data anggota
- `fetchKasTransactions()` - Riwayat transaksi
- `recordKasPayment(memberId, amount, method, note)` - Catat pembayaran
- `fetchKasSettings()` - Ambil pengaturan

### Absensi:
- `submitCheckIn(absenData)` - Check-in piket
- `submitCheckOut(recordId, time, logbook)` - Check-out
- `fetchAbsenRecords(limit)` - Riwayat absen
- `fetchActiveCheckIn(email)` - Cek piket aktif

### Legal Docs:
- `fetchLegalDocuments()` - Ambil produk hukum

---

## 🚀 Deployment Checklist

- [ ] Supabase project created
- [ ] Schema deployed via SQL Editor
- [ ] Credentials configured in `supabase-config.js`
- [ ] Script tags added to `index.html`
- [ ] API functions tested in console
- [ ] localStorage replaced with Supabase calls
- [ ] Error handling implemented
- [ ] Loading states added to UI

---

## 🐛 Troubleshooting

**"Invalid API Key"**
→ Periksa SUPABASE_ANON_KEY di config file

**"RLS policy violation"**
→ Cek policies di Supabase Dashboard → Authentication

**"Failed to fetch"**
→ Verifikasi internet & project masih aktif

---

## 📞 Resources

- Supabase Docs: https://supabase.com/docs
- JS Client: https://supabase.com/docs/reference/javascript
- RLS Guide: https://supabase.com/docs/guides/auth/row-level-security
