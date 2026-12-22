// =====================================================
// SUPABASE API LAYER - MPM POLSRI (Part 1/2)
// Fungsi-fungsi untuk interaksi dengan database Supabase
// =====================================================

// =====================================================
// 1. PRODUK HUKUM (JDIH)
// =====================================================

async function fetchLegalDocuments() {
  try {
    const { data, error } = await supabase
      .from('legal_documents')
      .select('*')
      .order('date_issued', { ascending: false });
    
    if (error) throw error;
    return data || [];
  } catch (error) {
    console.error('Error fetching legal documents:', error);
    return [];
  }
}

// =====================================================
// 2. ASPIRASI & TIKET
// =====================================================

async function submitAspiration(ticketData) {
  try {
    // Generate kode tiket otomatis
    const { data: codeData, error: codeError } = await supabase.rpc('generate_ticket_code');
    if (codeError) throw codeError;
    
    const code = codeData;
    
    // Insert tiket baru
    const { data, error } = await supabase
      .from('aspiration_tickets')
      .insert([{
        code: code,
        is_anonim: ticketData.isAnonim,
        nama: ticketData.nama,
        nim: ticketData.nim,
        jurusan: ticketData.jurusan,
        kategori: ticketData.kategori,
        judul: ticketData.judul,
        deskripsi: ticketData.deskripsi,
        status_step: 1
      }])
      .select()
      .single();
    
    if (error) throw error;
    
    // Insert history
    await supabase
      .from('ticket_history')
      .insert([{
        ticket_id: data.id,
        status_step: 1,
        note: 'Tiket aspirasi diterima oleh sistem'
      }]);
    
    return { success: true, code: code, ticket: data };
  } catch (error) {
    console.error('Error submitting aspiration:', error);
    return { success: false, error: formatSupabaseError(error) };
  }
}

async function fetchTicketByCode(code) {
  try {
    const { data, error } = await supabase
      .from('aspiration_tickets')
      .select('*')
      .eq('code', code.toUpperCase())
      .single();
    
    if (error) throw error;
    return { success: true, ticket: data };
  } catch (error) {
    console.error('Error fetching ticket:', error);
    return { success: false, error: formatSupabaseError(error) };
  }
}

async function fetchAllTickets(limit = 50) {
  try {
    const { data, error } = await supabase
      .from('aspiration_tickets')
      .select('*')
      .order('created_at', { ascending: false })
      .limit(limit);
    
    if (error) throw error;
    return data || [];
  } catch (error) {
    console.error('Error fetching tickets:', error);
    return [];
  }
}

async function updateTicketStatus(ticketId, statusStep, adminNote = '') {
  try {
    const { data, error } = await supabase
      .from('aspiration_tickets')
      .update({
        status_step: statusStep,
        admin_note: adminNote
      })
      .eq('id', ticketId)
      .select()
      .single();
    
    if (error) throw error;
    
    // Insert history
    await supabase
      .from('ticket_history')
      .insert([{
        ticket_id: ticketId,
        status_step: statusStep,
        note: adminNote,
        updated_by: 'Admin'
      }]);
    
    return { success: true, ticket: data };
  } catch (error) {
    console.error('Error updating ticket:', error);
    return { success: false, error: formatSupabaseError(error) };
  }
}

// =====================================================
// 3. SISTEM KAS
// =====================================================

async function fetchKasMembers() {
  try {
    const { data, error } = await supabase
      .from('kas_members')
      .select('*')
      .order('unit', { ascending: true });
    
    if (error) throw error;
    return data || [];
  } catch (error) {
    console.error('Error fetching kas members:', error);
    return [];
  }
}

async function fetchKasTransactions() {
  try {
    const { data, error } = await supabase
      .from('kas_transactions')
      .select('*')
      .order('created_at', { ascending: false });
    
    if (error) throw error;
    return data || [];
  } catch (error) {
    console.error('Error fetching kas transactions:', error);
    return [];
  }
}

async function recordKasPayment(memberId, amount, method, note = '') {
  try {
    const timestamp = Date.now();
    const txId = `TX-${new Date().toISOString().slice(0, 10).replace(/-/g, '')}-${timestamp.toString().slice(-6)}`;
    
    const { data: txData, error: txError } = await supabase
      .from('kas_transactions')
      .insert([{
        id: txId,
        member_id: memberId,
        amount: amount,
        payment_method: method,
        note: note
      }])
      .select()
      .single();
    
    if (txError) throw txError;
    
    const { data: member, error: memberError } = await supabase
      .from('kas_members')
      .select('total_dibayar')
      .eq('id', memberId)
      .single();
    
    if (memberError) throw memberError;
    
    const newTotal = (member.total_dibayar || 0) + amount;
    
    const { error: updateError } = await supabase
      .from('kas_members')
      .update({ total_dibayar: newTotal })
      .eq('id', memberId);
    
    if (updateError) throw updateError;
    
    return { success: true, transaction: txData };
  } catch (error) {
    console.error('Error recording kas payment:', error);
    return { success: false, error: formatSupabaseError(error) };
  }
}

async function fetchKasSettings() {
  try {
    const { data, error } = await supabase
      .from('kas_settings')
      .select('*');
    
    if (error) throw error;
    
    const settings = {};
    data.forEach(row => {
      settings[row.key] = row.value;
    });
    
    return settings;
  } catch (error) {
    console.error('Error fetching kas settings:', error);
    return { active_period: 'Desember 2026', monthly_fee_default: '15000' };
  }
}

// =====================================================
// 4. ABSENSI PIKET
// =====================================================

async function submitCheckIn(absenData) {
  try {
    const recordId = `PKT-${new Date().getFullYear()}-${Date.now().toString().slice(-6)}`;
    
    const { data, error } = await supabase
      .from('absen_records')
      .insert([{
        id: recordId,
        nama: absenData.nama,
        email: absenData.email,
        komisi: absenData.komisi,
        date_iso: absenData.dateIso,
        check_in_time: absenData.checkInTime,
        status: 'SEDANG PIKET',
        lat: absenData.lat,
        lng: absenData.lng,
        logbook: absenData.logbook,
        photo_url: absenData.photoUrl
      }])
      .select()
      .single();
    
    if (error) throw error;
    return { success: true, record: data };
  } catch (error) {
    console.error('Error submitting check-in:', error);
    return { success: false, error: formatSupabaseError(error) };
  }
}

async function submitCheckOut(recordId, checkOutTime, logbook) {
  try {
    const { data, error } = await supabase
      .from('absen_records')
      .update({
        check_out_time: checkOutTime,
        status: 'SELESAI',
        logbook: logbook
      })
      .eq('id', recordId)
      .select()
      .single();
    
    if (error) throw error;
    return { success: true, record: data };
  } catch (error) {
    console.error('Error submitting check-out:', error);
    return { success: false, error: formatSupabaseError(error) };
  }
}

async function fetchAbsenRecords(limit = 50) {
  try {
    const { data, error } = await supabase
      .from('absen_records')
      .select('*')
      .order('date_iso', { ascending: false })
      .limit(limit);
    
    if (error) throw error;
    return data || [];
  } catch (error) {
    console.error('Error fetching absen records:', error);
    return [];
  }
}

async function fetchActiveCheckIn(email) {
  try {
    const { data, error } = await supabase
      .from('absen_records')
      .select('*')
      .eq('email', email)
      .eq('status', 'SEDANG PIKET')
      .single();
    
    if (error && error.code !== 'PGRST116') throw error;
    return data || null;
  } catch (error) {
    console.error('Error fetching active check-in:', error);
    return null;
  }
}

console.log('[Supabase API] Functions loaded successfully');

// =====================================================
// HELPER FUNCTION (fallback jika config belum load)
// =====================================================

if (typeof formatSupabaseError === 'undefined') {
  function formatSupabaseError(error) {
    if (!error) return 'Unknown error';
    return error.message || error.error_description || JSON.stringify(error);
  }
}

