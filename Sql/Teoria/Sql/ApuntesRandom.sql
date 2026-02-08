create table cuenta
(numero_cuenta         char(20),
saldo                   integer);


create table estudiante
(id_estudiante        integer,
nombre_estudiante     char(20),
ciudad_estudiante     char(20),
calle_estudiante      char(20),);

---------------------------
Select * from estudiante "Traeme la tabla entera de estudiantes"
Select nombre_estudiante "Luego de estduiantes seleccioname los nombres"
---------------------------