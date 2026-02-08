--Ejercicios DvdRental

--Ejercicio1
--1. Listar todas las películas en las que el actor con el apellido ’Keitel’ ha actuado.
select film.title 
from film
inner join film_actor on film.film_id = film_actor.film_id
inner join actor on film_actor.actor_id = actor.actor_id
where actor.last_name = 'Keitel'

--Ejercicio2
--Encontrar la cantidad de películas disponibles en cada tienda (mostrar id y ciudad de la tienda).
SELECT store.store_id, city.city, count(film.title)
FROM store
INNER JOIN address ON address.address_id  = store.address_id
INNER JOIN city ON city.city_id = address.city_id
INNER JOIN staff ON staff.store_id = store.store_id
INNER JOIN rental ON rental.staff_id = staff.staff_id
INNER JOIN inventory ON inventory.inventory_id = rental.inventory_id
INNER JOIN film ON film.film_id = inventory.film_id
group by store.store_id, city.city

--Ejercicio3
--Listar las películas alquiladas por clientes y mostrar el título de la película junto con el nombre
--del cliente, incluso si un cliente no ha alquilado ninguna película
select f.title, c.first_name
from film as f
join inventory i on f.film_id = i.film_id
join rental r on i.inventory_id = r.inventory_id
right join customer c on r.customer_id = c.customer_id

--Ejercicio4
--Selecciona el identificador y el nombre de las 10 categorías que contienen más películas en toda la
--colección.
select c.category_id, c.name, count(c.name) as cantidad
from category as c
inner join film_category as fm on c.category_id = fm.category_id
group by c.category_id, c.name
order by cantidad desc
limit 10

--Ejercicio5
--Selecciona el título de las 5 películas que se han alquilado más veces, junto con el número total de
--veces que se ha alquilado cada una 
select f.title, count(r.rental_date) as num_alquileres
from film as f
join inventory i on f.film_id = i.film_id
join rental r on i.inventory_id = r.inventory_id
group by f.title
order by num_alquileres desc
limit 5

--Ejercicio6
--Obtén el nombre y apellidos de los 5 empleados del personal de las tiendas que más alquileres
--han tramitado en todo el histórico de actividad.
select s.first_name,s.last_name, count(r.rental_date)
from staff as s
join store st on s.store_id = st.store_id
join rental r on s.staff_id = r.staff_id 
group by s.first_name,s.last_name
--No hace falta limit 5 pq solo aparecen 2 en la tabla staff, asi que aqui tmb aparecen dos

--Ejercicio7
--Obtén la primera y la última fecha de pago de alquiler registrada en el sistema.
select min(rental_date) as Primera_fecha, max(rental_date) as Ultima_fecha
from rental
--Recordar el modo de fecha, año,mes,dia

--Ejercicio8
--Repite la consulta anterior completando, para la primera y última fecha de pago registradas, el
--nombre y apellidos de los clientes que alquilaron en esas fechas, junto con el título de las películas
--que alquilaron cada uno.
select c.first_name as nombre, c.last_name as apellido, f.title as peliculas_alquiladas
from customer c
join payment p on c.customer_id = p.customer_id
join rental r on p.rental_id = r.rental_id
join inventory i on r.inventory_id = i.inventory_id
join film f on i.film_id = f.film_id
where 
	p.payment_date = (
	select min(p1.payment_date)
	from payment p1
) 
	or p.payment_date = (
	select max(p2.payment_date)
	from payment p2
)
order by p.payment_date


--Ejercicio9
--Selecciona el título, año de estreno y duración de las 3 películas que cuentan con un mayor número
--de actores en su reparto
select f.film_id, f.release_year, f.length, count(a.actor_id) as num_actores
from film as f
join film_actor fa on f.film_id = fa.film_id
join actor a on fa.actor_id = a.actor_id
group by  f.film_id, f.release_year, f.length
order by num_actores desc
limit 3

--Ejercicio10
--Selecciona el identificador de película, título de película y suma total de pago por alquiler de la
--misma de las 10 películas que acumulan un mayor total de pago por su alquiler en todo el histórico
--de actividad.

select f.film_id, f.title, sum(p.amount) as pago_total
from film as f
join inventory i on f.film_id = i.film_id
join rental r on i.inventory_id = r.inventory_id
join payment p on r.rental_id = p.rental_id
group by f.film_id, f.title 
order by pago_total desc
limit 10

--Ejercicio11
--Recupera el nombre y apellido de los managers de las tiendas del grupo.
select distinct(s.first_name), s.last_name
from staff as s
join store st on s.store_id = s.store_id

--Ejercicio12
--Obtén el identificador de película, nombre de categoría y coste de reemplazo de todas las películas
--con un coste de reemplazo de entre 10 y 11 dólares (ambosinclusive)
select f.film_id, c.name, f.replacement_cost
from category as c
join film_category fc on c.category_id = fc.category_id
join film f on fc.film_id = f.film_id
where f.replacement_cost >= 10 and f.replacement_cost <= 11

--Ejercicio13
--Mostrar nombre y apellido de todos los clientes con la cantidad de películas alquiladas por cada
--uno de ellos
select c.first_name, c.last_name, count(r.rental_date)
from customer as c
join rental r on c.customer_id = r.customer_id
group by c.first_name, c.last_name
order by c.first_name

--Ejercicio14
--Mostrar los títulos de las películas alquiladas por un cliente con un nombre específico (’Ruth
--Martinez’), ordenadas por fecha de alquiler.
select f.title
from film as f
join inventory i on f.film_id = i.film_id
join rental r on i.inventory_id = r.inventory_id
join customer c on r.customer_id = c.customer_id 
where c.first_name = 'Ruth' and c.last_name = 'Martinez'

--Ejercicio15
--Encontrar la cantidad total de pagos realizados por cada cliente.
select c.first_name, c.last_name, count(p.payment_id)
from customer as c
join payment p on c.customer_id = p.customer_id
group by c.first_name, c.last_name

--Ejercicio 19
select store.store_id, address.address, city.city, count(inventory.film_id)
from store
left join address on store.address_id = address.address_id
left join city on address.city_id = city.city_id
left join customer on address.address_id = customer.address_id
full join rental on customer.customer_id = rental.customer_id
left join inventory on rental.inventory_id = inventory.inventory_id
group by store.store_id,address.address, city.city
