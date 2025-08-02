DELIMITER //
CREATE TRIGGER trg_log_price_changes
AFTER UPDATE ON Products
FOR EACH ROW
BEGIN
    IF OLD.price != NEW.price THEN
        INSERT INTO ProductPriceAudit(product_id, old_price, new_price)
        VALUES (OLD.product_id, OLD.price, NEW.price);
    END IF;
END;//
DELIMITER ;