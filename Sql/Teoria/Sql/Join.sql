
INNER JOIN
--Aparecen los que coinciden en ambas tablas

-- Mostrar la cantidad de cada producto en stock juno con su descripcion y precio de venta 
select item.description, item.sell_price, stock.quantity
from item --Ponemos el primer select
inner join stock on item.item_id = stock.item_id
--Join relacion las dos tablas, y lo agrupa por el on... ahi agrupa lo que se repite


-- Mostrar los pedidos y sus productos correspondiente con la cantidad pedida para cada orden
-- (pedidos,productos,cantidad pedida --> palabras clave (orderinfo,item,orderline))
select orderinfo.orderinfo_id, item.description, orderline.quantity
from orderinfo --Aqui ponemos el primer select
--Necesitamos dos inner, ya que de orderinfo a item hay que pasar por orderline
inner join orderline on orderinfo.orderinfo_id = orderline.orderinfo_id --Relacion entre ambas tablas (orderinfo_id)
inner join item on orderline.item_id = item.item_id --Siendo item_id lo que relaciona ambas tablas

------------------

LEFT JOIN
--Izq la que pone al lado del from (dsp del inner join,left join...)
--Igual que el join pero en este caso si no hay coincidencias tbm aparecen los que no coinciden de la tabla de la izq, aparecen como null
SELECT item.item_id, item.description, stock.quantity
FROM item
LEFT JOIN stock ON item.item_id = stock.item_id
--Si queremos que solo salgan los que son null
where stock.quantity is null

RIGHT JOIN
--Igual que el left pero con la tabla derecha (Recordar que la de la izq es la que esta en el from)
SELECT item.item_id, item.description, stock.quantity
FROM item
RIGHT JOIN stock ON item.item_id = stock.item_id


-------------Sale igual para casi todas o todas las tablas por los datos que tenemos

-- Mostrar todas las asignaturas y los nombres de profesores que las imparten
select asignaturas.nombre, profesores.nombre
from asignaturas
inner join profesores on asignaturas.idprofesor = profesores.idprofesor

-- Mostrar todas las asignaturas y los nombres de profesores que las imparten, incluyendo las que no tienen profesor
select asignaturas.nombre, profesores.nombre
from asignaturas
left join profesores on asignaturas.idprofesor = profesores.idprofesor --Todas tienen profesor por eso sale asi

-- Mostrar todas las asignaturas y los nombres de profesores que las imparten, incluyendo las que 
--profesores que no imparten ninguna asignatura
select asignaturas.nombre, profesores.nombre
from asignaturas
right join profesores on asignaturas.idprofesor = profesores.idprofesor --Sale asi por las tablas

-- Mostrar todas las asignaturas y los nombres de profesores que las imparten, incluyendo
--los profes sin asignaturas asignadas y ademas las asignaturas sin profesores
select asignaturas.nombre, profesores.nombre
from asignaturas
full join profesores on asignaturas.idprofesor = profesores.idprofesor --Sale asi por las tablas

NATURAL JOIN

-- Todos los estudiantes junto a la asginaturas q estas matricvulados
select *
from estudiantes
natural join matricula  s
-- Todos los estudiantes junto a la asginaturas q estas matricvulados (ES LO MISMO QUE ANTES)
select *
from estudiantes
INNER JOIN matriculas on estudiantes.matricula = matriculas.matricula

-- Todos los estudiantes junto a la asginaturas q estas matriculados
-- Incluye estduiantes sin asignaturas matriculadas
select *
from estudiantes
left JOIN matriculas on estudiantes.matricula = matriculas.matricula

-- Todos los estudiantes junto a la asginaturas q estas matriculados
-- Incluye estduiantes sin asignaturas matriculadas
select *
from estudiantes
natural left join matriculas

-- Todos los estudiantes junto a la asginaturas q estas matriculados
-- Incluye estduiantes sin asignaturas matriculadas
select *
from estudiantes
natural join matriculas
natural join asignaturas
--Como no estan relacionadas no sale ningun datos, habria que pasar por otra relacion que las una
--Mirar el de las diapos de stock y barcode que si funciona, ver si es pq estan relacionadas?  

--------
CROSS JOIN

-- Comparar todos los productos en stock con los clientes para ver las combinaciones de venta
select stock.item_id, stock.quantity, customer.fname, customer.lname
from stock
cross join customer --Combinaciones posibles de la tabla de la izq con la tabla de la derecha

-----------

-- Mostrar clientes que al menos han realizado un pedido
select fname,lname
from customer
where customer_id in (select customer_id from orderinfo) -- Linea importante, ver que foreing key pertenece a ambas tablas

-- Mostrar clientes que al menos han realizado un pedido
select fname,lname
from customer
--where customer_id in (select customer_id from orderinfo) 
inner join orderinfo on customer.customer_id = orderinfo.customer_id -- Este muestra todo, el where quita si se repite

-- Mostrar clientes que al menos han realizado un pedido
select distinct fname,lname
from customer
--where customer_id in (select customer_id from orderinfo) 
inner join orderinfo on customer.customer_id = orderinfo.customer_id 
-- Ahora ya es igual al where

-----CHUNGA

-- Estudiantes con nota mayor al promedio (average) de notas de su asignatura
select nombre, apellido
from estudiantes
where matricula in (
	select matricula
	from matriculas
	where notanumerica > (
		select avg(notanumerica)
		from matriculas
		where idasignatura = matriculas.idasignatura
	)
)

-- Consejo: Leer de abajo arriba , bloque por bloque para ir viendo que devuelve cada cosa


-- Estudiantes que no estan matriculados en ninguna asignatura
select nombre,apellido 
from estudiantes
where not exists (
	select *
	from matriculas
	where estudiantes.matricula = matriculas.matricula
)
-- sale asi ya que todos estan matrivulados en alguna

-- Estudiantes que no estan matriculados en alguna asignatura
select nombre,apellido 
from estudiantes
where exists (
	select *
	from matriculas
	where estudiantes.matricula = matriculas.matricula
)


-- Estudiantes que no estan matriculados en alguna asignatura
select nombre,apellido 
from estudiantes
where matricula in (
	select matricula
	from matriculas
)

--Prueba de select x
select 0 --Para que se rellene la fila si es que existe
from matriculas


------

-- Calcular el total de pedidos de cada cliente y mostrar solo aquellos con mas de pedido
select customer.fname, customer.lname, pedidos.Total_pedidos
from customer
join (select customer_id, count(*) as total_pedidos
		from orderinfo 
		group by customer_id
	 ) as pedidos
on customer.customer_id = pedidos.customer_id
where total_pedidos > 1 -- PAra que salga los mayores que uno
-- Necesitamos renombrear, sino no podremos hacer el anidado, ya que donde pone pedidos era orderinfo
-- pero no existe ya al hacer el anidado, por eso renombramos

--Siemore que creas una tbala al vuelo con join tiene que renombrarla


-- Calcular el total de pedidos de cada cliente y mostrar solo aquellos con mas de pedido
select customer.fname, customer.lname, pedidos.Total_pedidos
from customer
natural join (select customer_id, count(*) as total_pedidos
		from orderinfo 
		group by customer_id
	 ) as pedidos
where total_pedidos > 1 
-- El natural funbcjona pq tienen los mismos nombres y los mismo valores