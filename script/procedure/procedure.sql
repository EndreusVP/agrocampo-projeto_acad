DELIMITER //
CREATE PROCEDURE sp_area_cultivada_por_cultura()
BEGIN
    SELECT c.nome AS cultura,
           COALESCE(SUM(pr.area_cultivada_ha), 0) AS area_cultivada_ha
    FROM cultura_agricola c
    LEFT JOIN safra s ON s.id_cult = c.id_cult
    LEFT JOIN producao pr ON pr.id_safra = s.id_safra
    GROUP BY c.id_cult, c.nome
    ORDER BY area_cultivada_ha DESC;
END//
DELIMITER ;