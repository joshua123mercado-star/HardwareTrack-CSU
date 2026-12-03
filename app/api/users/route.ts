/**
 * app/api/users/route.ts
 * GET  → returns all users (staff + owner list for auth)
 * POST → upserts a user
 */
import { NextResponse } from 'next/server';
import { getSupabaseAdmin } from '@/lib/supabase';
import { User } from '@/lib/types';

function toRow(u: User) {
  return {
    id: u.id,
    name: u.name.trim(),
    username: u.username.trim(),
    email: u.email.trim().toLowerCase(),
    password: u.password ?? null,
    role: u.role,
    status: u.status ?? 'active',
    created_at: u.createdAt || new Date().toISOString(),
  };
}

function fromRow(row: Record<string, unknown>): User {
  return {
    id: row.id as string,
    name: row.name as string,
    username: row.username as string,
    email: row.email as string,
    password: (row.password as string) ?? undefined,
    role: row.role as User['role'],
    status: row.status as User['status'],
    createdAt: row.created_at as string,
  };
}

export async function GET() {
  try {
    const admin = getSupabaseAdmin();
    const { data, error } = await admin
      .from('hw_users')
      .select('*')
      .order('created_at', { ascending: true });

    if (error) throw error;
    return NextResponse.json((data ?? []).map(fromRow));
  } catch (err) {
    console.error('[GET /api/users]', err);
    return NextResponse.json({ error: 'Failed to fetch users' }, { status: 500 });
  }
}

export async function POST(req: Request) {
  try {
    const body = (await req.json()) as Partial<User>;
    if (!body.id || !body.name?.trim() || !body.username?.trim() || !body.email?.trim()) {
      return NextResponse.json({ error: 'Missing required user fields (id, name, username, email)' }, { status: 400 });
    }
    if (body.role !== 'owner' && body.role !== 'staff') {
      return NextResponse.json({ error: 'Invalid role' }, { status: 400 });
    }

    const admin = getSupabaseAdmin();
    const { error } = await admin
      .from('hw_users')
      .upsert(toRow(body as User), { onConflict: 'id' });

    if (error) {
      if (error.code === '23505') {
        return NextResponse.json({ error: 'Username already exists', code: error.code }, { status: 409 });
      }
      throw error;
    }
    return NextResponse.json({ success: true });
  } catch (err) {
    console.error('[POST /api/users]', err);
    return NextResponse.json({ error: 'Failed to save user' }, { status: 500 });
  }
}
