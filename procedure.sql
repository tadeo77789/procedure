DELIMITER $$

CREATE PROCEDURE InsertarFeria (
    IN p_ciudad VARCHAR(50),
    IN p_fecha_inicio DATE,
    IN p_fecha_fin DATE,
    IN p_nombre_organizador VARCHAR(100)
)
BEGIN
    INSERT INTO feria (ciudad, fecha_inicio, fecha_fin, nombre_organizador)
    VALUES (p_ciudad, p_fecha_inicio, p_fecha_fin, p_nombre_organizador);
END $$

DELIMITER ;
