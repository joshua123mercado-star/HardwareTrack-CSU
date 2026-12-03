-- Migration / Seed Script for HardWareTrack Products
-- Populates the 15 initial hardware items across Electrical, Plumbing, Tools, Fasteners & Hardware, and Safety & Security categories.

INSERT INTO public.products (id, sku, name, category, description, unit_price, cost_price, stock, min_stock_level, location, updated_at)
VALUES
  -- ELECTRICAL
  ('prod-001', 'ELEC-WIR-35MM', 'THHN Building Wire 3.5mm² (150m Roll)', 'Electrical', 'Flame-retardant, high-heat resistant copper wire designed for residential and commercial conduit wiring.', 2884.95, 2019.47, 15, 5, 'Aisle 2 - Shelf A', NOW()),
  ('prod-002', 'ELEC-SWT-2G', '2-Gang Flush Wall Switch with Plate (16A, 250V)', 'Electrical', 'Standard dual-toggle wall switch for controlling separate lighting circuits from a single wall outlet box.', 288.50, 141.04, 40, 10, 'Aisle 2 - Shelf C', NOW()),
  ('prod-003', 'ELEC-LED-12W', 'LED Ceiling Downlight 12W (Daylight White)', 'Electrical', 'Energy-efficient recessed LED panel lamp featuring an integrated aluminum heat sink for indoor residential lighting.', 448.13, 243.62, 25, 8, 'Aisle 2 - Shelf B', NOW()),

  -- PLUMBING
  ('prod-004', 'PLUM-PEX-050', 'PEX-A Flexible Water Pipe 1/2 in. (100 ft. Coil)', 'Plumbing', 'Cross-linked polyethylene tubing engineered for hot and cold potable water distribution systems.', 2468.24, 1410.42, 12, 4, 'Aisle 4 - Rack 1', NOW()),
  ('prod-005', 'PLUM-VAL-050', 'PVC Ball Valve 1/2 in. Threaded', 'Plumbing', 'Corrosion-resistant PVC shut-off valve with an easy-turn lever handle for agricultural and residential water lines.', 176.30, 76.93, 50, 15, 'Aisle 4 - Shelf B', NOW()),
  ('prod-006', 'PLUM-HOS-16IN', 'Stainless Steel Flex Hose Connector 1/2 in. x 1/2 in. (16 in.)', 'Plumbing', 'High-pressure braided stainless steel supply line for connecting water shut-off valves to faucets or toilets.', 336.58, 166.69, 30, 10, 'Aisle 4 - Bin 08', NOW()),

  -- TOOLS
  ('prod-007', 'TOOL-HAM-16OZ', 'Heavy-Duty Claw Hammer 16 oz (Fiberglass Handle)', 'Tools', 'Forged high-carbon steel hammer with a non-slip rubber grip handle designed for nail driving and pulling.', 832.79, 480.83, 18, 5, 'Aisle 1 - Wall 2', NOW()),
  ('prod-008', 'TOOL-MTR-CLAMP', 'Digital Clamp Multimeter (AC/DC)', 'Tools', 'Handheld electrical diagnostic tool measuring voltage, continuity, resistance, and current draw without breaking the circuit.', 2211.80, 1346.31, 8, 3, 'Aisle 1 - Display Case', NOW()),
  ('prod-009', 'TOOL-BIT-32PC', 'Impact Driver Bit Set (32-Piece Screwdriving Kit)', 'Tools', 'Heat-treated steel screwdriver bit collection built to withstand high torque outputs from cordless impact drivers.', 1025.76, 576.99, 22, 6, 'Aisle 1 - Shelf D', NOW()),

  -- FASTENERS & HARDWARE
  ('prod-010', 'FAST-ANC-M10', 'Hex Head Anchor Wedge Bolts M10 x 80mm (Pack of 20)', 'Fasteners & Hardware', 'Heavy-duty concrete anchor bolts used for securing structural timber, steel brackets, and heavy machinery to masonry.', 609.05, 333.37, 35, 10, 'Aisle 3 - Bin 12', NOW()),
  ('prod-011', 'FAST-SCR-DRY1KG', 'Drywall Screws Bugle Head #6 x 1-1/2 in. (1 kg Box)', 'Fasteners & Hardware', 'Black phosphate-coated sharp-point screws engineered for attaching gypsum drywall boards to wood framing.', 500.06, 262.85, 50, 12, 'Aisle 3 - Bin 24', NOW()),
  ('prod-012', 'FAST-PAD-50MM', 'Heavy-Duty Brass Padlock 50mm', 'Fasteners & Hardware', 'Solid brass body padlock featuring a hardened steel shackle and double-locking pin mechanism for outdoor gates and storage units.', 721.24, 403.89, 14, 4, 'Aisle 3 - Shelf A', NOW()),

  -- SAFETY & SECURITY
  ('prod-013', 'SAFE-GLV-LTHR', 'Heavy-Duty Leather Working Gloves (Large)', 'Safety & Security', 'Abrasion-resistant split cowhide leather gloves providing palm and knuckle protection during construction material handling.', 544.94, 288.50, 25, 8, 'Aisle 6 - Display 1', NOW()),
  ('prod-014', 'SAFE-GGL-ANSI', 'ANSI Z87.1 Clear Safety Goggles', 'Safety & Security', 'Impact-resistant polycarbonate eye protection with anti-fog vents for grinding, drilling, and chemical splash safety.', 272.47, 125.01, 30, 10, 'Aisle 6 - Shelf C', NOW()),
  ('prod-015', 'SAFE-SMK-9VB', 'Photoelectric Smoke & Fire Alarm (9V Battery)', 'Safety & Security', 'Wall or ceiling-mounted smoke detector featuring a 85dB audible alarm siren and manual test/hush button.', 1217.45, 673.16, 10, 3, 'Aisle 6 - Display 2', NOW())
ON CONFLICT (sku) DO UPDATE
SET
  name = EXCLUDED.name,
  category = EXCLUDED.category,
  description = EXCLUDED.description,
  unit_price = EXCLUDED.unit_price,
  cost_price = EXCLUDED.cost_price,
  stock = EXCLUDED.stock,
  min_stock_level = EXCLUDED.min_stock_level,
  location = EXCLUDED.location,
  updated_at = NOW();

