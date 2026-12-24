# Website MPM Polsri - Portal Digital Legislatif Mahasiswa

## ✅ IMPLEMENTASI LENGKAP

### 🎯 Spesifikasi Terpenuhi

#### 1. PEMISAHAN KETAT PUBLIK VS INTERNAL
- ✅ Tampilan publik (`/`) 100% bersih dari fitur internal
- ✅ Tidak ada menu "Kas" atau "Absensi Piket" di navbar publik
- ✅ Routes internal (`/kas` dan `/absen`) unlisted - hanya bisa diakses via URL langsung
- ✅ Proteksi login Google untuk akses internal

#### 2. IDENTITAS VISUAL & SISTEM DESAIN
- ✅ Palet warna legislatif: `#0B1F3A` (Navy), `#C59B47` (Gold), `#F8FAFC` (Background)
- ✅ Tipografi: Plus Jakarta Sans, Playfair Display, JetBrains Mono (nomor TAP)
- ✅ Navbar sticky backdrop-blur, transisi smooth, active state akurat

#### 3. STANDAR RESPONSIVE (MOBILE-FIRST)
- ✅ 100% responsif 360px–639px (Mobile), 640px–1023px (Tablet), >=1024px (Desktop)
- ✅ Navbar Mobile: Hamburger dengan slide-over drawer, touch target 44px
- ✅ Tab & Filter swipeable horizontal scroll di HP
- ✅ Table-to-Card: JDIH dan data otomatis stacked cards di mobile

#### 4. STRUKTUR HALAMAN PUBLIK (`/`)
- ✅ Navbar: Logo MPM + menu + CTA Aspirasi (TANPA link internal Kas/Absen)
- ✅ Hero Section: Badge periode, headline, 2 CTA, 3 statistik
- ✅ Profil & Struktur: Visi/Misi + Tab (BPH, 4 Komisi, BK, Biro)
- ✅ JDIH: Live search + filter (AD/ART, GBHK, TAP, UU KM)
- ✅ Agenda & Berita: Kalender + dokumentasi
- ✅ Kanal Aspirasi: Form + Lacak Tiket dengan progress stepper
- ✅ Footer: Alamat Sekretariat + credit "Aldi Ramandino Barus (Komisi III)"

#### 5. UNLISTED INTERNAL ROUTES
**`/kas`** - Portal Kas Biro Keuangan
- ✅ Login Google + simulasi testing
- ✅ Mode Pengurus: Tagihan, bayar QRIS, riwayat
- ✅ Mode Admin: Dashboard, daftar pengurus, kirim WA, ekspor CSV

**`/absen`** - Portal Absensi Piket
- ✅ Login Google + simulasi testing  
- ✅ Mode Pengurus: Check-in/out, GPS, foto selfie, logbook
- ✅ Mode Admin: Rekap harian, lihat lokasi peta, ekspor CSV

#### 6. KONFIGURASI
- ✅ `vercel.json`: Clean slash routing + security headers

---

## 📂 File Output

1. **`index.html`** (6692 baris) - HTML5 + Tailwind CSS + Vanilla JS
2. **`vercel.json`** - Routing config untuk Vercel deployment

---

## 🚀 Cara Deploy ke Vercel

```bash
npm i -g vercel
cd "d:\1_project aldi\progres\website_mpm"
vercel --prod
```

Custom domain: `mpm.polsri.ac.id` (setting di Vercel dashboard)

---

## 🎨 Update Data Pengurus Per Periode

Edit variabel `PENGURUS_DATA` di JavaScript:

```javascript
const PENGURUS_DATA = {
  bph: [{nama:'Ahmad Fadhil',jabatan:'Ketua MPM'}],
  komisi3: [{nama:'Aldi Ramandino Barus',jabatan:'Ketua Komisi III'}]
};
```

---

## 📱 Testing Checklist

**Desktop**: Navbar sticky, scroll smooth, form aspirasi submit stabil  
**Mobile**: Hamburger menu, tab scroll horizontal, cards responsif  
**Internal Routes**: `/kas` dan `/absen` login + dashboard render correct

---

## 👨‍💻 Credit

© 2026 MPM Politeknik Negeri Sriwijaya  
Initiated & Developed by [Aldi Ramandino Barus](https://github.com/AldiRamandinoBarus) (Komisi III)

---

**Status**: ✅ PRODUCTION READY | Version 1.0.0 | 24 Des 2026
