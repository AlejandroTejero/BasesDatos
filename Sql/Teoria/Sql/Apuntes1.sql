ALTER TABLE item
ADD COLUMN brand VARCHAR(64) NOT NULL DEFAULT 'Unknown'
- Añadir columna nueva, para que no salga vacia le agregamos un valor por defecto 'Unknown'

---------------------------------
select * from item
- Vemos resultado

---------------------------------
UPDATE item
SET brand = 'Hasbro'
WHERE item_id = 1
- Actualizamos el brand del item 1 a hasbro

---------------------------------
select description from item
- Muestra la columna description

---------------------------------
select costr_price * 100 as cost_price_cents
from item

---------------------------------
select item.cost_price, orderline.quantity
from item, orderline
limit 3 --Coge solo 3 items

---------------------------------
select i.cost_price, ord.quantity
from item as i, orderline as ord --Por si el nombre es muy largo

---------------------------------
select i.cost_price, ord.quantity, i.cost_price + ord.quantity as nuevacolumna
from item as i, orderline as ord

---------------------------------

select item.cost_price, orderline.quantity
from item, orderline
where cost_price < 3 --Los que el coste sea < 3
limit 5 --Coge solo 3 items

---------------------------------
select i.cost_price, ord.quantity
from item as i, orderline as ord
where i.cost_price < 3 and i.cost_price > 1 --Los que el coste sea 1 < i.cost_price < 5
limit 5 --Coge solo 3 items

----------------------------------
select i.description, lower(i.description), upper(i.description)
from item as i
limit 10

---------------------------------
select i.description, Upper(i.description)
from item as i
where i.description like '%o%'
limit 10

---------------------------------
select count(item_id)
from item

---------------------------------
select sum(quantity)
from orderline

---------------------------------
select * from item
order by cost_price

---------------------------------
select * from item
order by item_id desc

---------------------------------
select item_id, cost_price from item
group by item_id

---------------------------------
alter table item
drop column brand

---CLASE 2
