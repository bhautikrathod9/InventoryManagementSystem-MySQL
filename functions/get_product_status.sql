DELIMITER //
CREATE FUNCTION get_product_status(pid INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    DECLARE qty INT;
    DECLARE rlevel INT;
    
    SELECT stock_quantity, reorder_level INTO qty, rlevel
    FROM Products WHERE product_id = pid;

    IF qty = 0 THEN
        RETURN 'Out of Stock';
    ELSEIF qty <= rlevel THEN
        RETURN 'Low Stock';
    ELSE
        RETURN 'Normal';
    END IF;
END;//
DELIMITER ;