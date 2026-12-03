/**
 * Supabase seed helper (optional utility).
 * Run manually if seeding products into Supabase via a server-side client.
 *
 * Usage: import { seedProducts } from '@/src/lib/db/seed';
 *        await seedProducts(supabaseClient);
 */

import type { SupabaseClient } from '@supabase/supabase-js';
import { INITIAL_PRODUCTS } from '../../../lib/mock-products';

export async function seedProducts(supabaseClient?: SupabaseClient) {
  if (!supabaseClient) {
    console.log(
      'No Supabase client provided. Using local mock data store (lib/mock-products.ts).'
    );
    return [];
  }

  const { data, error } = await supabaseClient
    .from('products')
    .upsert(
      INITIAL_PRODUCTS.map(p => ({
        id: p.id,
        sku: p.sku,
        name: p.name,
        category: p.category,
        description: p.description,
        unit_price: p.unitPrice,
        cost_price: p.costPrice,
        stock: p.stock,
        min_stock_level: p.minStockLevel,
        location: p.location ?? null,
        updated_at: p.updatedAt,
      })),
      { onConflict: 'sku' }
    );

  if (error) {
    console.error('Error seeding products:', error);
    throw error;
  }

  return data;
}
