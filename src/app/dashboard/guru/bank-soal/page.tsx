
import { redirect } from 'next/navigation';
import { createClient } from '@/lib/supabase/server';
import BankSoalClient from './bank-soal-client';

export default async function BankSoalPage() {
  const supabase = await createClient();
  const { data: { user } } = await supabase.auth.getUser();
  if (!user) redirect('/login');

  const { data: profile } = await supabase
    .from('users').select('role').eq('id', user.id).single();
  if (profile?.role !== 'guru') redirect('/dashboard/siswa');

  const { data: subjects } = await supabase
    .from('subjects')
    .select('id, nama, kelas, icon')
    .order('kelas', { ascending: true })
    .order('urutan', { ascending: true });

  return <BankSoalClient subjects={subjects ?? []} />;
}
