DELIMITER //
CREATE TRIGGER trg_producao_data_colheita
BEFORE INSERT ON producao
FOR EACH ROW
BEGIN
    IF NEW.data_colheita IS NULL THEN
        SET NEW.data_colheita = CURDATE();
    END IF;
END//
DELIMITER ;