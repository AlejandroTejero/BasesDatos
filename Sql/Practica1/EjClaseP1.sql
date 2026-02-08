--PRACTICA 1

Ejercicio 1 
select * from estudiantes

Ejercicio 2
select idasignatura, nombre
from asignaturas

Ejercicio 3
select idasignatura, nombre from asignaturas

Ejercicio 4
select asig.nombre as NOMBRE_ASIG, asig.creditos as CREDITOS 
from asignaturas as asig
where creditos > 3


Ejercicio 12
select trim(lower(CorreoElectronico)) 
as Correo
from Estudiantes

Ejercicio 13
select * from Estudiantes
where correoelectronico like '%correo.com'