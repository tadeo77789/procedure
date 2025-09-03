CREATE DATABASE evento;
USE evento;

CREATE TABLE feria (
    ID_feria INT PRIMARY KEY AUTO_INCREMENT,
    ciudad VARCHAR(50),
    fecha_inicio DATE,
    fecha_fin DATE,
    nombre_organizador VARCHAR(100)
);

CREATE TABLE entidad (
    ID_entidad INT PRIMARY KEY AUTO_INCREMENT,
    ID_feria INT,
    nombre VARCHAR(100),
    producto VARCHAR(100),
    numero_protesis INT,
    FOREIGN KEY (ID_feria) REFERENCES feria(ID_feria)
);

CREATE TABLE stand (
    ID_stand INT PRIMARY KEY AUTO_INCREMENT,
    ID_entidad INT,
    nombre VARCHAR(100),
    responsable VARCHAR(100),
    charlas VARCHAR(150),
    numero_R INT,
    FOREIGN KEY (ID_entidad) REFERENCES entidad(ID_entidad)
);

CREATE TABLE pabellon (
    ID_pabellon INT PRIMARY KEY AUTO_INCREMENT,
    ID_stand INT,
    capacidad INT,
    asistencia INT,
    tematica VARCHAR(100),
    guardias INT,
    FOREIGN KEY (ID_stand) REFERENCES stand(ID_stand)
);

CREATE TABLE registro (
    ID_registro INT PRIMARY KEY AUTO_INCREMENT,
    ID_feria INT,
    general INT,
    estudiante INT,
    vip INT,
    familiar INT,
    FOREIGN KEY (ID_feria) REFERENCES feria(ID_feria)
);

CREATE TABLE c_organizacion (
    ID_c_organizacion INT PRIMARY KEY AUTO_INCREMENT,
    ID_feria INT,
    ID_pabellon INT,
    actividades INT,
    asistencia INT,
    productos INT,
    numero_vip INT,
    FOREIGN KEY (ID_feria) REFERENCES feria(ID_feria),
    FOREIGN KEY (ID_pabellon) REFERENCES pabellon(ID_pabellon)
);
