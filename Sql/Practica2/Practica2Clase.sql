--Ejercicios BpSimple
--Ejercicio 26
select customer.*, orderinfo.*, orderline.quantity
from customer
natural join orderinfo
natural join orderline
natural join item

--Ejercicio 27
select item.description, orderline.orderinfo_id
from item
join orderline on item.item_id = orderline.item_id
where item.item_id in (
	select count(*)
	from orderline
	group by orderline.item_id
	having count(*) = 1
)
order by item.description desc
-- Si utilizas in,exits,not exists, not in,solo puedes poner un valor en el select de la subconsulta
-- En este solo se puede hacer por subconsultas
-- Si te pide datos de diferentes tablas mas una agregacion no podemos hacerlo sin Subconsulta
-- Si solo tuviesemos un dato en el select si podremos hacerlo con group y having

--Ejercicios BpUniversidad
-- Ejercicio 17
select asignaturas.nombre, count(matriculas.matricula)
from asignaturas
left join matriculas on asignaturas.idasignatura = matriculas.idasignatura
group by asignaturas.nombre
having count(matriculas.matricula) > 0


--Ejercicios DVDRental
--Ejercicio 1
select film.title, film_actor.actor_id, actor.last_name
from film
inner join film_actor on film.film_id = film_actor.film_id
inner join actor on film_actor.actor_id = actor.actor_id
where actor.last_name = 'Keitel'
--No pueddes hacer un natural por auqnue compartan el film_id, uno es integer y otro smallint


--Ejercicio 22
select actor.first_name, actor.last_name, film.title, category.name
from actor
join film_actor on actor.actor_id = film_actor.actor_id
join film on film_actor.film_id = film.film_id
join film_category on film.film_id = film_category.film_id
join category on film_category.category_id = category.category_id
where film_category.category_id in (
	select distinct category_id
	from film_category
	group by category_id
	having count(distinct film_id) > 1
)

--Ejercicio 31
select fa.film_id, pelis_ingles.title, count(fa.actor_id) as n_actores
from film_actor as fa
inner join (
	select film_id, title
	from film
	inner join language on film.language_id = language.language_id
	where language.name = 'English'
) as pelis_ingles
on fa.film_id = pelis_ingles.film_id
group by fa.film_id, pelis_ingles.title
order by n_actores desc
limit 10

--Otra forma de hacer lo mismo pero mas sencillo
select fa.film_id, film.title, count(fa.actor_id) as n_actores
from film_actor as fa
join film on fa.film_id = film.film_id
join language on film.language_id = language.language_id
where language.name = 'English'
group by fa.film_id, film.title
order by n_actores desc
limit 10

-- Ejercicio 35
select max(amount), min(amount), staff.first_name, staff.last_name
from payment
join staff on payment.staff_id = staff.staff_id
where staff.first_name = 'Jon' and staff.last_name = 'Stephens'
group by staff.first_name --Pq tenemos agragacion, count,min,max...
--Group by al final siempre


--otra forma
select max(amount), min(amount)
from payment
join (
	-- Tabla al vuelo ya filtrada por Jon Stephens
	select *
	from staff
	where staff.first_name = 'Jon' and staff.last_name = 'Stephens'
) as staff_jon
on payment.staff_id = staff_jon.staff_id

---- Un poco mejor
select max(amount), min(amount), staff_jon.first_name
from payment
join (
	-- Tabla al vuelo ya filtrada por Jon Stephens
	select *
	from staff
	where staff.first_name = 'Jon' and staff.last_name = 'Stephens'
) as staff_jon
on payment.staff_id = staff_jon.staff_id
group by staff_jon.first_name


--Ejercicio 30
select sum(pa.amount), cou.country
from payment as pa
join customer as cu on pa.customer_id = cu.customer_id
join address as ad on cu.address_id = ad.address_id
join city as ci on ad.city_id = ci.city_id
join country as cou on ci.country_id = cou.country_id
group by cou.country
order by sum(pa.amount) asc
limit 5