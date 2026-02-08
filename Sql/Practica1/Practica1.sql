--> PRÁCTICA 1


--EJERCICIOS UNIVERSIDAD
--Ejercicio 1

--Ejercicio 2
select * from Estudiantes
--Ejercicio 3
select idasignatura,nombre from asignaturas
--Ejercicio 4
select nombre from asignaturas where creditos > 3
--Ejercicio 5
select nombre,edad from estudiantes where edad > 21
--Ejercicio 6
select nombre from estudiantes where apellido = 'Martinez'
--Ejercicio 7
select nombre as ASIGNATURAS from asignaturas
--Ejercicio 8
select upper(nombre) as Nombre, upper(correoelectronico) as Correo
from estudiantes
--Ejercicio 9
select avg(notanumerica) as Promedio from matriculas 
where idasignatura = 3003
--Ejercicio 10
select idasignatura, count(matriculas) as Estudiantes_Matriculados
from matriculas
group by idasignatura
order by Estudiantes_Matriculados desc
--Ejercicio 11
select A.nombre from asignaturas as A
where A.semestre = 1 
order by A.creditos desc
limit 1
--Ejercicio 12
select trim(lower(correoelectronico)) as correo
from estudiantes
--Ejercicio 13
select nombre as Nombre, correoelectronico as correo
from estudiantes
where correoelectronico like '%correo.com'
--Ejercicio 14
select nombre as nombre, edad as edad
from estudiantes
order by edad desc
--Ejercicio 15
select avg(edad) as edadpromedio
from estudiantes
--Ejercicio 16
select nombre, apellido
from profesores
where nombre like 'A%' or nombre like '%I'
--Ejercicio 17
select count(edad)
from estudiantes
group by edad
having count(edad) = 1
--Ejercicio 18 
--(Esta mal, deben salir las edades unicas, es decir 21,21,22,23,23 = sale 21,22,23. No solo 22)
select edad from estudiantes
group by edad
having count(edad) = 1
--Ejercicio 18 (profe + facil yo creo y bien hecho)
select distinct Edad as edades_unicas
from Estudiantes

-----
select distinct Edad, count(edad) as edades_unicas
from Estudiantes
group by edad
--Si usas el count te obliga a usar el group by, asi sale el numero de estudiantes con esas edades
-----
--Ejercicio 19
select matricula from matriculas
where fechamatriculacion = '2023-01-17'
--Ejercicio 20
select fechamatriculacion, matricula 
from matriculas
where idasignatura = 3003
--Ejercicio 21
select nombre, apellido, correoelectronico 
from profesores
where correoelectronico like '%l%' or correoelectronico like '%j%'
--Ejercicio 22
select nombre, apellido from estudiantes
where apellido like '%ez'
--Ejercicio 23
select nombre, creditos * 25 as horasdedicacion
 from asignaturas
--Ejercicio 24
select matricula, avg(notanumerica)
from matriculas
group by matricula
having count(idasignatura) > 1
--Ejercicio 25
select matricula, idasignatura, 
fechamatriculacion, age(current_date, fechamatriculacion) as tiempo
from matriculas


--EJERCICIOS BPSIMPLE
--Ejercicio 1

--Ejercicio 2
select * from item
--Ejercicio 3
select town, lname from customer
--Ejercicio 4
select town, lname as LastName from customer
--Ejercicio 5
select town, lname as LastName from customer
order by town
--Ejercicio 6
select town, lname as LastName from customer
order by town desc
--Ejercicio 7
select distinct town, lname as LastName 
from customer
order by town desc
--Ejercicio 8
select i.description, i.cost_price * 100 as precio_centavos
from item as i
--Ejercicio 9
select town, lname, fname from customer
where town like 'Bingham'
--Ejercicio 10
select town, lname, fname from customer
where town = 'Bingham' or town = 'Nicetown'
and title = 'Mr'
--Ejercicio 11
select customer_id, fname, lname 
from customer
where customer_id >= 5 and customer_id <= 9
--Ejercicio 12
select fname, lname from customer
where fname like 'D%'
--Ejercicio 13
select fname, lname from customer
where fname like '_a%'
--Ejercicio 14
select fname, lname from customer
where lname like '%o%'
--Ejercicio 15
select * from item
where cost_price > 7 
limit 3
--Ejercicio 16
select * from customer
where phone is null
--Ejercicio 17
select distinct customer_id from orderinfo
--Ejercicio 18
select customer_id from orderinfo
group by customer_id
having count(customer_id) = 1
--Ejercicio 19
select round((sum(sell_price - cost_price) * 533),1) as Beneficio
from item
--Ejercicio 20 (No entrará algo asi)
select description,sell_price, width_bucket(sell_price,0,30,5) as como_de_caro_Es
from item
--Ejercicio 21
select customer_id, count(customer_id) as Pedidos 
from orderinfo
group by customer_id
having count(customer_id) > 1
--Ejercicio 21 (Profe)
select customer_id, count(*) as N_Pedidos_Cliente 
from orderinfo
group by customer_id
having count(*) > 1 -- Puedes poner en * = customer_id, pero no puedes poner el N_Pedidos_Cliente