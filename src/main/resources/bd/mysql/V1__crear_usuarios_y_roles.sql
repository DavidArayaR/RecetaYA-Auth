CREATE TABLE usuario (
    id BINARY(16) PRIMARY KEY,
    correo_electronico VARCHAR(254) NOT NULL UNIQUE,
    hash_contrasena VARCHAR(255) NOT NULL,
    nombre VARCHAR(120) NOT NULL,
    activo BOOLEAN NOT NULL,
    fecha_creacion DATETIME(6) NOT NULL
);

CREATE TABLE rol (
    id BINARY(16) PRIMARY KEY,
    codigo VARCHAR(30) NOT NULL UNIQUE,
    nombre VARCHAR(80) NOT NULL
);

CREATE TABLE usuario_rol (
    usuario_id BINARY(16) NOT NULL,
    rol_id BINARY(16) NOT NULL,
    PRIMARY KEY (usuario_id, rol_id),
    CONSTRAINT fk_usuario_rol_usuario FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE CASCADE,
    CONSTRAINT fk_usuario_rol_rol FOREIGN KEY (rol_id) REFERENCES rol(id) ON DELETE CASCADE
);

INSERT INTO rol (id, codigo, nombre) VALUES
    (UUID_TO_BIN(UUID()), 'MEDICO', 'Médico'),
    (UUID_TO_BIN(UUID()), 'FARMACEUTICO', 'Farmacéutico');
