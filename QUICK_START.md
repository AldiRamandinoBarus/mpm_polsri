# 🚀 Quick Start - Supabase Integration

## Setup dalam 5 Menit

### 1️⃣ Buat Supabase Project
```
1. Buka https://supabase.com
2. New Project → Name: mpm-polsri
3. Tunggu 2-3 menit
```

### 2️⃣ Deploy Database
```
1. SQL Editor → New Query
2. Copy paste isi file: supabase-schema.sql
3. Run → Tunggu success
```

### 3️⃣ Konfigurasi Credentials
```javascript
// Edit file: supabase-config.js
const SUPABASE_URL = 'https://xxxxx.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGci...';
// Ambil dari Settings → API
```

### 4️⃣ Include ke Website
```html
<!-- Tambahkan di index.html sebelum </head> -->
<script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2"></script>
<script src="supabase-config.js"></script>
<script src="supabase-api.js"></script>
```

### 5️⃣ Migrasi Data Demo (Optional)
```javascript
// Di Browser Console:
// 1. Load file migrate-data.js
// 2. Jalankan: migrateAll()
```

## 📂 File Structure

```
website_mpm/
├── index.html                  # Website utama
├── supabase-schema.sql         # Database schema (deploy ke Supabase)
├── supabase-config.js          # Credentials (JANGAN COMMIT!)
├── supabase-api.js             # API functions
├── migrate-data.js             # Script migrasi data
├── PANDUAN_SUPABASE.md         # Dokumentasi lengkap
└── .gitignore                  # Sudah include supabase-config.js
```

## 🧪 Testing

```javascript
// Test di Browser Console
fetchAllTickets().then(console.table);
fetchKasMembers().then(console.table);
fetchLegalDocuments().then(console.table);
```

## 📚 Dokumentasi Lengkap

Lihat file `PANDUAN_SUPABASE.md` untuk:
- Penjelasan detail setiap tabel
- Contoh API calls
- Troubleshooting
- Security policies

## ⚠️ PENTING

**JANGAN** commit file `supabase-config.js` ke Git public!
File sudah ditambahkan ke `.gitignore`.
