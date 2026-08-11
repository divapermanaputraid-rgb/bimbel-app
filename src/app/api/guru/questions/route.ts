import { NextResponse } from 'next/server';
import { createClient } from '@/lib/supabase/server';

export async function GET(request: Request) {
  const supabase = await createClient();
  const { data: { user } } = await supabase.auth.getUser();
  if (!user) return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });

  const { data: profile } = await supabase
    .from('users')
    .select('role')
    .eq('id', user.id)
    .single();
  if (profile?.role !== 'guru') {
    return NextResponse.json({ error: 'Forbidden' }, { status: 403 });
  }

  const { searchParams } = new URL(request.url);
  const material_id = searchParams.get('material_id');
  if (!material_id) {
    return NextResponse.json({ error: 'material_id required' }, { status: 400 });
  }

  const { data, error } = await supabase
    .from('questions')
    .select('id, material_id, question, options, answer_key, explanation, difficulty, created_at, updated_at')
    .eq('material_id', material_id)
    .order('difficulty', { ascending: true });

  if (error) return NextResponse.json({ error: error.message }, { status: 500 });

  return NextResponse.json({ data: data ?? [], total: data?.length ?? 0 });
}
