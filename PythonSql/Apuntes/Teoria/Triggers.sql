TEMA 5 EXTRA

IMPORTANTE: 
- Los bloques de codigo se situan entre AS $$ BEGIN ... END; $$
- El lenguaje usado se situa al lado de LANGUAJE ..., normalmente plpgsql

----- TRIGGERS -----

Son mecanismos que ejecutan acciones automaticamente cuando ocurre algo especifico en una tabla, como un INSERT, UPDATE, DELETE...
Los triggers se ejecutan dependiendo del tipo:
BEFORE: Se ejecutan antes del evento
AFTER: Se ejecutan dsp del evento 
- Los triggers se usan para automatizar procesos, garantizar integridad de los datos y aplicar reglas de negocio

EJEMPLO DE ORGANIZACION DE TRIGGER:

1- Crear la tabla customer_audit con sus campos correspondientes (Esta tabla ya suele existir, es una basica de la base de datos)
2- Creas la tabla que actualizara la tabla customer_audit, la llamas como quieras (update_cus_audit)
Dentro de esta tabla haces NEW y OLD para modificar valores
3- Creas el trigger (con distinto nombre a las anteriores tablas), cuando se ejecuta (Before, after), FOR EACH ROW, EXECUTE funcion update_cus_audit

El objetivo de este trigger es actualizar el contenido de los customers, cada vez que se introduzca un customer
Estaremos actualizando la tabla customer_audit gracias a la tabla update_cus_audit

IMPORTANTE: Para crear el trigger debemos hacer create trigger y el nombre de este

----- PROCEDIMIENTOS ALMACENADOS -----

Son bloques de codigo que se almacenan y se ejecutan directamente en la base de datos.
Se usa para automatizar procesos repetitivos y operaciones complejas
Las ventajas que tiene es que mejora el rendimiento al reducir el trafico entre cliente y servidor, reutilizar codigo y facilitar el mantenimiento y la gestion 

RECORDATORIOS:
Cuando se usa $ es como delimitador para el bloque de codigo
LANGUAGE plpgsql; Especifica el lenguaje de programación que se usará para definir el
procedimiento o función

EJEMPLO DE ORGANIZACION DE PROCESO ALMACENADO:

1- Creas la funcion con el nombre que desees
2- Declaras las variables que te sean neccesarias
3- Pones el contenido principal del bloque entre BEGIN y Entidades
4- Para llamar a la funcion haces SELECT o CALL <NombreFuncion> 

IMPORTANTE: En este caso no hace falta crear nada, simplemente se ejecutan / invocan directamente y ya esta

----- TRANSACCIONES -----

DEFINICION: Una transaccion es una unidad de trabajo que agrupa una o mas de una operaciones, tratandolas como una sola operacion logica. Es decir, es un bloque de codigo que opera como uno solo aunque por dentro haya varias instrucciones.
PROPIEDADES ACID:
- Atomicidad: Es indivisible, o ejecuta todo o nada (Actua como un unico bloque de codigo)
- Consistencia: La base pasa de un estado valido a otro valido
- Aislamiento: Las transacciones no interfieren entre si
- Durabilidad: Los cambios en una transaccion son permanentes

Las transacciones se gestionan con BEGIN, COMMIT y ROLLBACK

BEGIN: Comienzo de una transaccion
COMMIT: Confirma los cambios realizados durante la transaccion, haciendolos permanentes.
ROLLBACK Revierte los cambios desde el inicio de la transaccion (Por si ocurre un error)

Hay errores comunes como fallo en la clave foranea (fallo integridad referencial), violacion de restricciones UNIQUE o NOT NULL o erroes de calculos.
En caso de cualquiera de estos ROLLBACK asegura que la base vuelva a su estado original

EJEMPLO DE ORGANIZACION DE TRANSACCION:

1- Begin
1.5- INSERT INTO, VALUES (A veces)
2- Update (tabla que queremos actualizar)
3- Codigo que cambie/actualize el contenido (Uso de SET)(Set quantity = quantity - 1)
4- COMMIT (Para que se ejecute el codigo entero)
5- En caso de fallo: ROLLBACK

OBJETIVO: Asegurar integridad de los datos al actualizar informacion
USO: Evitar casos como actualizar parcialmente los datos de la base