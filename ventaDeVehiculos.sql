-- Crear la base de datos
CREATE DATABASE venta_vehiculos;
USE venta_vehiculos;

-- Tabla de Marcas
CREATE TABLE marcas (
    id_marca INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    pais_origen VARCHAR(50),
    fecha_fundacion DATE,
    activo BOOLEAN DEFAULT TRUE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- '2038-01-19 03:14:07'
-- Tabla de Modelos
CREATE TABLE modelos (
    id_modelo INT AUTO_INCREMENT PRIMARY KEY,
    id_marca INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    año_lanzamiento YEAR,
    tipo_vehiculo ENUM('Sedán', 'SUV', 'Pickup', 'Hatchback', 'Coupe', 'Convertible', 'Minivan', 'Deportivo'),
    activo BOOLEAN DEFAULT TRUE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_marca) REFERENCES marcas(id_marca) ON DELETE CASCADE,
    UNIQUE KEY unique_modelo_marca (id_marca, nombre)
);

-- Tabla de Vehículos
CREATE TABLE vehiculos (
    id_vehiculo INT AUTO_INCREMENT PRIMARY KEY,
    id_modelo INT NOT NULL,
    vin VARCHAR(17) UNIQUE NOT NULL,
    color VARCHAR(30) NOT NULL,
    año_fabricacion YEAR NOT NULL,
    kilometraje INT DEFAULT 0,
    precio DECIMAL(12,2) NOT NULL,
    transmision ENUM('Automática', 'Manual', 'CVT', 'Semi-automática'),
    tipo_combustible ENUM('Gasolina', 'Diésel', 'Híbrido', 'Eléctrico', 'Gas'),
    estado ENUM('Nuevo', 'Usado', 'Seminuevo'),
    descripcion TEXT,
    fecha_ingreso DATE NOT NULL,
    vendido BOOLEAN DEFAULT FALSE,
    activo BOOLEAN DEFAULT TRUE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_modelo) REFERENCES modelos(id_modelo) ON DELETE CASCADE
);

-- Tabla de Clientes
CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    tipo_cliente ENUM('Persona Natural', 'Empresa') DEFAULT 'Persona Natural',
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    telefono VARCHAR(20),
    direccion TEXT,
    dni_ruc VARCHAR(20) UNIQUE,
    fecha_nacimiento DATE,
    activo BOOLEAN DEFAULT TRUE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de Vendedores/Empleados
CREATE TABLE vendedores (
    id_vendedor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefono VARCHAR(20) UNIQUE NOT NULL,
    comision_porcentaje DECIMAL(5,2) DEFAULT 0.00,
    activo BOOLEAN DEFAULT TRUE,
    fecha_contratacion DATE NOT NULL,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de Ventas
CREATE TABLE ventas (
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    id_vehiculo INT NOT NULL,
    id_cliente INT NOT NULL,
    id_vendedor INT NOT NULL,
    fecha_venta DATE NOT NULL,
    precio_venta DECIMAL(12,2) NOT NULL,
    forma_pago ENUM('Contado', 'Financiado', 'Leasing', 'Transferencia'),
    estado_venta ENUM('Completada', 'Cancelada', 'Pendiente') DEFAULT 'Completada',
    comision_vendedor DECIMAL(10,2),
    observaciones TEXT,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_vehiculo) REFERENCES vehiculos(id_vehiculo) ON DELETE CASCADE,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente) ON DELETE CASCADE,
    FOREIGN KEY (id_vendedor) REFERENCES vendedores(id_vendedor) ON DELETE CASCADE
);

-- Tabla de Mantenimientos/Reparaciones
CREATE TABLE mantenimientos (
    id_mantenimiento INT AUTO_INCREMENT PRIMARY KEY,
    id_vehiculo INT NOT NULL,
    tipo_mantenimiento ENUM('Preventivo', 'Correctivo', 'Lavado', 'Detallado'),
    descripcion TEXT NOT NULL,
    costo DECIMAL(10,2) NOT NULL,
    fecha_mantenimiento DATE NOT NULL,
    proximo_mantenimiento DATE,
    realizado_por VARCHAR(100),
    observaciones TEXT,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_vehiculo) REFERENCES vehiculos(id_vehiculo) ON DELETE CASCADE
);

-- Tabla de Inventario (Stock)
CREATE TABLE inventario (
    id_inventario INT AUTO_INCREMENT PRIMARY KEY,
    id_vehiculo INT NOT NULL UNIQUE,
    ubicacion VARCHAR(100),
    estado_inventario ENUM('Disponible', 'Reservado', 'Vendido', 'En Mantenimiento') DEFAULT 'Disponible',
    fecha_ingreso DATE NOT NULL,
    costo_adquisicion DECIMAL(12,2) NOT NULL,
    activo BOOLEAN DEFAULT TRUE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_vehiculo) REFERENCES vehiculos(id_vehiculo) ON DELETE CASCADE
);

-- Tabla de Citas/Test Drives
CREATE TABLE citas (
    id_cita INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_vehiculo INT NOT NULL,
    id_vendedor INT,
    fecha_cita DATETIME NOT NULL,
    tipo_cita ENUM('Test Drive', 'Consulta', 'Negociación'),
    estado_cita ENUM('Programada', 'Completada', 'Cancelada', 'No Asistió') DEFAULT 'Programada',
    observaciones TEXT,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente) ON DELETE CASCADE,
    FOREIGN KEY (id_vehiculo) REFERENCES vehiculos(id_vehiculo) ON DELETE CASCADE,
    FOREIGN KEY (id_vendedor) REFERENCES vendedores(id_vendedor) ON DELETE SET NULL
);

-- Índices para mejorar el rendimiento
CREATE INDEX idx_vehiculos_modelo ON vehiculos(id_modelo);
CREATE INDEX idx_vehiculos_vendido ON vehiculos(vendido);
CREATE INDEX idx_vehiculos_precio ON vehiculos(precio);
CREATE INDEX idx_ventas_fecha ON ventas(fecha_venta);
CREATE INDEX idx_ventas_cliente ON ventas(id_cliente);
CREATE INDEX idx_ventas_vendedor ON ventas(id_vendedor);
CREATE INDEX idx_clientes_email ON clientes(email);
CREATE INDEX idx_clientes_dni ON clientes(dni_ruc);


select * from vehiculos; 
select * from marcas; 
select * from vendedores; 
select * from clientes;
select * from citas; 
select * from mantenimientos; 
select * from ventas;
select * from inventario;
select * from modelos;  


Select pais_origen  from marcas
group by  pais_origen; 

-- ________________________________________________ADDING DATA TO THE TABLES_______________________________________________________

-- Insertar más marcas
INSERT INTO marcas (nombre, pais_origen, fecha_fundacion) VALUES
('Toyota', 'Japón', '1937-08-28'),
('Ford', 'Estados Unidos', '1903-06-16'),
('Volkswagen', 'Alemania', '1937-05-28'),
('BMW', 'Alemania', '1916-03-07'),
('Mercedes-Benz', 'Alemania', '1926-06-28'),
('Honda', 'Japón', '1948-09-24'),
('Nissan', 'Japón', '1933-12-26'),
('Hyundai', 'Corea del Sur', '1967-12-29'),
('Kia', 'Corea del Sur', '1944-12-11'),
('Audi', 'Alemania', '1909-07-16'),
('Chevrolet', 'Estados Unidos', '1911-11-03'),
('Mazda', 'Japón', '1920-01-30'),
('Subaru', 'Japón', '1953-07-15'),
('Volvo', 'Suecia', '1927-04-14'),
('Jeep', 'Estados Unidos', '1941-01-01');

-- Insertar modelos por marca
INSERT INTO modelos (id_marca, nombre, año_lanzamiento, tipo_vehiculo) VALUES
-- Toyota
(1, 'Corolla', 2020, 'Sedán'),
(1, 'RAV4', 2021, 'SUV'),
(1, 'Camry', 2022, 'Sedán'),
(1, 'Hilux', 2021, 'Pickup'),
(1, 'Yaris', 2020, 'Hatchback'),

-- Ford
(2, 'F-150', 2022, 'Pickup'),
(2, 'Mustang', 2023, 'Deportivo'),
(2, 'Explorer', 2021, 'SUV'),
(2, 'Focus', 2020, 'Hatchback'),
(2, 'Escape', 2022, 'SUV'),

-- Volkswagen
(3, 'Golf', 2021, 'Hatchback'),
(3, 'Tiguan', 2022, 'SUV'),
(3, 'Jetta', 2020, 'Sedán'),
(3, 'Passat', 2021, 'Sedán'),
(3, 'Arteon', 2023, 'Sedán'),

-- BMW
(4, 'Serie 3', 2022, 'Sedán'),
(4, 'X5', 2021, 'SUV'),
(4, 'Serie 5', 2023, 'Sedán'),
(4, 'X3', 2022, 'SUV'),
(4, 'Serie 7', 2023, 'Sedán'),

-- Mercedes-Benz
(5, 'Clase C', 2022, 'Sedán'),
(5, 'GLC', 2021, 'SUV'),
(5, 'Clase E', 2023, 'Sedán'),
(5, 'GLA', 2022, 'SUV'),
(5, 'Clase S', 2023, 'Sedán'),

-- Honda
(6, 'Civic', 2021, 'Sedán'),
(6, 'CR-V', 2022, 'SUV'),
(6, 'Accord', 2020, 'Sedán'),
(6, 'HR-V', 2021, 'SUV'),
(6, 'Pilot', 2022, 'SUV'),

-- Nissan
(7, 'Sentra', 2020, 'Sedán'),
(7, 'Rogue', 2022, 'SUV'),
(7, 'Altima', 2021, 'Sedán'),
(7, 'Frontier', 2021, 'Pickup'),
(7, 'Kicks', 2022, 'SUV'),

-- Hyundai
(8, 'Tucson', 2022, 'SUV'),
(8, 'Elantra', 2021, 'Sedán'),
(8, 'Santa Fe', 2023, 'SUV'),
(8, 'Kona', 2022, 'SUV'),
(8, 'Accent', 2020, 'Sedán'),

-- Kia
(9, 'Sportage', 2022, 'SUV'),
(9, 'Sorento', 2021, 'SUV'),
(9, 'Forte', 2020, 'Sedán'),
(9, 'Rio', 2021, 'Sedán'),
(9, 'Telluride', 2023, 'SUV'),

-- Audi
(10, 'A4', 2022, 'Sedán'),
(10, 'Q5', 2021, 'SUV'),
(10, 'A6', 2023, 'Sedán'),
(10, 'Q3', 2022, 'SUV'),
(10, 'A3', 2021, 'Sedán'),

-- Chevrolet
(11, 'Silverado', 2022, 'Pickup'),
(11, 'Equinox', 2021, 'SUV'),
(11, 'Malibu', 2020, 'Sedán'),
(11, 'Traverse', 2022, 'SUV'),
(11, 'Camaro', 2023, 'Deportivo'),

-- Mazda
(12, 'CX-5', 2022, 'SUV'),
(12, 'Mazda3', 2021, 'Sedán'),
(12, 'CX-9', 2023, 'SUV'),
(12, 'Mazda6', 2020, 'Sedán'),
(12, 'CX-30', 2022, 'SUV'),

-- Subaru
(13, 'Outback', 2021, 'SUV'),
(13, 'Forester', 2022, 'SUV'),
(13, 'Crosstrek', 2021, 'SUV'),
(13, 'Impreza', 2020, 'Sedán'),
(13, 'Ascent', 2023, 'SUV'),

-- Volvo
(14, 'XC60', 2022, 'SUV'),
(14, 'XC90', 2021, 'SUV'),
(14, 'S60', 2020, 'Sedán'),
(14, 'XC40', 2022, 'SUV'),
(14, 'S90', 2023, 'Sedán'),

-- Jeep
(15, 'Wrangler', 2022, 'SUV'),
(15, 'Grand Cherokee', 2023, 'SUV'),
(15, 'Cherokee', 2021, 'SUV'),
(15, 'Compass', 2022, 'SUV'),
(15, 'Renegade', 2020, 'SUV');

select * from vehiculos;
-- Insertar vehículos (50 vehículos de ejemplo)
INSERT INTO vehiculos (id_modelo, vin, color, año_fabricacion, kilometraje, precio, transmision, tipo_combustible, estado, descripcion, fecha_ingreso) VALUES
-- Vehículos Toyota
(1, '1HGCM82633A123456', 'Blanco', 2023, 0, 25000.00, 'Automática', 'Gasolina', 'Nuevo', 'Toyota Corolla 2023 full equipo', '2024-01-15'),
(2, '2T3ZF4DV5CW123457', 'Negro', 2022, 15000, 32000.00, 'Automática', 'Híbrido', 'Usado', 'RAV4 en excelente estado, un solo dueño', '2024-01-10'),
(3, '4T1B11HK0JU123458', 'Gris', 2023, 0, 28500.00, 'Automática', 'Gasolina', 'Nuevo', 'Toyota Camry XLE 2023', '2024-01-20'),
(4, '5TFUM5F18PX123459', 'Rojo', 2021, 45000, 35000.00, 'Manual', 'Diésel', 'Usado', 'Hilux 4x4 doble cabina', '2024-01-25'),
(5, 'JTDEPRAE0K3123460', 'Azul', 2023, 0, 19500.00, 'Automática', 'Gasolina', 'Nuevo', 'Yaris hatchback económico', '2024-02-01'),

-- Vehículos Ford
(6, '1FTFW1E5XJFA23461', 'Negro', 2023, 0, 45000.00, 'Automática', 'Diésel', 'Nuevo', 'Ford F-150 Lariat 4x4', '2024-01-12'),
(7, '1FA6P8CF7L5123462', 'Rojo', 2023, 0, 52000.00, 'Automática', 'Gasolina', 'Nuevo', 'Ford Mustang GT 5.0L', '2024-01-18'),
(8, '1FM5K8GC2LGA23463', 'Blanco', 2022, 22000, 38000.00, 'Automática', 'Gasolina', 'Usado', 'Ford Explorer Limited', '2024-01-22'),
(9, '1FADP3F21EL123464', 'Gris', 2021, 35000, 18500.00, 'Automática', 'Gasolina', 'Usado', 'Ford Focus Titanium', '2024-01-30'),
(10, '1FMCU9G65LUA23465', 'Azul', 2023, 0, 29500.00, 'Automática', 'Híbrido', 'Nuevo', 'Ford Escape Hybrid', '2024-02-05'),

-- Vehículos Volkswagen
(11, '3VWD17AU3JM123466', 'Negro', 2023, 0, 26500.00, 'Automática', 'Gasolina', 'Nuevo', 'VW Golf GTI 2023', '2024-01-14'),
(12, '3VV2B7AX3LM123467', 'Blanco', 2023, 0, 34500.00, 'Automática', 'Gasolina', 'Nuevo', 'VW Tiguan SEL Premium', '2024-01-16'),
(13, '3VW2B7BU3LM123468', 'Gris', 2022, 18000, 22500.00, 'Automática', 'Gasolina', 'Usado', 'VW Jetta Comfortline', '2024-01-24'),
(14, '1VWBS7A3XLC123469', 'Azul', 2023, 0, 31500.00, 'Automática', 'Gasolina', 'Nuevo', 'VW Passat R-Line', '2024-01-28'),
(15, '1VWJA7AT3LC123470', 'Rojo', 2023, 0, 42500.00, 'Automática', 'Gasolina', 'Nuevo', 'VW Arteon 4Motion', '2024-02-02'),

-- Vehículos BMW
(16, 'WBA5R1C50JFA23471', 'Negro', 2023, 0, 48500.00, 'Automática', 'Gasolina', 'Nuevo', 'BMW Serie 330i', '2024-01-11'),
(17, '5UXCR6C56KLA23472', 'Blanco', 2023, 0, 68500.00, 'Automática', 'Gasolina', 'Nuevo', 'BMW X5 xDrive40i', '2024-01-17'),
(18, 'WBANA5C55JCA23473', 'Gris', 2023, 0, 58500.00, 'Automática', 'Gasolina', 'Nuevo', 'BMW Serie 530i', '2024-01-23'),
(19, '5UXTR6C58LLA23474', 'Azul', 2022, 15000, 52000.00, 'Automática', 'Gasolina', 'Usado', 'BMW X3 M40i', '2024-01-29'),
(20, 'WBAGS6C04JCA23475', 'Negro', 2023, 0, 98500.00, 'Automática', 'Gasolina', 'Nuevo', 'BMW Serie 750i', '2024-02-03'),

-- Vehículos Mercedes-Benz
(21, '55SWF4KB2NU123476', 'Blanco', 2023, 0, 45500.00, 'Automática', 'Gasolina', 'Nuevo', 'Mercedes Clase C 300', '2024-01-13'),
(22, '55TNF4JB2NU123477', 'Negro', 2023, 0, 58500.00, 'Automática', 'Gasolina', 'Nuevo', 'Mercedes GLC 300', '2024-01-19'),
(23, '55SWF8JB2NU123478', 'Gris', 2023, 0, 65500.00, 'Automática', 'Gasolina', 'Nuevo', 'Mercedes Clase E 350', '2024-01-26'),
(24, '55TNF6JB2NU123479', 'Rojo', 2023, 0, 42500.00, 'Automática', 'Gasolina', 'Nuevo', 'Mercedes GLA 250', '2024-01-31'),
(25, '55SWF7JB2NU123480', 'Azul', 2023, 0, 105000.00, 'Automática', 'Gasolina', 'Nuevo', 'Mercedes Clase S 500', '2024-02-04'),

-- Vehículos Honda
(26, '2HGFC2F56LH123481', 'Gris', 2023, 0, 24500.00, 'Automática', 'Gasolina', 'Nuevo', 'Honda Civic Touring', '2024-01-21'),
(27, '5J6RE4H44NL123482', 'Blanco', 2023, 0, 34500.00, 'Automática', 'Gasolina', 'Nuevo', 'Honda CR-V EX-L', '2024-01-27'),
(28, '1HGFC2F68LA123483', 'Negro', 2022, 12000, 28500.00, 'Automática', 'Gasolina', 'Usado', 'Honda Accord Sport', '2024-02-06'),
(29, '3CZRE4H56NE123484', 'Rojo', 2023, 0, 26500.00, 'Automática', 'Gasolina', 'Nuevo', 'Honda HR-V EX', '2024-02-08'),
(30, '5FPYK2F60NB123485', 'Azul', 2023, 0, 42500.00, 'Automática', 'Gasolina', 'Nuevo', 'Honda Pilot Elite', '2024-02-10'),

-- Vehículos Nissan
(31, '3N1CN7AP2KL123486', 'Blanco', 2023, 0, 22500.00, 'Automática', 'Gasolina', 'Nuevo', 'Nissan Sentra SR', '2024-01-08'),
(32, '5N1AT2BV8LC123487', 'Negro', 2023, 0, 32500.00, 'Automática', 'Gasolina', 'Nuevo', 'Nissan Rogue SL', '2024-01-09'),
(33, '1N4BL4EV2LC123488', 'Gris', 2022, 25000, 26500.00, 'Automática', 'Gasolina', 'Usado', 'Nissan Altima SV', '2024-01-07'),
(34, '1N6AD0EV8LC123489', 'Rojo', 2023, 0, 35500.00, 'Automática', 'Gasolina', 'Nuevo', 'Nissan Frontier PRO-4X', '2024-01-06'),
(35, '3N1CB2DV5LY123490', 'Azul', 2023, 0, 23500.00, 'Automática', 'Gasolina', 'Nuevo', 'Nissan Kicks SR', '2024-01-05'),

-- Vehículos Hyundai
(36, '5NMS33AV3PH123491', 'Blanco', 2023, 0, 29500.00, 'Automática', 'Gasolina', 'Nuevo', 'Hyundai Tucson Limited', '2024-02-07'),
(37, '5NPE34LA3PH123492', 'Negro', 2023, 0, 23500.00, 'Automática', 'Gasolina', 'Nuevo', 'Hyundai Elantra N Line', '2024-02-09'),
(38, '5NMS3DAJ5PH123493', 'Gris', 2023, 0, 38500.00, 'Automática', 'Híbrido', 'Nuevo', 'Hyundai Santa Fe Hybrid', '2024-02-11'),
(39, 'KM8K3AGL5PU123494', 'Rojo', 2023, 0, 25500.00, 'Automática', 'Gasolina', 'Nuevo', 'Hyundai Kona SEL', '2024-02-12'),
(40, 'KMHD74LF3LU123495', 'Azul', 2022, 18000, 17500.00, 'Automática', 'Gasolina', 'Usado', 'Hyundai Accent GLS', '2024-02-13'),

-- Vehículos Kia
(41, '5XYPHDA56MG123496', 'Blanco', 2023, 0, 28500.00, 'Automática', 'Gasolina', 'Nuevo', 'Kia Sportage SX', '2024-02-14'),
(42, '5XYTTDA62MG123497', 'Negro', 2023, 0, 36500.00, 'Automática', 'Gasolina', 'Nuevo', 'Kia Sorento SX', '2024-02-15'),
(43, '3KPF24AD8ME123498', 'Gris', 2022, 22000, 19500.00, 'Automática', 'Gasolina', 'Usado', 'Kia Forte LXS', '2024-02-16'),
(44, '3KPFL4A75ME123499', 'Rojo', 2023, 0, 18500.00, 'Automática', 'Gasolina', 'Nuevo', 'Kia Rio S', '2024-02-17'),
(45, '5XYT3DAB2MG123500', 'Azul', 2023, 0, 45500.00, 'Automática', 'Gasolina', 'Nuevo', 'Kia Telluride SX', '2024-02-18');

select * from clientes;
-- Insertar más clientes
INSERT INTO clientes (tipo_cliente, nombre, apellido, email, telefono, direccion, dni_ruc, fecha_nacimiento) VALUES
('Persona Natural', 'Juan', 'Pérez', 'juan.perez@email.com', '+1234567890', 'Av. Principal 123, Lima', '12345678A', '1985-03-15'),
('Persona Natural', 'María', 'González', 'maria.gonzalez@email.com', '+0987654321', 'Calle Secundaria 456, Lima', '87654321B', '1990-07-22'),
('Persona Natural', 'Carlos', 'Rodríguez', 'carlos.rodriguez@email.com', '+1122334455', 'Jr. Los Olivos 789, Lima', '11223344C', '1982-11-30'),
('Persona Natural', 'Ana', 'Martínez', 'ana.martinez@email.com', '+5566778899', 'Av. Libertad 321, Lima', '55667788D', '1993-05-18'),
('Persona Natural', 'Luis', 'Hernández', 'luis.hernandez@email.com', '+9988776655', 'Calle Real 654, Lima', '99887766E', '1978-09-12'),
('Persona Natural', 'Laura', 'Díaz', 'laura.diaz@email.com', '+4433221100', 'Av. Central 987, Lima', '44332211F', '1988-12-03'),
('Persona Natural', 'Pedro', 'Sánchez', 'pedro.sanchez@email.com', '+6677889900', 'Jr. Unión 555, Lima', '66778899G', '1995-02-28'),
('Persona Natural', 'Sofía', 'López', 'sofia.lopez@email.com', '+7788990011', 'Av. Norte 222, Lima', '77889900H', '1991-08-14'),
('Empresa', 'Constructora XYZ S.A.', NULL, 'contacto@constructora-xyz.com', '+1231231234', 'Av. Industrial 333, Lima', '20123456789', NULL),
('Empresa', 'Transportes Rápidos S.A.C.', NULL, 'ventas@transportes-rapidos.com', '+4564564567', 'Calle Logística 777, Lima', '20234567890', NULL);

select * from vendedores; 
-- Insertar más vendedores
INSERT INTO vendedores (nombre, apellido, email, telefono, comision_porcentaje, fecha_contratacion) VALUES
('Carlos', 'Rodríguez', 'carlos.rodriguez@concesionario.com', '+1122334455', 2.50, '2023-01-15'),
('Ana', 'Martínez', 'ana.martinez@concesionario.com', '+5566778899', 3.00, '2023-03-20'),
('Miguel', 'Torres', 'miguel.torres@concesionario.com', '+6677889900', 2.75, '2022-11-10'),
('Elena', 'Ramírez', 'elena.ramirez@concesionario.com', '+7788990011', 3.25, '2023-06-05'),
('Javier', 'Flores', 'javier.flores@concesionario.com', '+8899001122', 2.80, '2022-08-22'),
('Carmen', 'Vargas', 'carmen.vargas@concesionario.com', '+9900112233', 3.10, '2023-09-14');

select * from inventario;
-- Insertar datos en inventario
INSERT INTO inventario (id_vehiculo, ubicacion, estado_inventario, fecha_ingreso, costo_adquisicion) VALUES
(1, 'Almacén Principal - Estante A1', 'Disponible', '2024-01-15', 22000.00),
(2, 'Almacén Principal - Estante A2', 'Disponible', '2024-01-10', 28000.00),
(3, 'Almacén Principal - Estante A3', 'Disponible', '2024-01-20', 25000.00),
(4, 'Almacén Principal - Estante B1', 'Disponible', '2024-01-25', 30000.00),
(5, 'Almacén Principal - Estante B2', 'Disponible', '2024-02-01', 17000.00),
(6, 'Almacén Principal - Estante B3', 'Disponible', '2024-01-12', 40000.00),
(7, 'Almacén Principal - Estante C1', 'Disponible', '2024-01-18', 46000.00),
(8, 'Almacén Principal - Estante C2', 'Disponible', '2024-01-22', 34000.00),
(9, 'Almacén Principal - Estante C3', 'Disponible', '2024-01-30', 16000.00),
(10, 'Almacén Principal - Estante D1', 'Disponible', '2024-02-05', 26000.00);

select * from ventas;
-- Insertar ventas de ejemplo
INSERT INTO ventas (id_vehiculo, id_cliente, id_vendedor, fecha_venta, precio_venta, forma_pago, estado_venta, comision_vendedor, observaciones) VALUES
(1, 1, 1, '2024-02-20', 24500.00, 'Financiado', 'Completada', 612.50, 'Cliente muy satisfecho con el vehículo'),
(2, 3, 2, '2024-02-18', 31500.00, 'Contado', 'Completada', 945.00, 'Venta rápida, cliente conocedor'),
(6, 2, 3, '2024-02-22', 44500.00, 'Leasing', 'Completada', 1223.75, 'Venta corporativa para empresa'),
(11, 4, 1, '2024-02-19', 26000.00, 'Financiado', 'Completada', 650.00, 'Primer auto del cliente'),
(16, 9, 4, '2024-02-21', 48000.00, 'Transferencia', 'Completada', 1560.00, 'Venta a empresa constructora');

-- Actualizar vehículos vendidos
UPDATE vehiculos SET vendido = TRUE WHERE id_vehiculo IN (1, 2, 6, 11, 16);
select * From vehiculos;
-- Insertar mantenimientos
select * from mantenimientos;
INSERT INTO mantenimientos (id_vehiculo, tipo_mantenimiento, descripcion, costo, fecha_mantenimiento, proximo_mantenimiento, realizado_por, observaciones) VALUES
(2, 'Preventivo', 'Cambio de aceite y filtros, revisión general', 350.00, '2024-01-20', '2024-07-20', 'Taller Central', 'Vehiculo en buen estado'),
(4, 'Correctivo', 'Reparación de sistema de frenos', 850.00, '2024-01-28', '2024-04-28', 'Taller Especializado', 'Pastillas y discos de freno reemplazados'),
(8, 'Lavado', 'Lavado completo y detailing interior', 150.00, '2024-01-25', NULL, 'Centro de Estética', 'Preparado para exhibición'),
(9, 'Preventivo', 'Cambio de llantas y alineación', 600.00, '2024-02-01', '2024-08-01', 'Taller Central', 'Llanta de repuesto incluida'),
(33, 'Detallado', 'Pulido de pintura y limpieza profunda', 300.00, '2024-02-05', NULL, 'Centro de Estética', 'Mejora apariencia para venta');
-- eliminar lso egistros repeditos que se ecuentran en este insert mantenimientso.
-- Insertar citas/test drives
select * from citas;
INSERT INTO citas (id_cliente, id_vehiculo, id_vendedor, fecha_cita, tipo_cita, estado_cita, observaciones) VALUES
(5, 7, 2, '2024-02-25 10:00:00', 'Test Drive', 'Programada', 'Cliente interesado en Mustang'),
(6, 12, 3, '2024-02-26 15:30:00', 'Consulta', 'Programada', 'Consulta sobre financiamiento'),
(7, 17, 1, '2024-02-24 11:00:00', 'Test Drive', 'Completada', 'Cliente muy interesado, posible compra'),
(8, 21, 4, '2024-02-27 16:00:00', 'Negociación', 'Programada', 'Reunión para negociar precio'),
(10, 25, 5, '2024-02-28 09:30:00', 'Test Drive', 'Programada', 'Empresa interesada en vehículo ejecutivo');



-- _______________________________________________________________________________________________________________________________________


select  i.id_inventario, m.nombre, m.tipo_vehiculo, i.ubicacion, v.estado  from inventario i 
inner join vehiculos v on i.id_vehiculo = v.id_vehiculo
inner join modelos m on v.id_modelo = m.id_modelo;

select * from ventas;
select * from vehiculos;
select * from modelos;

