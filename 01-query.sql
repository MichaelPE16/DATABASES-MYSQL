create database Autos; 
show databases; 
use Autos;
-- creado tabla
create table autos(
id int, 
nombre varchar(255), 
color varchar(155), 
primary key (id)
);


show create table autos; 
alter table autos modify column id int auto_increment; 

insert into autos(nombre, color) 
values 
("Nissan", "Gris"),
("Toyota", "Rojo");

select * from autos; 
-- Comment that wont be execute

-- SHOW CREATE TABLE  motores; 

create table motores(
id int not null auto_increment, 
nombre varchar(255), 
color varchar(155),
modelo varchar(155), 
primary key (id)
);

-- agregando datos a los atributos de motores

insert into motores(nombre, color, modelo) values ('Suzuky', 'Azul','Veloz');
insert into motores(nombre, color, modelo) values ('Yamaha', 'Rojo','T1');
insert into motores(nombre, color, modelo) values ('Gato', 'Negro','Super');

select * from motores;

alter table autos add column modelo varchar(255);

update autos set modelo = "Sentra" where id = 3;
update autos set modelo = "Camry" where id = 4;

select * from motores where id = 3; -- consultas especificas

select * from autos where nombre = "Honda" and id = 1; 

-- para hacer actializaciones update
update autos set modelo = 'Acord' where id = 1;

select * from autos where id > 2; 

-- elimidando registros

--  from motores where color = "Negro"; esta no seria la manera correcta de hacerlo ya que esto puede eliminar todos los registros de las tablas
-- Al igual si lo hacemos con los update
delete from motores where id = 3; 

-- creando tabla usuarios

create table usuarios(
id int primary key not null, 
name  varchar(155) not null, 
edad int not null,
email varchar(100) not null 
);

select * from usuarios;

alter table usuarios modify column id int auto_increment;


insert into usuarios(name, edad, email) values('Michael', 19, 'michael1@gmail.com');
insert into usuarios(name, edad, email) values('Rafael', 24, 'Rafael1@gmail.com');
insert into usuarios(name, edad, email) values('Ruth', 22, 'Ruth1@gmail.com');
insert into usuarios(name, edad, email) values('Alan',18, 'Alan1@gmail.com');

select * from usuarios where email != 'michael1@gmail.com';
select * from usuarios; 

-- we have a way to limit the amount of elements shown taht command to use is limit

select * from usuarios limit 3; 
select * from usuarios where edad >= 22; 
select * from usuarios where id < 5; 
select * from usuarios where email = "Michael1@gmail.com";
select * from usuarios where id = 1 and edad = 19; 
select * from usuarios where id >= 2 or email = "Michael1@gmail.com";
select * from usuarios where email != "Rafael1@gmail.com";
select * from usuarios where id  between 1 and 3;
select * from usuarios where email like '%gmail%';
-- if i make a consult that has '%gmail' we are refering to all selections that ends with that '%gmail'
select * from usuarios where email like '%gmail';
select * from usuarios where email like 'michael%'; -- this one refers to the ones that starts with the consult
select * from usuarios order by edad asc; -- order the elements ascending or descending edge
select max(edad) as mayor from usuarios ; 
select min(edad) as menor from usuarios ; 
select name, email from usuarios where id < 3 or email ="Michael1@gmail.com"; 
select name as nombre , id as identificador from usuarios where id < 3 or email = "Michael1@gmail.com"; 


create table products(
id int not null auto_increment, 
name varchar(55) not null, 
created_by int not null, -- esta es la que hace referencia a la otra tabla de usuarios
marca varchar(55) not null, 
primary key(id),
foreign key(created_by) references usuarios (id) 
); 

select * from products; 

rename table products to product; 

insert into product (name,created_by, marca ) 
value 
('Mazorca',1,  'Don Julio'),
('Cafe', 1, 'Santo Domingo'),
('Te',2,  'Del valle'), 
('Jugo de naranja',2,  'Rica'), 
('Choco Rica', 1, 'Rica'), 
('Fruti', 3, 'Coca Cola'); 

select * from product; 
select * from product order by created_by; 
-- Join 
select u.id as Identificador, u.email as Email,p.name as Nombre_Producto from usuarios u left join product p on p.created_by = u.id;
select  u.id as Identificador,u.name as Nombre_Usuario, p.name as Nombre_producto from usuarios u right join product p on p.created_by = u.id order by u.id;
select  u.id as Identificador,u.name as Nombre_Usuario, p.name as Nombre_producto from usuarios u inner join product p on p.created_by = u.id order by u.id;
select u.id as Identificador_Usuario, u.name as Nombre_Usuario, p.id as Identificador_Producto, p.name as Nombre_Producto from usuarios u cross join product p; -- aqui no tenemso que aclarar con que atributo sera comparado ya que es un plano o una comparacion carteciana
select count(id) as Cantidad, marca as Marca from product group by marca;
select u.name , count(p.id) as cantidad from product p left join usuarios u on u.id = p.created_by group by p.created_by;
-- Ahora un ejemplo con condicionales: 
select u.name , count(p.id) as cantidad from product p left join usuarios u 
on u.id = p.created_by group by p.created_by
having count(p.id) > 1;


-- creando views xD
create view comparacion_de_tablas as
select count(p.id) as cantidad, u.name as nombre_creador from product p left join 
usuarios u on u.id = p.created_by group by created_by
having count(p.id)>1;
-- Delete tables
drop table motores; 

select * from comparacion_de_tablas;

select * from autos;
select nombre, color, if(color = 'Dorado', 'exclusivo', 'regular') as luxery from autos;

create view vista_paises
as 
select trim(nombre) as name, modelo as model,
(case nombre
when  'honda' then concat(modelo, ' Chino')
when 'Toyota' then concat(modelo, ' Japones')
when 'Nissan' then concat(modelo, ' Coreano')
else 'Indefinido'
end) as Country
from autos;



select * from `autos`.`vista_paises`;
select * from `autos`.`comparacion_de_tablas`;

select * from usuarios;
select * from product;

delimiter $$
create procedure creators()
begin
select u.email as User_Email, p.name Product_Name,
(case u.name
when 'Michael' then concat(u.name, ' ', p.marca)
when 'Rafael' then concat(u.name, ' ', p.marca)
when 'Ruth' then concat(u.name, ' ', p.marca)
when 'Alan' then concat(u.name, ' ', p.marca)
else 'Indefinido'
end) as Prodcut_creator from usuarios u
inner join product p on u.id = p.created_by; 
end;
$$

delimiter @@
create procedure select_(in id_dato int)
begin 
select * from autos where id = id_dato; 
end; 
@@

delimiter $$
create procedure ingresar_(in id_ingresar int)
begin 
update autos set color = 'Morado' where id = id_ingresar; 
end
$$

delimiter $$
create procedure insert_datos_autos (in nombre_ varchar(55), in color_ varchar(55), in modelo_ varchar(55) )
begin 
insert into autos (nombre, color, modelo) values
(nombre_, color_, modelo_); 
end
$$

delimiter $$
create procedure Ingresar_salir(in entrar varchar(55), out salida int)
begin
select count(id) as conteo into salida from autos
where id > 2;
end;
$$




select * from autos; 

call creators();
select * from autos;
call select_(1);

call ingresar_(5);

call insert_datos_autos('Chevrolet', 'Negro', 'Camaro');


call Ingresar_salir('HOla', @nregistros)

select @nregistros;

select * from autos;
delimiter $$
create procedure Modificar_valores(inout valores varchar(55))
begin 
select nombre  into valores  from autos where nombre  = valores;
end;
$$



set @valores = 'Honda';
call Modificar_valores(@valores);
select @valores;






delimiter @@
create procedure Modificar(inout valor varchar(55))
begin
select marca into valor from autos where trim(cast(id as char(4))) = trim(valor);
end;
@@

select * from autos;
set @modificacion = '2';
call Modificar(@modificacion);
select @modificacion;


delimiter $$
create procedure cantidad(inout valor varchar(33))
begin
select count(id) into valor from autos where nombre = valor;
end;
$$

set @valor = 'Honda';
call cantidad(@valor);
select @valor;

-- if condition using sp

delimiter $$
create procedure if_statement(in value_1 int , in value_2 int, in value_operation varchar(15))
begin
	if nombre = 'Honda' then 
		select 'This car is from Japan'; 
    else
		select 'This car is not recognize';
	end if;
end; 
$$

select * from autos;
select concatenacion(nombre,modelo) from autos;
-- funciones

delimiter @@
create function concatenacion(valor1 varchar(255), valor2 varchar(255)) 
returns varchar(255)
deterministic
begin
	declare resultado varchar(255);
    set resultado = concat(valor1, valor2);
	RETURN resultado;
end;
@@


call if_statement(1, 5, 'suma');


create table auditoria(
id int primary key auto_increment, 
usuario varchar(55),
fecha varchar(55), 
accion varchar(55)
);

select * from auditoria;
select * from autos;

insert into autos(nombre, color, modelo) values('Cannan', 'Negro', 'Super');



-- cardinalidad : relaciones que pueden tener una tabla con otra 

-- pegando tablas creadas desde el modelamiento de diagramas sql: 

-- CREATE TABLE IF NOT EXISTS `mydb`.`user` (
--  `id` INT NOT NULL,
--  `username` VARCHAR(16) NOT NULL,
-- `email` VARCHAR(255) NOT NULL,
-- `password` VARCHAR(32) NOT NULL,
--  PRIMARY KEY (`id`),
--  UNIQUE INDEX `username_UNIQUE` (`username` ASC) VISIBLE,





-- example

create table producto(
id int primary key auto_increment, 
producto_name varchar(55), 
precio decimal(4,2)
);


create table ventas(
id int primary key auto_increment, 
id_producto int, 
cantidad int, 
total decimal(8,2),
foreign key (id_producto) references producto (id)
);

drop table ventas;
select * from producto; 
select * from ventas;

insert into producto (producto_name, precio) values
('Hoja', 5.3),
('Cuaderno', 55.45),
('Lapiz', 15.5),
('Libreta', 95.45),
('Grapas', 85.25);

-- trigger for updating new total in ventas
delimiter @@
create trigger total_ventas
before insert on ventas for each row 
begin
set new.total = new.cantidad * (select precio from producto where id = new.id_producto);
end; 
@@

select precio from producto p join ventas v on p.id = v.id_producto;

insert into ventas (id_producto, cantidad) values (6, 1); 
insert into ventas (id_producto, cantidad) values (8, 2); 



