--Uso count y extract

select matricula, extract(year from FechaMatriculacion) as año_matriculacion
from matriculas

----------------------

select matricula, extract(month from FechaMatriculacion) as año_matriculacion
from matriculas

----------------------

select count(fechamatriculacion) as MatriculasEnero 
from matriculas
where extract(month from fechamatriculacion) = 1
-- El extract no se puede refferir a el con un alias en count,where o group. tienes que poner el nombre normal.

-----

select count(*), idasignatura
from matriculas
group by idasignatura

----

--Nota promedio de cada de asignatura

select idasignatura, avg(notanumerica) as nota_media
from matriculas
group by idasignatura

---BPSIIMPLE

--Pedidos de cliente

select customer_id ,count(*)
from orderinfo
group by customer_id

--Cuantos productos diferentes fueron pedidos en casa orden

select orderinfo_id as Pedido,count(distinct(item_id)) as Items_diferentes
from orderline
group by orderinfo_id