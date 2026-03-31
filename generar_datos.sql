CREATE DATABASE fraude_db;
USE fraude_db;


CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    edad INT,
    pais VARCHAR(50),
    fecha_alta DATE
);

CREATE TABLE cuentas (
    id_cuenta INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT,
    tipo_cuenta VARCHAR(50),
    saldo DECIMAL(10,2),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

CREATE TABLE comercios (
    id_comercio INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    categoria VARCHAR(50),
    pais VARCHAR(50),
    riesgo INT -- 1 bajo, 2 medio, 3 alto
);

CREATE TABLE transacciones (
    id_transaccion INT PRIMARY KEY AUTO_INCREMENT,
    id_cuenta INT,
    id_comercio INT,
    monto DECIMAL(10,2),
    fecha DATETIME,
    tipo VARCHAR(50),
    fraude BOOLEAN,
    pais VARCHAR(50),
    dispositivo VARCHAR(50),
    FOREIGN KEY (id_cuenta) REFERENCES cuentas(id_cuenta),
    FOREIGN KEY (id_comercio) REFERENCES comercios(id_comercio)
);


CREATE TABLE alertas_fraude (
    id_alerta INT PRIMARY KEY AUTO_INCREMENT,
    id_transaccion INT,
    tipo_alerta VARCHAR(100),
    nivel_riesgo VARCHAR(20),
    fecha DATETIME,
    FOREIGN KEY (id_transaccion) REFERENCES transacciones(id_transaccion)
);


INSERT INTO clientes (nombre, edad, pais, fecha_alta) VALUES
('Juan Perez', 30, 'Argentina', '2022-01-10'),
('Maria Gomez', 25, 'Argentina', '2023-05-15'),
('Carlos Lopez', 40, 'Chile', '2021-08-20'),
('Ana Torres', 35, 'Peru', '2020-11-05');

INSERT INTO cuentas (id_cliente, tipo_cuenta, saldo) VALUES
(1, 'credito', 5000),
(2, 'debito', 2000),
(3, 'credito', 8000),
(4, 'debito', 1500);

INSERT INTO comercios (nombre, categoria, pais, riesgo) VALUES
('Amazon', 'ecommerce', 'USA', 1),
('CasinoBet', 'juego', 'Malta', 3),
('TechStore', 'tecnologia', 'Argentina', 2),
('CryptoX', 'crypto', 'Estonia', 3),
('SuperMarket', 'retail', 'Argentina', 1);

DELIMITER $$

CREATE PROCEDURE generar_transacciones()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 8000 DO
        
        INSERT INTO transacciones (
            id_cuenta,
            id_comercio,
            monto,
            fecha,
            tipo,
            fraude,
            pais,
            dispositivo
        )
        VALUES (
            FLOOR(1 + RAND()*4),
            FLOOR(1 + RAND()*5),
            ROUND(RAND()*5000,2),
            NOW() - INTERVAL FLOOR(RAND()*365) DAY,
            IF(RAND() > 0.5, 'compra', 'retiro'),
            IF(RAND() > 0.95, 1, 0), -- 5% fraude
            IF(RAND() > 0.7, 'USA', 'Argentina'),
            IF(RAND() > 0.5, 'mobile', 'web')
        );

        SET i = i + 1;
    END WHILE;

END$$

DELIMITER ;

CALL generar_transacciones();


INSERT INTO alertas_fraude (id_transaccion, tipo_alerta, nivel_riesgo, fecha)
SELECT 
    id_transaccion,
    'Monto inusual',
    'alto',
    NOW()
FROM transacciones
WHERE monto > 4000;