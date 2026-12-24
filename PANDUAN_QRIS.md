# 💳 Panduan Integrasi QRIS dengan DANA

## 🎯 3 Opsi Integrasi QRIS

### **Opsi 1: QRIS Statis (Termudah - Recommended untuk Demo)**

**Cara Kerja:**
- Generate 1 QRIS dari DANA Business app
- Display sebagai image di website
- User scan & bayar manual
- Admin konfirmasi manual

**Langkah:**
1. Download DANA Business app
2. Daftar akun bisnis "MPM Polsri"
3. Generate QRIS Statis
4. Download image QRIS
5. Upload ke folder `assets/qris-mpm-polsri.png`
6. Ganti SVG di modal dengan:
```html
<img src="assets/qris-mpm-polsri.png" alt="QRIS MPM" class="w-40 h-40" />
```

**Kelebihan:**
- ✅ Gratis
- ✅ Setup 1 hari
- ✅ Tidak perlu backend
- ✅ Support semua e-wallet via QRIS

**Kekurangan:**
- ❌ Harus konfirmasi manual
- ❌ Tidak otomatis

---

### **Opsi 2: DANA API (Otomatis)**

**Cara Kerja:**
- Integrasi API DANA
- QRIS dinamis per transaksi
- Webhook auto-notifikasi
- Database auto-update

**Butuh:**
- Backend server (Node.js/PHP)
- Domain & hosting
- API credentials dari DANA

**Fee:** 1-2% per transaksi

---

### **Opsi 3: Midtrans/Xendit (Best for Production)**

**Cara Kerja:**
- API payment gateway
- Support QRIS + e-wallet + VA + CC
- Dashboard analytics
- Testing sandbox

**Setup:**
```javascript
// Frontend
window.snap.pay(token, {
  onSuccess: (result) => {
    // Update database
  }
});
```

**Kelebihan:**
- ✅ Support banyak payment method
- ✅ Documentation lengkap
- ✅ Dashboard bagus
- ✅ Setup lebih mudah dari DANA API

**Fee:** 2% + Rp 2.000 per transaksi

---

## 📊 Perbandingan

| | QRIS Statis | DANA API | Midtrans |
|---|---|---|---|
| **Setup** | Mudah | Sulit | Mudah |
| **Biaya** | Gratis | 1-2% | 2% |
| **Otomatis** | Manual | Auto | Auto |
| **Backend** | Tidak | Perlu | Perlu |
| **Waktu** | 1 hari | 1-2 minggu | 3-5 hari |

---

## 🎯 Rekomendasi

**Untuk Demo/Testing Sekarang:**
👉 **QRIS Statis** - Paling cepat & mudah

**Untuk Production Nanti:**
👉 **Midtrans** - Support lengkap, API mudah

---

## 📝 Quick Start: QRIS Statis

1. **Generate QRIS:**
   - Download DANA Business app
   - Menu QRIS → Generate Statis
   - Download image

2. **Buat Folder:**
   ```bash
   mkdir "d:\1_project aldi\progres\website_mpm\assets"
   ```

3. **Copy QRIS:**
   - Simpan image ke `assets/qris-mpm-polsri.png`

4. **Update HTML:**
   - Cari baris ~2009 di index.html
   - Ganti `<svg>...</svg>` dengan:
   ```html
   <img src="assets/qris-mpm-polsri.png" 
        alt="QRIS MPM Polsri"
        class="w-40 h-40 sm:w-44 sm:h-44" />
   ```

5. **Test:**
   - Buka modal pembayaran
   - Scan QRIS dengan DANA
   - Admin konfirmasi manual

---

## 📞 Kontak

**DANA for Business:**
- https://merchant.dana.id
- WA: 0811-1110-800

**Midtrans:**
- https://midtrans.com
- Telp: (021) 2922-0918

---

**Mau dibuatkan kode update untuk pakai QRIS image asli?**
