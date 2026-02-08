create view Estudiantes_MediasNotas as
select e.Matricula, e.nombre, e.apellido, avg(m.notanumerica)
from estudiantes as e
join matriculas m on e.matricula = m.matricula
group by e.Matricula, e.nombre, e.apellido

--En otra query
select * from estudiantes_mediasnotas

----

-- Tabla base para los medios
create table media (
	media_id SERIAL Primary key,
	title VARCHAR(255),
	release_year int
);

-- Tablas heredadas	
create table dvd (
	region_code int
) inherits (media);

create table blu_ray (
	resolution varchar(50)
) inherits (media);


-- Insertamos ejemplos
insert into dvd (title,release_year, region_code)
values ('Matrix', '1999', '1');

insert into blu_ray (title,release_year, resolution)
values ('Avatar', '2010', '4k');

--- en otra query 
select * from dvd
select * from blu_ray


--- Creacion de roles para profesor y estudiantes
create role profesor;
create role estudiante;

-- Permisos 
grant select, insert, update on matriculas to profesor;
grant select on matriculas to estudiante;


-- Usuarios
create user david_profesor with password 'profesor123';
create user alberto_estudiante with password 'estudiante123';

grant profesor to david_profesor;
grant profesor to alberto_estudiante;

-- Como borrar un empleado (por employee_id)
delete from employees 
where employee_id = 3;

-- Seleccion de un role
select * from pg_roles
where rolname = 'employee_role'


