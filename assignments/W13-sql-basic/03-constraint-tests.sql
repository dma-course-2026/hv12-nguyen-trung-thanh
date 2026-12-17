--Điều kiện bắt đầu: đã hoàn thành Core trong 02-practice.sql, bảng có đúng 7 dòng với mã 1–7. Chạy riêng từng câu; dự kiến báo lỗi.	
--Vi phạm PRIMARY KEY
INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (1, 'P101', 'Sản phẩm thử T1', 'Thời trang', 50000);
--SQL Error [23505]: ERROR: duplicate key value violates unique constraint "hw13_products_pkey"
--Detail: Key (product_id)=(1) already exists.
SELECT * FROM public.hw13_products
ORDER BY product_id ASC;

--Vi phạm UNIQUE
INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (102, 'P001', 'Sản phẩm thử T1', 'Thời trang', 50000);
--SQL Error [23505]: ERROR: duplicate key value violates unique constraint "hw13_products_product_code_key"
--Detail: Key (product_code)=(P001) already exists.
SELECT * FROM public.hw13_products
ORDER BY product_id ASC;

--Vi phạm NOT NULL
INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (103, 'P103', NULL, 'Văn phòng phẩm', 20000);
--SQL Error [23502]: ERROR: null value in column "product_name" of relation "hw13_products" violates not-null constraint
--Detail: Failing row contains (103, P103, null, Văn phòng phẩm, 20000.00, 0, null, 2026-12-17, t).
SELECT * FROM public.hw13_products
ORDER BY product_id ASC;

--Vi phạm ràng buộc unit_price > 0
INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (104, 'P104', 'Sản phẩm thử T4', 'Gia dụng', -10000);
--SQL Error [23514]: ERROR: new row for relation "hw13_products" violates check constraint "hw13_products_unit_price_check"
--Detail: Failing row contains (104, P104, Sản phẩm thử T4, Gia dụng, -10000.00, 0, null, 2026-12-17, t).
SELECT * FROM public.hw13_products
ORDER BY product_id ASC;