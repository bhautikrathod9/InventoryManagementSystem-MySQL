DELIMITER //
CREATE PROCEDURE reorder_product(IN pid INT, IN qty INT)
BEGIN
    INSERT INTO PurchaseOrders(product_id, supplier_id, quantity_ordered)
    SELECT pid, supplier_id, qty
    FROM Suppliers
    ORDER BY RAND() LIMIT 1;
END;//
DELIMITER ;