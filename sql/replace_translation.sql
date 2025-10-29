ALTER TABLE dim_product ADD COLUMN product_category_name_original TEXT;
UPDATE dim_product
SET product_category_name_original = product_category_name;

UPDATE dim_product p
SET product_category_name = t.product_category_name_english
FROM dim_product_category_translation t
WHERE p.product_category_name = t.product_category_name;

