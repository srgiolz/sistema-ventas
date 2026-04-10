create database tienda;
use tienda;
create table clientes (
id_cliente int auto_increment primary key,
nombre varchar(100),
telefono varchar(20)
);
create table productos(
id_producto int auto_increment primary key,
nombre varchar(100),
precio decimal(10,2),
stock int
);
create table ventas(
id_venta int auto_increment primary key,
id_cliente int,
id_producto int,
cantidad int,
fecha date,
foreign key(id_cliente) references clientes(id_cliente),
foreign key(id_producto) references productos(id_producto)
);
-- Insertar clientes
INSERT INTO clientes (nombre, telefono) VALUES
('Juan Pérez', '123456789'),
('María López', '987654321');
-- Insertar productos
INSERT INTO productos (nombre, precio, stock) VALUES
('Media de compresión', 50.00, 100),
('Silla ergonómica', 150.00, 50);
INSERT INTO ventas (id_cliente, id_producto, cantidad, fecha) VALUES
(1, 1, 2, '2023-04-10'),
(2, 2, 1, '2023-04-11');