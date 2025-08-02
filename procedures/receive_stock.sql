DELIMITER //
CREATE PROCEDURE receive_stock(IN oid INT)
BEGIN
    DECLARE pid INT;
    DECLARE qty INT;

    SELECT product_id, quantity_ordered INTO pid, qty FROM PurchaseOrders WHERE order_id = oid;

    UPDATE Products
    SET stock_quantity = stock_quantity + qty
    WHERE product_id = pid;

    UPDATE PurchaseOrders
    SET status = 'received'
    WHERE order_id = oid;

    INSERT INTO InventoryLogs(product_id, action, quantity_changed)
    VALUES (pid, 'restock', qty);
END;//
DELIMITER ;