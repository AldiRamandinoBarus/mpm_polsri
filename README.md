# 🏛️ Website MPM Polsri

Portal resmi **Majelis Permusyawaratan Mahasiswa (MPM) Politeknik Negeri Sriwijaya** — Lembaga Legislatif Tertinggi Mahasiswa Polsri.

## 📋 Deskripsi

Website ini merupakan platform transparansi legislasi, pengawasan organisasi kemahasiswaan, dan kanal aspirasi mahasiswa Politeknik Negeri Sriwijaya. Website ini menyediakan akses publik terhadap:

- 🏢 **Struktur Organisasi Bercabang** — Visualisasi hierarki kelembagaan MPM Polsri
- 📚 **Bank Produk Hukum (JDIH)** — Repositori ketetapan, UU KBM, dan regulasi kampus
- 📢 **Kanal Aspirasi & Pelacakan Tiket** — Sistem pelaporan dan tracking aspirasi mahasiswa
- 📅 **Agenda Sidang** — Kalender persidangan dan rapat dengar pendapat umum
- 💰 **Portal Kas** — Transparansi keuangan Biro Keuangan MPM Polsri

## 🚀 Teknologi

- **HTML5** — Struktur markup semantik
- **Tailwind CSS (CDN)** — Framework CSS utility-first
- **Vanilla JavaScript** — Interaktivitas dan routing SPA
- **Lucide Icons (CDN)** — Icon library
- **Google Fonts** — Cinzel, Playfair Display, Inter, Plus Jakarta Sans, JetBrains Mono

## 📂 Struktur Proyek

```
website_mpm/
├── mpm_polsri.html         # File utama website
├── README.md               # Dokumentasi proyek
└── .gitignore             # File git ignore
```

## 🔧 Cara Menjalankan

### Metode 1: Langsung di Browser
1. Buka file `mpm_polsri.html` di browser favorit Anda
2. Website akan berjalan secara lokal tanpa memerlukan server

### Metode 2: Menggunakan Live Server (Rekomendasi)
1. Install ekstensi **Live Server** di VS Code
2. Klik kanan pada `mpm_polsri.html`
3. Pilih "Open with Live Server"
4. Website akan terbuka di `http://localhost:5500`

### Metode 3: Menggunakan Python HTTP Server
```bash
# Python 3
python -m http.server 8000

# Akses di browser: http://localhost:8000/mpm_polsri.html
```

## ✨ Fitur Utama

### 1. 🏛️ Struktur Organisasi Interaktif
- Visualisasi hierarki bercabang dengan SVG connectors
- Mode tampilan responsive (Mobile Tree & Canvas Penuh)
- Detail Tupoksi dan anggota setiap divisi
- Zoom & pan controls untuk navigasi mudah

### 2. 📚 JDIH (Jaringan Dokumentasi dan Informasi Hukum)
- Filter produk hukum berdasarkan kategori
- Pencarian cepat berdasarkan nomor atau judul
- Status regulasi (Aktif/Dicabut)
- Link download dokumen

### 3. 📢 Sistem Aspirasi Terintegrasi
- Form pengiriman aspirasi dengan mode anonim/terbuka
- Generate kode tiket unik otomatis
- Pelacakan status tiket real-time
- Riwayat tiket publik

### 4. 💰 Portal Kas (SPA Route)
- Dashboard keuangan interaktif
- Tracking transaksi masuk/keluar
- Filter berdasarkan periode dan kategori
- Mode admin untuk CRUD transaksi

### 5. 🎨 Design System
- **Brand Colors**: Navy (#0F172A), Crimson (#DC2626), Gold (#F59E0B)
- **Typography**: Cinzel (Brand), Playfair Display (Accent), Inter (Body)
- **Components**: Reusable cards, buttons, forms dengan konsistensi tinggi
- **Responsive**: Mobile-first approach dengan breakpoints optimal

## 🎯 Target Pengguna

- 👨‍🎓 **Mahasiswa Polsri** — Menyampaikan aspirasi dan memantau produk hukum
- 🏛️ **Anggota MPM** — Mengelola konten dan tracking aspirasi
- 👔 **Pimpinan Kampus** — Monitoring kinerja dan transparansi legislasi
- 🌐 **Publik Umum** — Akses informasi kelembagaan dan agenda sidang

## 📱 Browser Support

- ✅ Chrome/Edge (Recommended)
- ✅ Firefox
- ✅ Safari
- ✅ Opera

## 🔐 Keamanan & Privasi

- Mode aspirasi anonim untuk melindungi identitas pelapor
- Data dilindungi oleh Kode Etik Advokasi MPM Polsri
- Tidak ada penyimpanan data sensitif di client-side
- Toast notification menggantikan alert untuk UX lebih baik

## 🛠️ Development

### Struktur Kode
- **Sections**: Hero, Struktur, JDIH, Aspirasi, Agenda, Portal Kas
- **SPA Routing**: Client-side routing untuk navigasi `/kas`
- **State Management**: Vanilla JS dengan LocalStorage untuk persistence
- **Components**: Modular functions untuk reusability

### Konvensi Penamaan
- `handle*()` — Event handlers
- `render*()` — Rendering functions
- `switch*()` — Tab/mode switchers
- `navigate*()` — Routing functions

## 📝 Changelog

### Version 1.0.0 (Desember 2026)
- ✨ Initial release
- 🏢 Struktur organisasi interaktif dengan dual-mode view
- 📚 JDIH dengan filtering dan search
- 📢 Sistem aspirasi dengan pelacakan tiket
- 💰 Portal kas terintegrasi
- 📅 Kalender agenda sidang

## 👥 Tim Pengembang

**MPM Polsri — Periode Legislatif 2026/2027**
- Biro Teknologi Informasi & Komunikasi

## 📄 Lisensi

© 2026 Majelis Permusyawaratan Mahasiswa Politeknik Negeri Sriwijaya.  
Hak cipta dilindungi undang-undang.

## 📞 Kontak

- **Website**: [Website MPM Polsri](#)
- **Email**: mpm@polsri.ac.id
- **Instagram**: @mpm.polsri
- **Lokasi**: Politeknik Negeri Sriwijaya, Palembang, Sumatera Selatan

---

**Transparansi Legislasi, Pengawasan Akuntabel, dan Rumah Aspirasi Mahasiswa Polsri.**
