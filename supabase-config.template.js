// =====================================================
// KONFIGURASI SUPABASE CLIENT - TEMPLATE
// Copy file ini menjadi: supabase-config.js
// Lalu isi dengan credentials dari Supabase Dashboard
// =====================================================

// GANTI dengan URL dan ANON KEY dari Supabase Dashboard
// Lokasi: Dashboard → Settings → API
const SUPABASE_URL = 'https://your-project-id.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.your-anon-key-here';

// Initialize Supabase client
const supabase = window.supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY);

// =====================================================
// HELPER FUNCTIONS
// =====================================================

// Format error message dari Supabase
function formatSupabaseError(error) {
  if (!error) return 'Unknown error';
  return error.message || error.error_description || JSON.stringify(error);
}

// Logging helper untuk debugging
function logSupabaseAction(action, data, error = null) {
  if (error) {
    console.error(`[Supabase Error] ${action}:`, error);
  } else {
    console.log(`[Supabase Success] ${action}:`, data);
  }
}

// Generate timestamp untuk transaksi
function getTimestampWIB() {
  const now = new Date();
  return now.toLocaleString('id-ID', {
    day: '2-digit',
    month: 'short',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit',
    timeZone: 'Asia/Jakarta',
    timeZoneName: 'short'
  });
}

console.log('[Supabase] Client initialized successfully');
console.log('[Supabase] Project URL:', SUPABASE_URL);

// =====================================================
// CARA SETUP:
// 1. Copy file ini menjadi: supabase-config.js
// 2. Ganti SUPABASE_URL dan SUPABASE_ANON_KEY
// 3. JANGAN commit supabase-config.js ke Git!
// =====================================================
