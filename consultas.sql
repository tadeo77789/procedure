SELECT 
    f.ciudad,
    f.nombre_organizador,
    s.nombre AS nombre_stand,
    s.responsable,
    s.numero_R,
    p.tematica,
    p.asistencia
FROM feria f
INNER JOIN entidad e ON f.ID_feria = e.ID_feria
INNER JOIN stand s ON e.ID_entidad = s.ID_entidad
INNER JOIN pabellon p ON s.ID_stand = p.ID_stand;

SELECT 
    f.ciudad,
    r.general,
    r.estudiante,
    r.vip,
    r.familiar
FROM feria f
INNER JOIN registro r ON f.ID_feria = r.ID_feria;

SELECT 
    s.nombre AS nombre_stand,
    s.responsable,
    p.tematica,
    p.asistencia
FROM stand s
INNER JOIN pabellon p ON s.ID_stand = p.ID_stand;
