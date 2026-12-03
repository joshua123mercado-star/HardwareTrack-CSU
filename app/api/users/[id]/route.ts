/**
 * app/api/users/[id]/route.ts
 * PATCH → partial update (status toggle, password reset, etc.)
 */
import { NextResponse } from 'next/server';
import { getSupabaseAdmin } from '@/lib/supabase';
import { User } from '@/lib/types';

export async function PATCH(
  req: Request,
  { params }: { params: Promise<{ id: string }> }
) {
  try {
    const { id } = await params;
    if (!id?.trim()) {
      return NextResponse.json({ error: 'User ID is required' }, { status: 400 });
    }

    const body: Partial<User> = await req.json();

    // Map camelCase → snake_case selectively
    const patch: Record<string, unknown> = {};
    if (body.name !== undefined)     patch.name = body.name.trim();
    if (body.email !== undefined)    patch.email = body.email.trim().toLowerCase();
    if (body.username !== undefined) patch.username = body.username.trim();
    if (body.password !== undefined) patch.password = body.password;
    if (body.role !== undefined) {
      if (body.role !== 'owner' && body.role !== 'staff') {
        return NextResponse.json({ error: 'Invalid role' }, { status: 400 });
      }
      patch.role = body.role;
    }
    if (body.status !== undefined) {
      if (body.status !== 'active' && body.status !== 'inactive') {
        return NextResponse.json({ error: 'Invalid status' }, { status: 400 });
      }
      patch.status = body.status;
    }

    if (Object.keys(patch).length === 0) {
      return NextResponse.json({ error: 'No fields to update' }, { status: 400 });
    }

    const admin = getSupabaseAdmin();
    const { error } = await admin.from('hw_users').update(patch).eq('id', id);
    if (error) throw error;
    return NextResponse.json({ success: true });
  } catch (err) {
    console.error('[PATCH /api/users/[id]]', err);
    return NextResponse.json({ error: 'Failed to update user' }, { status: 500 });
  }
}
