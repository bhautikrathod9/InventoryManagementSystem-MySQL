-- Check low stock
SELECT * FROM View_LowStockProducts;

-- Get product status
SELECT get_product_status(3);

-- Reorder product
CALL reorder_product(3, 20);

-- Simulate receiving stock
CALL receive_stock(1);