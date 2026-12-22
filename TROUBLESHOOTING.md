# 🐛 Troubleshooting Supabase Integration

## ✅ Checklist
- [ ] Supabase project created
- [ ] supabase-schema.sql deployed via SQL Editor
- [ ] supabase-config.js configured with valid credentials
- [ ] Files loaded in correct order

---

## Common Errors

### 1. "supabase is not defined"
**Penyebab:** Library belum load atau load order salah

**Solusi:**
```html
<!-- Urutan harus seperti ini -->
<script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2"></script>
<script src="supabase-config.js"></script>
<script src="supabase-api.js"></script>
```

### 2. "Invalid API key"
**Penyebab:** Credentials salah

**Solusi:**
- Cek Dashboard → Settings → API
- Copy ulang Project URL dan anon public key
- Pastikan tidak ada spasi/typo

### 3. "relation does not exist"
**Penyebab:** Database schema belum di-deploy

**Solusi:**
- SQL Editor → Paste supabase-schema.sql → Run
- Verifikasi 11 tabel ada di Table Editor

### 4. "RLS policy violation"
**Penyebab:** Row Level Security block

**Solusi:**
Schema sudah include policies. Jika masih error:
```sql
-- Allow public insert aspirasi
CREATE POLICY "Public insert tickets" 
ON aspiration_tickets FOR INSERT WITH CHECK (true);
```

### 5. Data kosong
**Penyebab:** Belum ada data

**Solusi:**
- Buka Browser Console
- Load migrate-data.js
- Jalankan: `migrateAll()`

### 6. Function returns undefined
**Penyebab:** Async not awaited

**Solusi:**
```javascript
// ❌ SALAH
const tickets = fetchAllTickets();

// ✅ BENAR
const tickets = await fetchAllTickets();
```

---

## Testing Commands

```javascript
// Test connection
const { data, error } = await supabase.from('legal_documents').select('count');
console.log('Connected:', !error);

// Test fetch
const tickets = await fetchAllTickets();
console.log('Tickets:', tickets);

// Check if loaded
console.log('Supabase:', typeof supabase);
console.log('Functions:', typeof fetchAllTickets);
```

---

## Debug Steps
1. F12 → Console → Lihat error messages
2. F12 → Network → Cek request ke supabase.co
3. Verifikasi credentials di supabase-config.js
4. Test dengan test-supabase.html

---

**Gunakan test-supabase.html untuk testing otomatis!**
