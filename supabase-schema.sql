-- =====================================================
-- SKEMA DATABASE SUPABASE UNTUK WEBSITE MPM POLSRI
-- Portal Legislatif Mahasiswa Politeknik Negeri Sriwijaya
-- =====================================================
-- Database ini menggantikan localStorage dengan persistent storage
-- untuk fitur: Organisasi, JDIH, Aspirasi, Agenda, Kas, dan Absensi
-- =====================================================

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- =====================================================
-- 1. STRUKTUR ORGANISASI & KEPENGURUSAN
-- =====================================================

-- Tabel master untuk unit/divisi organisasi (Pimpinan, Komisi, Biro)
CREATE TABLE org_units (
  id TEXT PRIMARY KEY,
  parent_id TEXT REFERENCES org_units(id) ON DELETE CASCADE,
  short_label TEXT NOT NULL,
  tier_badge TEXT,
  title TEXT NOT NULL,
  person_name TEXT,
  prodi TEXT,
  description TEXT,
  sort_order INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Tupoksi (Tugas Pokok dan Fungsi) per unit
CREATE TABLE org_tupoksi (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  unit_id TEXT NOT NULL REFERENCES org_units(id) ON DELETE CASCADE,
  tupoksi_text TEXT NOT NULL,
  sort_order INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Sub-bidang per komisi
CREATE TABLE org_sub_fields (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  unit_id TEXT NOT NULL REFERENCES org_units(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  badge TEXT,
  description TEXT,
  sort_order INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Program kerja per komisi
CREATE TABLE org_proker (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  unit_id TEXT NOT NULL REFERENCES org_units(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  description TEXT,
  sort_order INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Daftar anggota/pengurus per unit
CREATE TABLE org_members (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  unit_id TEXT NOT NULL REFERENCES org_units(id) ON DELETE CASCADE,
  role TEXT NOT NULL,
  name TEXT NOT NULL,
  prodi TEXT,
  email TEXT,
  phone TEXT,
  photo_url TEXT,
  sort_order INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- =====================================================
-- 2. BANK PRODUK HUKUM (JDIH KAMPUS)
-- =====================================================

CREATE TABLE legal_documents (
  id TEXT PRIMARY KEY,
  doc_number TEXT UNIQUE NOT NULL,
  category TEXT NOT NULL,
  title TEXT NOT NULL,
  summary TEXT,
  date_issued DATE NOT NULL,
  status TEXT DEFAULT 'Aktif',
  file_url TEXT,
  download_count INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_legal_docs_category ON legal_documents(category);
CREATE INDEX idx_legal_docs_status ON legal_documents(status);
CREATE INDEX idx_legal_docs_date ON legal_documents(date_issued DESC);

-- =====================================================
-- 3. KANAL ASPIRASI & PELACAKAN TIKET
-- =====================================================

CREATE TABLE aspiration_tickets (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  code TEXT UNIQUE NOT NULL,
  is_anonim BOOLEAN DEFAULT FALSE,
  nama TEXT,
  nim TEXT,
  jurusan TEXT NOT NULL,
  kategori TEXT NOT NULL,
  judul TEXT NOT NULL,
  deskripsi TEXT NOT NULL,
  status_step INTEGER DEFAULT 1,
  admin_note TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE ticket_history (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  ticket_id UUID NOT NULL REFERENCES aspiration_tickets(id) ON DELETE CASCADE,
  status_step INTEGER NOT NULL,
  note TEXT,
  updated_by TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_tickets_code ON aspiration_tickets(code);
CREATE INDEX idx_tickets_kategori ON aspiration_tickets(kategori);
CREATE INDEX idx_tickets_status ON aspiration_tickets(status_step);
CREATE INDEX idx_tickets_created ON aspiration_tickets(created_at DESC);

-- =====================================================
-- 4. AGENDA SIDANG & KEGIATAN
-- =====================================================

CREATE TABLE agenda_events (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  title TEXT NOT NULL,
  description TEXT,
  event_date DATE NOT NULL,
  event_time TEXT,
  location TEXT,
  status TEXT DEFAULT 'Terjadwal',
  category TEXT,
  quorum_percentage INTEGER,
  related_doc_id TEXT REFERENCES legal_documents(id),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_agenda_date ON agenda_events(event_date DESC);
CREATE INDEX idx_agenda_status ON agenda_events(status);

-- =====================================================
-- 5. SISTEM KAS BIRO KEUANGAN MPM POLSRI
-- =====================================================

CREATE TABLE kas_members (
  id TEXT PRIMARY KEY,
  nama TEXT NOT NULL,
  nim TEXT UNIQUE NOT NULL,
  unit TEXT NOT NULL,
  jabatan TEXT NOT NULL,
  phone TEXT,
  email TEXT,
  total_kewajiban NUMERIC(10,2) DEFAULT 0,
  total_dibayar NUMERIC(10,2) DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE kas_transactions (
  id TEXT PRIMARY KEY,
  member_id TEXT NOT NULL REFERENCES kas_members(id) ON DELETE CASCADE,
  amount NUMERIC(10,2) NOT NULL,
  payment_method TEXT NOT NULL,
  note TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE kas_settings (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  key TEXT UNIQUE NOT NULL,
  value TEXT NOT NULL,
  description TEXT,
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_kas_transactions_member ON kas_transactions(member_id);
CREATE INDEX idx_kas_transactions_date ON kas_transactions(created_at DESC);

-- =====================================================
-- 6. SISTEM ABSENSI PIKET SEKRETARIAT
-- =====================================================

CREATE TABLE absen_records (
  id TEXT PRIMARY KEY,
  nama TEXT NOT NULL,
  email TEXT NOT NULL,
  komisi TEXT NOT NULL,
  date_iso DATE NOT NULL,
  check_in_time TEXT NOT NULL,
  check_out_time TEXT,
  status TEXT DEFAULT 'SEDANG PIKET',
  lat NUMERIC(10,8),
  lng NUMERIC(11,8),
  logbook TEXT,
  photo_url TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE absen_schedules (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  member_email TEXT NOT NULL,
  member_name TEXT NOT NULL,
  komisi TEXT NOT NULL,
  scheduled_date DATE NOT NULL,
  shift TEXT DEFAULT 'Pagi-Siang',
  is_completed BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_absen_date ON absen_records(date_iso DESC);
CREATE INDEX idx_absen_email ON absen_records(email);
CREATE INDEX idx_schedules_date ON absen_schedules(scheduled_date DESC);

-- =====================================================
-- 7. ROW LEVEL SECURITY (RLS) POLICIES
-- =====================================================

ALTER TABLE aspiration_tickets ENABLE ROW LEVEL SECURITY;
ALTER TABLE kas_members ENABLE ROW LEVEL SECURITY;
ALTER TABLE kas_transactions ENABLE ROW LEVEL SECURITY;
ALTER TABLE absen_records ENABLE ROW LEVEL SECURITY;
ALTER TABLE org_units ENABLE ROW LEVEL SECURITY;
ALTER TABLE legal_documents ENABLE ROW LEVEL SECURITY;
ALTER TABLE agenda_events ENABLE ROW LEVEL SECURITY;

-- Public read policies
CREATE POLICY "Public read org_units" ON org_units FOR SELECT USING (true);
CREATE POLICY "Public read legal_documents" ON legal_documents FOR SELECT USING (true);
CREATE POLICY "Public read agenda_events" ON agenda_events FOR SELECT USING (true);
CREATE POLICY "Public insert tickets" ON aspiration_tickets FOR INSERT WITH CHECK (true);
CREATE POLICY "Public read tickets" ON aspiration_tickets FOR SELECT USING (true);

-- Admin only policies
CREATE POLICY "Admin update tickets" ON aspiration_tickets FOR UPDATE 
  USING (auth.jwt() ->> 'role' = 'admin');

-- Kas policies
CREATE POLICY "Member view own kas" ON kas_members FOR SELECT
  USING (auth.jwt() ->> 'email' = email OR auth.jwt() ->> 'role' = 'admin');

CREATE POLICY "Member view own transactions" ON kas_transactions FOR SELECT
  USING (
    member_id IN (SELECT id FROM kas_members WHERE email = auth.jwt() ->> 'email')
    OR auth.jwt() ->> 'role' = 'admin'
  );

-- Absensi policies
CREATE POLICY "Pengurus insert own absen" ON absen_records FOR INSERT
  WITH CHECK (email = auth.jwt() ->> 'email');

CREATE POLICY "Member view own absen" ON absen_records FOR SELECT
  USING (email = auth.jwt() ->> 'email' OR auth.jwt() ->> 'role' = 'admin');

-- =====================================================
-- 8. FUNCTIONS & TRIGGERS
-- =====================================================

CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_org_units_updated_at BEFORE UPDATE ON org_units
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_org_members_updated_at BEFORE UPDATE ON org_members
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_legal_documents_updated_at BEFORE UPDATE ON legal_documents
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_aspiration_tickets_updated_at BEFORE UPDATE ON aspiration_tickets
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_kas_members_updated_at BEFORE UPDATE ON kas_members
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_absen_records_updated_at BEFORE UPDATE ON absen_records
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Function: Generate kode tiket otomatis
CREATE OR REPLACE FUNCTION generate_ticket_code()
RETURNS TEXT AS $$
DECLARE
  year_part TEXT;
  counter INTEGER;
  new_code TEXT;
BEGIN
  year_part := TO_CHAR(NOW(), 'YYYY');
  SELECT COALESCE(MAX(SUBSTRING(code FROM 10)::INTEGER), 1000) + 1
  INTO counter FROM aspiration_tickets WHERE code LIKE 'MPM-' || year_part || '-%';
  new_code := 'MPM-' || year_part || '-' || LPAD(counter::TEXT, 4, '0');
  RETURN new_code;
END;
$$ LANGUAGE plpgsql;

-- =====================================================
-- 9. INITIAL SETTINGS
-- =====================================================

INSERT INTO kas_settings (key, value, description) VALUES
  ('active_period', 'Desember 2026', 'Periode kas aktif'),
  ('monthly_fee_default', '15000', 'Iuran bulanan default (IDR)'),
  ('wa_template', 'Assalamu''alaikum Wr. Wb.
Halo *[Nama]* ([Komisi]),

Kami dari *Biro Keuangan MPM Polsri* ingin mengingatkan status iuran kas organisasi periode berjalan:
• Total Kewajiban: *[Total Kewajiban]*
• Sudah Dibayar: *[Sudah Dibayar]*
• Sisa Tagihan: *[Sisa Tagihan]*

Pembayaran dapat dilakukan melalui QRIS di Portal Kas resmi MPM Polsri (/kas).
Terima kasih! 🙏', 'Template pesan WhatsApp reminder kas')
ON CONFLICT (key) DO NOTHING;
