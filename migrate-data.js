// Script Migrasi Data ke Supabase
// Jalankan di Browser Console: migrateAll()

async function migrateKasMembers() {
  const members = [
    { id: 'm-01', nama: 'Muhammad Alfarizi', nim: '062430801201', unit: 'Pimpinan & BK', jabatan: 'Ketua Umum', phone: '6281271001201', total_kewajiban: 60000, total_dibayar: 60000 },
    { id: 'm-02', nama: 'Salsabila Putri', nim: '062430801204', unit: 'Pimpinan & BK', jabatan: 'Sekretaris Majelis', phone: '6281271001204', total_kewajiban: 60000, total_dibayar: 60000 },
    { id: 'm-03', nama: 'Raka Pratama Wijaya', nim: '062430701118', unit: 'Komisi I', jabatan: 'Ketua Komisi I', phone: '6281368001118', total_kewajiban: 60000, total_dibayar: 45000 },
    { id: 'm-04', nama: 'Nadia Rahmawati', nim: '062530701305', unit: 'Komisi I', jabatan: 'Sekretaris Komisi I', phone: '6281368001305', total_kewajiban: 60000, total_dibayar: 60000 },
    { id: 'm-05', nama: 'Dimas Aditya Saputra', nim: '062430501092', unit: 'Komisi II', jabatan: 'Ketua Komisi II', phone: '6285267001092', total_kewajiban: 60000, total_dibayar: 30000 }
  ];
  
  for (const m of members) {
    const { error } = await supabase.from('kas_members').insert([m]);
    if (error) console.error('❌', m.nama, error.message);
    else console.log('✅', m.nama);
  }
}

async function migrateLegalDocs() {
  const docs = [
    { id: 'doc-1', doc_number: 'TAP MPM NO. 01/SU/MPM-POLSRI/2026', category: 'Konstitusi', title: 'AD/ART KBM Polsri', summary: 'Konstitusi dasar KBM', date_issued: '2026-01-14', status: 'Aktif' },
    { id: 'doc-2', doc_number: 'TAP MPM NO. 02/SU/MPM-POLSRI/2026', category: 'Ketetapan Sidang', title: 'GBHK Ormawa Polsri', summary: 'Arahan strategis kebijakan', date_issued: '2026-01-15', status: 'Aktif' }
  ];
  
  for (const d of docs) {
    const { error } = await supabase.from('legal_documents').insert([d]);
    if (error) console.error('❌', d.title, error.message);
    else console.log('✅', d.title);
  }
}

async function migrateAll() {
  console.log('🚀 Migrasi dimulai...');
  await migrateKasMembers();
  await migrateLegalDocs();
  console.log('✅ Selesai!');
}
