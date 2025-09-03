INSERT INTO feria (nombre_organizador) VALUES
("matiu"), ("teo"), ("ricardo"), ("laura"), ("maria");
UPDATE feria SET nombre_organizador = 'mateo' WHERE ID_feria = 1;
UPDATE feria SET nombre_organizador = 'mario' WHERE ID_feria = 2;
UPDATE feria SET nombre_organizador = 'miranda' WHERE ID_feria = 3;
UPDATE feria SET nombre_organizador = 'franchesco' WHERE ID_feria = 4;
UPDATE feria SET nombre_organizador = 'matiu' WHERE ID_feria = 5;
DELETE FROM feria WHERE ID_feria BETWEEN 6 AND 10;
DELETE FROM entidad WHERE ID_entidad BETWEEN 1 AND 5;
DELETE FROM stand WHERE ID_stand BETWEEN 1 AND 5;
DELETE FROM pabellon WHERE ID_pabellon BETWEEN 1 AND 5;
DELETE FROM registro WHERE ID_registro BETWEEN 1 AND 5;
DELETE FROM c_organizacion WHERE ID_c_organizacion BETWEEN 1 AND 5;

TRUNCATE TABLE feria;
TRUNCATE TABLE entidad;
TRUNCATE TABLE stand;
TRUNCATE TABLE pabellon;
TRUNCATE TABLE registro;
TRUNCATE TABLE c_organizacion;
