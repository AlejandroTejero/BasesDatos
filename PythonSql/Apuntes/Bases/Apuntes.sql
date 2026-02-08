-- Apuntes por si acaso
Usar el: if not exists
Al introducir valores en una tabla con insert, las fechas van con '' tbm
salary NUMERIC(8,2)  , NUMERO DE MAX 8 VALORES, CON DOS COMAS
INSERT si quieres meter TODOS los valores de un objeto en una tabla, es decir si tienes ya item, meter un item nuevo
UPDATE si quieres meter UN UNICO valor en la tabla, si por ejemplo has creado una columan nueva, para relllenarla


-- Asignar role a usuario, ambas formas son correctas:
-- Opcion 1
CREATE USER employee_user
with password 'securepassword123'
INHERIT IN ROLE employee_role
-- Opcion 2
CREATE USER employee_user
with password 'securepassword123'
GRAND employee_role TO employee_user


-- Crear una vista materializada
CREATE MATERALIZED VIEW  nombre as
select...

-- Crear vista no materializada
CREATE VIEW nombre as
select...

-- Creaciones
CREATE TABLE 
CREATE ROLE

CREATE USER with password '12345',
GRAND employee_role TO employee_user;

CREATE USER with password '12345'
INHERIT IN ROLE employee_user;

-- Actualizar algunos valores de tablas
UPDATE stock
SET quantity = quantity - 1
WHERE item_id = 5;

-- Insertar un objeto nuevo en la tabla
INSERT INTO item(item_id, description, ...)
VALUES(1,'Cacahuetes',...)

-- Visualizacion de roles e indices
SELECT * FROM pg_roles
- SELECT rolname FROM pg_roles 
SELECT * FROM pg_indexes
- SELECT indexname FROM pg_indexes


---- EJERCICIOS DVDRENTAL ----
-- EJERCICIO 2
CREATE ROLE employee_role
GRAND SELECT ON film TO employee_role;

-- EJERCICIO 3
CREATE USER employee_user 
WITH PASSWORD 'securepassword123'
INHERIT IN ROLE employee_role;

CREATE USER employee_user
with password 'securepassword123';
GRAND employee_role TO employee_user;

-- EJERCICIO 4
[DVDRENTALEMPLOYEE]
User = employee_user

SELECT f.title FROM film as f
limit 5

-- EJERCICIO 5
import time
inicio/final = time.time()

-- Ejercicio 6
CREATE INDEX idx_rental_inventory_id ON rental(inventory_id);

-- EJERCICIO 7
Con el indice se reduce el tiempo ya que la consulta va directamente apellido

-- EJERCICIO 8
SELECT * FROM pg_indexes
