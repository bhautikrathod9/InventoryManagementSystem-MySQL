DELIMITER //
CREATE TRIGGER trg_update_stock
AFTER INSERT ON InventoryLogs
FOR EACH ROW
BEGIN
    IF NEW.action = 'add' THEN
        UPDATE Products
        SET stock_quantity = stock_quantity + NEW.quantity_changed
        WHERE product_id = NEW.product_id;
    ELSEIF NEW.action = 'remove' THEN
        UPDATE Products
        SET stock_quantity = stock_quantity - NEW.quantity_changed
        WHERE product_id = NEW.product_id;
    END IF;
END;//
DELIMITER ;