-- ========================================================
-- Lua'l Cafe + Bistro Menu Migration
-- Adds categories, menu items, variations, and add-ons
-- ========================================================

-- ========================================================
-- DUPLICATE REMOVAL
-- ========================================================

-- Remove duplicate menu items based on name and category
-- Keep the most recent version (highest created_at)
WITH duplicates AS (
  SELECT 
    id,
    name,
    category,
    created_at,
    ROW_NUMBER() OVER (
      PARTITION BY name, category 
      ORDER BY created_at DESC, id DESC
    ) as rn
  FROM menu_items
),
items_to_delete AS (
  SELECT id 
  FROM duplicates 
  WHERE rn > 1
)
DELETE FROM menu_items 
WHERE id IN (SELECT id FROM items_to_delete);

-- Remove duplicate categories based on id
-- Keep the most recent version
WITH duplicate_categories AS (
  SELECT 
    id,
    name,
    created_at,
    ROW_NUMBER() OVER (
      PARTITION BY id 
      ORDER BY created_at DESC
    ) as rn
  FROM categories
),
categories_to_delete AS (
  SELECT id 
  FROM duplicate_categories 
  WHERE rn > 1
)
DELETE FROM categories 
WHERE id IN (SELECT id FROM categories_to_delete);

-- Remove orphaned variations (variations without corresponding menu items)
DELETE FROM variations 
WHERE menu_item_id NOT IN (SELECT id FROM menu_items);

-- Remove orphaned add-ons (add-ons without corresponding menu items)
DELETE FROM add_ons 
WHERE menu_item_id NOT IN (SELECT id FROM menu_items);

-- Remove duplicate variations for the same menu item
-- Keep the most recent version
WITH duplicate_variations AS (
  SELECT 
    id,
    menu_item_id,
    name,
    created_at,
    ROW_NUMBER() OVER (
      PARTITION BY menu_item_id, name 
      ORDER BY created_at DESC, id DESC
    ) as rn
  FROM variations
),
variations_to_delete AS (
  SELECT id 
  FROM duplicate_variations 
  WHERE rn > 1
)
DELETE FROM variations 
WHERE id IN (SELECT id FROM variations_to_delete);

-- Remove duplicate add-ons for the same menu item
-- Keep the most recent version
WITH duplicate_add_ons AS (
  SELECT 
    id,
    menu_item_id,
    name,
    created_at,
    ROW_NUMBER() OVER (
      PARTITION BY menu_item_id, name 
      ORDER BY created_at DESC, id DESC
    ) as rn
  FROM add_ons
),
add_ons_to_delete AS (
  SELECT id 
  FROM duplicate_add_ons 
  WHERE rn > 1
)
DELETE FROM add_ons 
WHERE id IN (SELECT id FROM add_ons_to_delete);

-- Update any menu items that might have NULL image_url to use a default
UPDATE menu_items 
SET image_url = 'https://images.pexels.com/photos/1435735/pexels-photo-1435735.jpeg?auto=compress&cs=tinysrgb&w=800'
WHERE image_url IS NULL OR image_url = '';

-- Ensure all menu items have proper timestamps
UPDATE menu_items 
SET updated_at = NOW() 
WHERE updated_at IS NULL;

-- Ensure all categories have proper timestamps
UPDATE categories 
SET updated_at = NOW() 
WHERE updated_at IS NULL;

-- Add indexes to prevent future duplicates
CREATE UNIQUE INDEX IF NOT EXISTS idx_menu_items_name_category 
ON menu_items (name, category);

CREATE UNIQUE INDEX IF NOT EXISTS idx_categories_id 
ON categories (id);

CREATE INDEX IF NOT EXISTS idx_variations_menu_item_name 
ON variations (menu_item_id, name);

CREATE INDEX IF NOT EXISTS idx_add_ons_menu_item_name 
ON add_ons (menu_item_id, name);

-- ========================================================
-- CATEGORIES AND MENU ITEMS
-- ========================================================

-- Ensure categories exist
INSERT INTO categories (id, name, icon, sort_order, active, created_at, updated_at)
VALUES 
  ('non-coffee', 'Non-Coffee', '🥤', 1, true, NOW(), NOW()),
  ('soda', 'Soda', '🥤', 2, true, NOW(), NOW()),
  ('beer', 'Beer', '🍺', 3, true, NOW(), NOW()),
  ('iced-tea', 'Iced Tea', '🧊', 4, true, NOW(), NOW()),
  ('ice-cream', 'Ice Cream', '🍦', 5, true, NOW(), NOW()),
  ('add-ons', 'Add Ons', '➕', 6, true, NOW(), NOW())
ON CONFLICT (id) DO UPDATE SET
  name = EXCLUDED.name,
  icon = EXCLUDED.icon,
  sort_order = EXCLUDED.sort_order,
  active = EXCLUDED.active,
  updated_at = NOW();

-- ======================
-- NON-COFFEE
-- ======================
INSERT INTO menu_items (name, description, base_price, category, popular, available, image_url, created_at, updated_at)
VALUES 
  ('Strawberry Milk', 'Creamy strawberry milk drink', 138, 'non-coffee', false, true, 'https://images.pexels.com/photos/775032/pexels-photo-775032.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Blueberry Milk', 'Creamy blueberry milk drink', 138, 'non-coffee', false, true, 'https://images.pexels.com/photos/775032/pexels-photo-775032.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Lychee Milk', 'Creamy lychee milk drink', 138, 'non-coffee', false, true, 'https://images.pexels.com/photos/775032/pexels-photo-775032.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Milky Mango', 'Creamy mango milk drink', 138, 'non-coffee', false, true, 'https://images.pexels.com/photos/775032/pexels-photo-775032.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Milky Peach Mango', 'Creamy peach mango milk drink', 138, 'non-coffee', false, true, 'https://images.pexels.com/photos/775032/pexels-photo-775032.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Milky Banana', 'Creamy banana milk drink', 138, 'non-coffee', false, true, 'https://images.pexels.com/photos/775032/pexels-photo-775032.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Chocolate Crunch', 'Rich chocolate drink with crunchy bits', 148, 'non-coffee', true, true, 'https://images.pexels.com/photos/302899/pexels-photo-302899.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Chocolate', 'Classic chocolate milk drink', 138, 'non-coffee', false, true, 'https://images.pexels.com/photos/302899/pexels-photo-302899.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Cheesy Ube', 'Creamy ube drink with cheese', 138, 'non-coffee', false, true, 'https://images.pexels.com/photos/775032/pexels-photo-775032.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Cookies & Cream', 'Creamy cookies and cream drink', 138, 'non-coffee', false, true, 'https://images.pexels.com/photos/775032/pexels-photo-775032.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW())
ON CONFLICT (name, category) DO UPDATE SET
  description = EXCLUDED.description,
  base_price = EXCLUDED.base_price,
  popular = EXCLUDED.popular,
  available = EXCLUDED.available,
  image_url = EXCLUDED.image_url,
  updated_at = NOW();

-- ======================
-- SODA
-- ======================
INSERT INTO menu_items (name, description, base_price, category, popular, available, image_url, created_at, updated_at)
VALUES 
  ('Coke Float', 'Coca-Cola with ice cream float', 68, 'soda', false, true, 'https://images.pexels.com/photos/50593/coca-cola-cold-drink-soft-drink-coke-50593.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Blueberry Soda', 'Refreshing blueberry soda', 98, 'soda', false, true, 'https://images.pexels.com/photos/50593/coca-cola-cold-drink-soft-drink-coke-50593.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Lychee Soda', 'Refreshing lychee soda', 98, 'soda', false, true, 'https://images.pexels.com/photos/50593/coca-cola-cold-drink-soft-drink-coke-50593.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Mango Soda', 'Refreshing mango soda', 98, 'soda', false, true, 'https://images.pexels.com/photos/50593/coca-cola-cold-drink-soft-drink-coke-50593.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Peach Mango Soda', 'Refreshing peach mango soda', 98, 'soda', false, true, 'https://images.pexels.com/photos/50593/coca-cola-cold-drink-soft-drink-coke-50593.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Strawberry Soda', 'Refreshing strawberry soda', 98, 'soda', false, true, 'https://images.pexels.com/photos/50593/coca-cola-cold-drink-soft-drink-coke-50593.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Tamarind Soda', 'Refreshing tamarind soda', 98, 'soda', false, true, 'https://images.pexels.com/photos/50593/coca-cola-cold-drink-soft-drink-coke-50593.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW())
ON CONFLICT (name, category) DO UPDATE SET
  description = EXCLUDED.description,
  base_price = EXCLUDED.base_price,
  popular = EXCLUDED.popular,
  available = EXCLUDED.available,
  image_url = EXCLUDED.image_url,
  updated_at = NOW();

-- ======================
-- BEER
-- ======================
INSERT INTO menu_items (name, description, base_price, category, popular, available, image_url, created_at, updated_at)
VALUES 
  ('Beer 1 PC', 'Single bottle of beer - Choose from Stallion, San Mig Light, San Mig Apple, or Pilsen', 78, 'beer', false, true, 'https://images.pexels.com/photos/1089932/pexels-photo-1089932.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Bucket of 6 Beers', 'Bucket containing 6 bottles of beer - Choose from Stallion, San Mig Light, San Mig Apple, or Pilsen', 448, 'beer', false, true, 'https://images.pexels.com/photos/1089932/pexels-photo-1089932.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW())
ON CONFLICT (name, category) DO UPDATE SET
  description = EXCLUDED.description,
  base_price = EXCLUDED.base_price,
  popular = EXCLUDED.popular,
  available = EXCLUDED.available,
  image_url = EXCLUDED.image_url,
  updated_at = NOW();

-- ======================
-- ICED TEA
-- ======================
INSERT INTO menu_items (name, description, base_price, category, popular, available, image_url, created_at, updated_at)
VALUES 
  ('Tamarind Iced Tea', 'Refreshing tamarind iced tea', 98, 'iced-tea', true, true, 'https://images.pexels.com/photos/1484816/pexels-photo-1484816.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Strawberry Pomegranate Iced Tea', 'Refreshing strawberry pomegranate iced tea', 118, 'iced-tea', true, true, 'https://images.pexels.com/photos/1484816/pexels-photo-1484816.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Blueberry Pomegranate Iced Tea', 'Refreshing blueberry pomegranate iced tea', 118, 'iced-tea', false, true, 'https://images.pexels.com/photos/1484816/pexels-photo-1484816.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Raspberry Pomegranate Iced Tea', 'Refreshing raspberry pomegranate iced tea', 118, 'iced-tea', false, true, 'https://images.pexels.com/photos/1484816/pexels-photo-1484816.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Lemon Iced Tea', 'Classic lemon iced tea', 98, 'iced-tea', false, true, 'https://images.pexels.com/photos/1484816/pexels-photo-1484816.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Lychee Iced Tea', 'Refreshing lychee iced tea', 98, 'iced-tea', false, true, 'https://images.pexels.com/photos/1484816/pexels-photo-1484816.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Mango Iced Tea', 'Refreshing mango iced tea', 98, 'iced-tea', false, true, 'https://images.pexels.com/photos/1484816/pexels-photo-1484816.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Peach Mango Iced Tea', 'Refreshing peach mango iced tea', 98, 'iced-tea', false, true, 'https://images.pexels.com/photos/1484816/pexels-photo-1484816.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Strawberry Iced Tea', 'Refreshing strawberry iced tea', 98, 'iced-tea', false, true, 'https://images.pexels.com/photos/1484816/pexels-photo-1484816.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Blueberry Iced Tea', 'Refreshing blueberry iced tea', 98, 'iced-tea', false, true, 'https://images.pexels.com/photos/1484816/pexels-photo-1484816.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW())
ON CONFLICT (name, category) DO UPDATE SET
  description = EXCLUDED.description,
  base_price = EXCLUDED.base_price,
  popular = EXCLUDED.popular,
  available = EXCLUDED.available,
  image_url = EXCLUDED.image_url,
  updated_at = NOW();

-- ======================
-- ICE CREAM
-- ======================
INSERT INTO menu_items (name, description, base_price, category, popular, available, image_url, created_at, updated_at)
VALUES 
  ('Vanilla Ice Cream', 'Classic vanilla ice cream', 48, 'ice-cream', false, true, 'https://images.pexels.com/photos/1352298/pexels-photo-1352298.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW())
ON CONFLICT (name, category) DO UPDATE SET
  description = EXCLUDED.description,
  base_price = EXCLUDED.base_price,
  popular = EXCLUDED.popular,
  available = EXCLUDED.available,
  image_url = EXCLUDED.image_url,
  updated_at = NOW();

-- ======================
-- ADD-ONS
-- ======================
INSERT INTO menu_items (name, description, base_price, category, popular, available, image_url, created_at, updated_at)
VALUES 
  ('Espresso', 'Extra shot of espresso', 28, 'add-ons', false, true, 'https://images.pexels.com/photos/302899/pexels-photo-302899.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Nata Jelly', 'Sweet nata de coco jelly', 18, 'add-ons', false, true, 'https://images.pexels.com/photos/775032/pexels-photo-775032.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Coffee Jelly', 'Coffee-flavored jelly', 28, 'add-ons', false, true, 'https://images.pexels.com/photos/302899/pexels-photo-302899.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW()),
  ('Sugar', 'Extra sugar', 10, 'add-ons', false, true, 'https://images.pexels.com/photos/775032/pexels-photo-775032.jpeg?auto=compress&cs=tinysrgb&w=800', NOW(), NOW())
ON CONFLICT (name, category) DO UPDATE SET
  description = EXCLUDED.description,
  base_price = EXCLUDED.base_price,
  popular = EXCLUDED.popular,
  available = EXCLUDED.available,
  image_url = EXCLUDED.image_url,
  updated_at = NOW();

-- ======================
-- VARIATIONS (Beer)
-- ======================
INSERT INTO variations (id, menu_item_id, name, price, created_at)
SELECT 
  gen_random_uuid(),
  mi.id,
  brand_name,
  0,
  NOW()
FROM menu_items mi
CROSS JOIN (VALUES 
  ('Stallion'),
  ('San Mig Light'),
  ('San Mig Apple'),
  ('Pilsen')
) AS brands(brand_name)
WHERE mi.name = 'Beer 1 PC';

INSERT INTO variations (id, menu_item_id, name, price, created_at)
SELECT 
  gen_random_uuid(),
  mi.id,
  brand_name,
  0,
  NOW()
FROM menu_items mi
CROSS JOIN (VALUES 
  ('Stallion'),
  ('San Mig Light'),
  ('San Mig Apple'),
  ('Pilsen')
) AS brands(brand_name)
WHERE mi.name = 'Bucket of 6 Beers';

-- ======================
-- ADD-ONS (Extras)
-- ======================
INSERT INTO add_ons (id, menu_item_id, name, price, category, created_at)
SELECT 
  gen_random_uuid(),
  mi.id,
  addon_name,
  addon_price,
  addon_category,
  NOW()
FROM menu_items mi
CROSS JOIN (VALUES 
  ('Espresso', 28, 'extras'),
  ('Nata Jelly', 18, 'extras'),
  ('Coffee Jelly', 28, 'extras'),
  ('Sugar', 10, 'extras')
) AS addons(addon_name, addon_price, addon_category)
WHERE mi.category = 'add-ons';
