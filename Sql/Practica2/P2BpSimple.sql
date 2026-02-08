--Ejercicio BpSimple

--Ejercicio1
--Listar nombre y apellido de los clientes junto con la fecha de las órdenes realizadas.
select customer.fname, customer.lname, orderinfo.date_placed
from customer
inner join orderinfo on customer.customer_id = orderinfo.customer_id

--Ejercicio2
--Mostrar los productos junto con la cantidad vendida en cada órden.
select item.item_id, item.description, orderline.orderinfo_id, orderline.quantity
from item
inner join orderline on item.item_id = orderline.item_id

--Ejercicio3
--Mostrar título, nombre, y apellidos de cada cliente junto con las descripción de los productos que han comprado.
select customer.title, customer.fname, customer.lname, item.description
from customer
inner join orderinfo on customer.customer_id = orderinfo.customer_id
inner join orderline on orderinfo.orderinfo_id = orderline.orderinfo_id
inner join item on orderline.item_id = item.item_id

--Ejercicio4
--Mostrar la descripción de los productos con su cantidad en stock (siempre que estén disponibles) y el "potencial beneficio de su venta".
select i.item_id, i.description, s.item_id as stock_disponible,
s.quantity * (i.sell_price - i.cost_price) as profit
from item as i
inner join stock as s on i.item_id = s.item_id

--Ejercicio 5
--Recoge información acerca del código de barras de cada producto.
select  b.item_id, i.description, b.barcode_ean
from item as i
inner join barcode as b on i.item_id = b.item_id

--Ejercicio6
--Mostrar clientes (nombre, apellidos) junto con cuántas órdenes han hecho, para aquellos que han realizado más de una orden.
select customer.customer_id, customer.fname, customer.lname, count(orderinfo.customer_id)
from customer
inner join orderinfo on customer.customer_id = orderinfo.customer_id
group by customer.customer_id, customer.fname, customer.lname
--Para que solo salgan los que hayan hecho > 1 orden:
having count (orderinfo.customer_id) > 1;

--Ejercicio7
--Mostrar el producto (descripción) de los que no se han realizado ningun pedido.
select item.item_id, item.description, orderline.orderinfo_id
from item 
left join orderline on item.item_id = orderline.item_id
where orderline.orderinfo_id is null
 
--Ejercicio8
--Muestra los clientes (nombre, apellido) que han comprado el producto "Linux CD"
select customer.fname, customer.lname 
from customer
inner join orderinfo on customer.customer_id = orderinfo.customer_id
inner join orderline on orderinfo.orderinfo_id = orderline.orderinfo_id
where orderline.item_id = 3

--Otra forma seria 
--Muestra los clientes (nombre, apellido) que han comprado el producto "Linux CD"
select customer.fname, customer.lname 
from customer
inner join orderinfo on customer.customer_id = orderinfo.customer_id
inner join orderline on orderinfo.orderinfo_id = orderline.orderinfo_id
inner join item on orderline.item_id = item.item_id
where item.description = 'Linux CD'

--Ejercicio9
--Selecciona todos los pedidos (tabla orderinfo) que han sido creados por la cliente ’Ann Stones’.
select orderinfo_id
from orderinfo 
where orderinfo.customer_id = 8 --Ya que el customer_id de Ann Stones es 8

--Ejercicio10 (REVISAR)
--Selecciona la descripción, precio de coste y código de barras de todos los items del almacén.
select item.item_id, item.description, item.cost_price, barcode.barcode_ean
from item
inner join stock on item.item_id = stock.item_id
right join barcode on stock.item_id = barcode.item_id
where item.description is not null

--Ejercicio11
--Obtén el identificador de item, descripción, precio de coste y total de veces que ha sido solicitado por pedido (tabla orderline) cada item
select item.item_id, item.description, item.cost_price, count(orderline.item_id)
from item
inner join orderline on item.item_id = orderline.item_id
group by item.item_id

--Ejercicio12
--Repite la consulta anterior para recuperar solo aquellos items para los que quedan existencias en
--el almacén.
select item.item_id, item.description, item.cost_price, count(orderline.item_id)
from item
inner join orderline on item.item_id = orderline.item_id
inner join stock on item.item_id = stock.item_id
group by item.item_id
order by item.item_id asc

--Ejercicio13
--Obtén el identificador de item, descripción y precio de coste de todos aquellos items para los que no hay existencias en el almacén
select item.item_id, item.description, item.cost_price
from item
left join stock on item.item_id = stock.item_id --Para coger todos los items, hasta los que no estan en stock
--Ahora filtro y me quedo solo con los que no estan
where stock.item_id is null

--Ejercicio14
-- Obtén el identificador de pedido, fecha de registro de pedido, gastos de envío y número total de
--items enviados de todos los pedidos con gastos de envío superiores a 2 dólares y que contengan
--más de 2 items.

select orderinfo.orderinfo_id, orderinfo.date_placed, orderinfo.shipping, sum(orderline.quantity)
from orderinfo
inner join orderline on orderinfo.orderinfo_id = orderline.orderinfo_id
group by orderinfo.orderinfo_id
having orderinfo.shipping > 2 and sum(orderline.quantity) > 2

--Ejercicio15
--Recupera el identificador de pedido, identificador de item y cantidad solicitada de todos los pe-
--didos que incluyen productos de los que en este momento no hay existencias en almacén.
select orderline.orderinfo_id, orderline.item_id, orderline.quantity
from orderline
inner join stock on orderline.item_id = stock.item_id
where stock.quantity is null

--Ejercicio16
--Recupera el identificador de pedido, identificador de cliente, nombre, apellido, identificador de
--producto y cantidad de producto solicitada de todos los pedidos que incluyen productos de los
--que en este momento no hay existencias en almacén.
select customer.fname, customer.lname, orderinfo.orderinfo_id, orderinfo.customer_id, 
orderline.item_id, orderline.quantity
from customer
inner join orderinfo on customer.customer_id = orderinfo.customer_id
inner join orderline on orderinfo.orderinfo_id = orderline.orderinfo_id
inner join item on orderline.item_id = item.item_id
left join stock on item.item_id = stock.item_id
where stock.quantity is null

--Ejercicio17
--Selecciona el identificador de cliente y número total de pedidos por cliente de todos los clientes cuyo código postal comienza por BG4
select customer.customer_id, count(orderinfo.customer_id)
from customer
inner join orderinfo on customer.customer_id = orderinfo.customer_id
where customer.zipcode like 'BG4%'
group by customer.customer_id

--Ejercicio18
--Muestra la descripción de los productos y el número de veces que se han vendido, siempre que la venta supere las 2 unidades.
select item.description, count(orderline.item_id)
from item
inner join orderline on item.item_id = orderline.item_id
group by item.description
having count(orderline.item_id) > 2

--Ejercicio19
--Obtener el nombre y el apellido de los clientes que han realizado un pedido en el mes de marzo
--del año 2004.
select customer.fname, customer.lname
from customer
inner join orderinfo on customer.customer_id = orderinfo.customer_id
where EXTRACT(YEAR FROM orderinfo.date_placed) = 2004 and
EXTRACT(MONTH FROM orderinfo.date_placed) = 03

--Ejercicio20
--Obtener la descripción de los artículos que tienen un stock inferior a 5 unidades.
select item.description 
from item
inner join stock on item.item_id = stock.item_id
where stock.quantity < 5

--Ejercicio21
--Obtener el importe total (precio de venta * cantidad vendida) de los pedidos realizados por cada
--cliente (id, nombre y apellido), ordenado por id.
select customer.customer_id, customer.fname, customer.lname, 
sum(item.sell_price * orderline.quantity) as importe_total
from customer
inner join orderinfo on customer.customer_id = orderinfo.customer_id
inner join orderline on orderinfo.orderinfo_id = orderline.orderinfo_id
inner join item on orderline.item_id = item.item_id
group by customer.customer_id

--Ejercicio22
--Mostrar la descripción de cada producto junto con el total de ventas de cada uno y ordenar todos
--los artículos por número de ventas (incluídos los no vendidos que aparecerán al principio)
select item.description, count(orderline.item_id) as numero_ventas
from item
left join orderline on item.item_id = orderline.item_id
left join orderinfo on orderline.orderinfo_id = orderinfo.orderinfo_id
group by item.description
order by numero_ventas asc

--Ejercicio23
--Muestra el importe total (sell_price ∗ quantity) obtenido en cada mes con cada uno de los produc-
--tos vendidos.
select item.description, (item.sell_price * orderline.quantity) as importe_total,
extract(month from orderinfo.date_placed) as mes
from item 
inner join orderline on item.item_id = orderline.item_id 
inner join orderinfo on orderline.orderinfo_id = orderinfo.orderinfo_id
order by mes

--Ejercicio24
--Obtener el cliente que ha realizado el pedido más caro por cada artículo junto con el importe total.
select customer.fname,item.item_id, max(item.sell_price * orderline.quantity) as cantidad
from customer
inner join orderinfo on customer.customer_id = orderinfo.customer_id
inner join orderline on orderinfo.orderinfo_id = orderline.orderinfo_id
inner join item on orderline.item_id = item.item_id
group by customer.fname, item.item_id
order by item.item_id asc

--Ejercicio25
--Obtener el número de artículos total vendidos cada mes.
SELECT EXTRACT(MONTH FROM orderinfo.date_placed) AS mes, COUNT(orderline.item_id) AS numero_articulos
FROM orderline
INNER JOIN item ON orderline.item_id = item.item_id
INNER JOIN orderinfo ON orderline.orderinfo_id = orderinfo.orderinfo_id
GROUP BY mes
ORDER BY mes;

--Ejercicio26
-- Obtener los datos de los clientes y de los pedidos que han realizado, en una sola tabla (empleando NATURAL JOIN).
select customer.fname, customer.lname, orderinfo.orderinfo_id
from customer
natural join orderinfo

--Ejercicio27
--Muestra los productos (descripción) que sólo se han vendido en un pedido junto a la orden de pedido en la que han sido comprados
select item.description, orderline.quantity, orderline.orderinfo_id 
from item
inner join orderline on item.item_id = orderline.item_id
group by item.description, orderline.quantity, orderline.orderinfo_id
having count(orderline.orderinfo_id) = 1  

--Ejercicio28
--Muestra el ranking de los 5 items con los que se ha ganado más dinero: indica id item, descripción y beneficios (cantidad ganada).
select item.item_id, item.description, 
sum((item.sell_price - item.cost_price) * orderline.quantity) as beneficios
from item
inner join orderline on item.item_id = orderline.item_id
group by item.item_id
order by beneficios desc
limit 5

--Ejercicio29
--Muestra el ranking de los 5 mejores clientes: mostrar id cliente, nombre, apellido y cantidad gastada.
select customer.customer_id, customer.fname, customer.lname, sum(orderinfo.shipping) as cantidad_gastada
--Pongo sum pq ann stones tiene dos pedidos, y uno uno cada persona
from customer
inner join orderinfo on customer.customer_id = orderinfo.customer_id
group by customer.customer_id, customer.fname, customer.lname
order by cantidad_gastada desc

--Ejercicio30
-- Muestra el precio de envío (shipping) para cada ciudad de destino del pedido, incluídas las ciudades a las que aún no hay envíos
select customer.town, sum(orderinfo.shipping) as coste
from customer
left join orderinfo on customer.customer_id = orderinfo.customer_id
group by customer.town
order by coste

--Ejercicio 31
--Muestra los clientes (nombre y apellidos) que hayan realizado pedidos a partir de la fecha ’2004-
--07-20’.
select customer.fname, customer.lname, orderinfo.orderinfo_id
from customer
inner join orderinfo on customer.customer_id = orderinfo.customer_id
where orderinfo.date_placed >= '2004-07-20'

--Ejercicio32
--Obtener todos los datos del cliente que ha realizado más pedidos.
select customer.customer_id from customer
inner join orderinfo on customer.customer_id = orderinfo.customer_id
group by customer.customer_id
having count(customer.customer_id) > 1

--Ejercicio33
--Obtener todos los artículos en stock que nunca se han vendido, pero cuyo código de barras ha sido registrado.
select item.description from item
right join stock on item.item_id = stock.item_id
inner join barcode on stock.item_id = barcode.item_id
--Hasta hora estan todos los articulos en stock que tienen codigo de barras
--Para ver si sunca se han vendido, comparamos con orderline
left join orderline on item.item_id = item.item_id
where orderline.item_id is null

--------------------------------------------
--Ejercicio34
--Clientes (nombre, apellido) que han comprado productos con un precio de venta superior al promedio.
select distinct(c.fname), c.lname
from customer as c
inner join orderinfo o on c.customer_id = o.customer_id
inner join orderline ol on o.orderinfo_id = ol.orderinfo_id
inner join item i on ol.item_id = i.item_id
where i.sell_price > (
	select avg(i.sell_price)
	from item as i
)

--Ejercicio35
--Productos que se han vendido al menos 1 vez y con existencias agotadas en el almacén.
--Productos que se han vendido al menos 1 vez y con existencias agotadas en el almacén.
select i.description
from item as i
join orderline ol on i.item_id = ol.item_id --Productos que al menos se han vendido una vez
join stock s on i.item_id = s.item_id --Productos que estan en el almacen
--De momento tenemos vendidos y con existencias, queremos sin existencias:
where s.quantity = 0 --Productos sin existencias


--Ejercicio36
--Productos que no se han vendido en ninguna orden y tienen una cantidad en stock de al menos 10 unidades.
select i.description, s.quantity, count(ol.item_id) as cantidad_vendida
from item as i
--Para ver que no se han vendido en ninguna order
left join orderline ol on i.item_id = ol.item_id
--Para ver lo que si tienen stock
join stock s on i.item_id = s.item_id
group by i.description,s.quantity, ol.item_id
having count(ol.item_id) = 0 and s.quantity >= 10

--mas sencillo
--Productos que no se han vendido en ninguna orden y tienen una cantidad en stock de al menos 10 unidades.
select i.item_id, ol.item_id, s.quantity
from item as i
left join orderline ol on i.item_id = ol.item_id
inner join stock s on i.item_id = s.item_id
where ol.item_id is null and s.quantity >= 10
