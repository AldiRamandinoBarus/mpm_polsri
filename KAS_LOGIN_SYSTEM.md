# Sistem Login Portal Kas MPM Polsri

## 📋 Ringkasan Perubahan

Sistem portal kas telah diperbarui dengan menghapus role switcher (tombol Mode Anggota/Admin) dan menggantinya dengan sistem login yang aman berdasarkan username dan password.

## ✨ Fitur Baru

### 1. **Login Screen**
- Form login dengan username dan password
- Validasi otomatis dari database user
- UI modern dengan instruksi akun demo
- Tombol kembali ke beranda

### 2. **Database User (localStorage)**
- Penyimpanan user di `localStorage` dengan key: `mpm_kas_users_db`
- Session management menggunakan `sessionStorage`
- Struktur data user:
  ```javascript
  {
    id: number,
    username: string,
    password: string,
    role: 'admin' | 'anggota',
    nama: string,
    createdAt: ISO timestamp
  }
  ```

### 3. **Akun Default**
Sistem otomatis membuat 2 akun saat pertama kali diakses:

**Akun Admin:**
- Username: `admin`
- Password: `admin123`
- Role: `admin`
- Akses: Dashboard admin penuh (tabel kas, penagihan WA, dll)

**Akun Anggota:**
- Username: `anggota`
- Password: `anggota123`
- Role: `anggota`
- Akses: View anggota (cek tagihan pribadi, bayar QRIS, history)

### 4. **Session Management**
- Login tersimpan di `sessionStorage` (hilang saat browser ditutup)
- Auto-redirect ke login jika belum login
- Badge role di header menampilkan status login (Admin/Anggota)
- Tombol Logout di header

## 🔧 Fungsi JavaScript Baru

### Authentication Functions
```javascript
initKasUserDatabase()           // Inisialisasi database user
validateKasLogin(user, pass)    // Validasi kredensial
handleKasLogin(event)           // Handler form login
handleKasLogout()               // Handler logout
getKasLoggedUser()              // Ambil data user yang login
checkKasAuthentication()        // Cek status login
showKasMainContent()            // Tampilkan konten setelah login
```

## 🎨 Perubahan UI

### Yang Dihapus:
- ❌ Role Switcher (tombol Mode Anggota / Mode Admin)
- ❌ Pilihan manual untuk ganti role

### Yang Ditambahkan:
- ✅ Login screen dengan form username/password
- ✅ Badge role di header (menampilkan Admin/Anggota)
- ✅ Tombol Logout di header
- ✅ Tampilan akun demo untuk kemudahan testing

## 🔐 Alur Kerja

1. **Akses Portal Kas** (`/kas`)
   - Sistem cek session di `sessionStorage`
   - Jika belum login → tampilkan login screen
   - Jika sudah login → langsung ke konten sesuai role

2. **Login**
   - User input username & password
   - Sistem validasi dengan database di `localStorage`
   - Jika valid → simpan session & redirect ke konten
   - Jika tidak valid → tampilkan error toast

3. **View Konten**
   - Role `admin` → Dashboard admin (tabel, penagihan WA massal)
   - Role `anggota` → View anggota (kartu tagihan, history pribadi)

4. **Logout**
   - Hapus session dari `sessionStorage`
   - Redirect ke login screen
   - Form login di-reset

## 📊 Storage Structure

### localStorage: `mpm_kas_users_db`
```json
[
  {
    "id": 1,
    "username": "admin",
    "password": "admin123",
    "role": "admin",
    "nama": "Administrator Kas",
    "createdAt": "2026-12-23T07:00:00.000Z"
  },
  {
    "id": 2,
    "username": "anggota",
    "password": "anggota123",
    "role": "anggota",
    "nama": "Anggota MPM",
    "createdAt": "2026-12-23T07:00:00.000Z"
  }
]
```

### sessionStorage: `mpm_kas_logged_user`
```json
{
  "id": 1,
  "username": "admin",
  "role": "admin",
  "nama": "Administrator Kas",
  "loginAt": "2026-12-23T07:00:00.000Z"
}
```

## 🚀 Cara Menambah User Baru

Buka browser console dan jalankan:

```javascript
// 1. Ambil database user
const dbKey = 'mpm_kas_users_db';
const users = JSON.parse(localStorage.getItem(dbKey));

// 2. Tambah user baru
users.push({
  id: users.length + 1,
  username: 'username_baru',
  password: 'password_baru',
  role: 'anggota', // atau 'admin'
  nama: 'Nama Lengkap User',
  createdAt: new Date().toISOString()
});

// 3. Simpan kembali
localStorage.setItem(dbKey, JSON.stringify(users));
```

## ⚠️ Catatan Keamanan

**PENTING:** Sistem ini menggunakan `localStorage` untuk demo/development.

Untuk **production**, disarankan:
1. ✅ Gunakan backend API untuk autentikasi (Node.js/PHP/Python)
2. ✅ Hash password dengan bcrypt/argon2
3. ✅ Gunakan JWT atau session cookies untuk token
4. ✅ Implementasi HTTPS wajib
5. ✅ Rate limiting untuk mencegah brute force
6. ✅ 2FA untuk admin

## 🔄 Migrasi ke Backend

Contoh integrasi dengan backend:

```javascript
async function validateKasLogin(username, password) {
  try {
    const response = await fetch('/api/kas/login', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ username, password })
    });
    
    const data = await response.json();
    
    if (data.success) {
      return {
        id: data.user.id,
        username: data.user.username,
        role: data.user.role,
        nama: data.user.nama
      };
    }
    return null;
  } catch (error) {
    console.error('Login error:', error);
    return null;
  }
}
```

## 📝 Testing

1. Buka `index.html` di browser
2. Navigasi ke `/kas` atau klik link Portal Kas
3. Test login dengan akun demo:
   - Admin: `admin` / `admin123`
   - Anggota: `anggota` / `anggota123`
4. Verifikasi:
   - Badge role di header benar
   - View sesuai role (admin → tabel, anggota → kartu)
   - Tombol logout berfungsi
   - Session persist saat refresh page
   - Session hilang saat browser ditutup

## 📞 Support

Jika ada pertanyaan atau issue, silakan hubungi developer.

---

**Updated:** 23 Desember 2026
**Version:** 1.0.0
