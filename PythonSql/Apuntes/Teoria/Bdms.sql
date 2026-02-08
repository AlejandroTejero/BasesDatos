RESUMEN BDMS

Para hacer una buena base de datos y que sea eficiente y confiable, debemos basarnos en los siguientes apectos:
1- Traduccion del modelo a dbms: Es decir convertir el modelo conceptual a un sistema de gestion de bases
2- Organizar archivos e indices: Diseñar una buena estructura para la recogida de datos (consultas) que sea eficiente y tenga un buen rendimiento
3- Introducir redundancia controlada: Aunque consideremos que ya esta acabado el trabajo esto mejorara el rendimiento. Ayuda a datos y campos repetidos y ejecucciones comunes.
4- Tener una buena seguridad en la base: Establecioendo controles de acceso y roles.
5- Añadir transacciones: Que nos ayudaran en la consistencia y sobre todo en la actualizacion de las tablas.


----- PARTE 1 ------

Escoger una buena Dbms es muy importante, los aspectos mas importantes a tener en cuenta son: COMPONENTES y caracterisitcas de dicha base, ESCALABILIDAD, seguridad, soporte, y el tipo de dbms

COMPONENTES DE LA BASE DE DATOS:
- Transporte: Encargado de transferir los datos de la base a la aplicacion
- Pocesador de consultas: Encargado de procesar las consultas y entender lo que se esta pidiendo. Formado por Parser (interprete de la consulta) y Optimizador (elige el acceso mas rapido a los datos)
- Motor de ejecucion: Recoge los resultados de la consulta (Ya procesada por el procesador de consultas)
- Motor de almacenamiento: Organiza los datos de la base en memoria. (Mas importante aun en bases de datos relacionales, a veces existen varios motores para una misma base)

ESCALABILIDAD:
Capacidad de la base para soportar el aumento de trabajo sobre la misma (mas trafico de datos, + consultas, + usuarios...)
Es MUY importante que el sistema pueda crecer y adaptarse mayores demandas
Hay dos tipos de escalabilidad: 
- Vertical: Sitema mas grande y potente (Problemas: Mas tiempo en completar el proceso)
- Horizontal Mas nodos y servidores distribuyendo la carga de trabajo

TIPOS DE DBMS
Estan los relacionales (Uso de tablas relacionadas entre ellas), los no relaciones (Tablas de grandes volumenes no entructuradas (Sin relaciones entre ellas)) y los basados en memoria (Acceso mas rapido a los datos)


----- PARTE 2 -----

ORGANIZACION DE ARCHIVOS E INDICES

En una consulta se busca en todos los registros el valor que se esta pidiendo, pero esto no es eficiente. De forma que se crean tablas que organizan los datos. 
De ahi sale el indice (Parecido al de un libro), es un objeto mas de la base de datos y estan organizados por algun algoritmo en concreto (suelen ser las claves primarias)
Hay distintos tipos de indices, los indices ordenados y los indices asociativos.
- Ordenados: De manera ascendente o descendente, mejorando la eficiencia en la busqueda y recuperacion de datos (B-Tree por ejemplo)
- Asociativos o Hash: Asignan la ubicacion directamente a la claves, son eficientes si se conoce la clave.
EXPLICACION ASIOCITATIVOS CHATGPT: 
Los índices asociativos (o índices basados en hash) son una estructura que facilita el acceso rápido a los datos en una base de datos o sistema de almacenamiento. Permiten encontrar un valor directamente utilizando una clave,
en lugar de tener que buscarlo recorriendo una lista ordenada (como en los índices ordenados).

- Siempre que creamos una clave primaria se suele crear un indice del conjunto de esas claves (INDICES PRIMARIOS O INDICES CON AGRUPACION) -- Indice del id 
Ademas de las claves primarias, se pueden crear indices de claves secundarias u otras columnas (INDICES SECUNDARIOS O SIN AGRUPACION) -- Indice del campo nombre
Para ver que indices secundarios se deben poner se suelen seguir dos posibles estrategias:
1- Columnas que mas se suelen usar en los join
2- Columnas o tablas que mas se usas para recuperar datos

No se suelen crear muchos indices ya que tienen un coste de espacio, tiempo y computacional. Ademas puedes llegar a tener mas contenido en indices que en la propia tabla. Evitar crear indices de valores muy largos como varchar de direcciones por ejemplo.

Si no hay indice se buscan en las tablas todos los registros, si hay indice se buscaria ahi de esta forma -- NºIndice: Nombre

B-Tree: Ordenador, eficiente, adaptable a cambios... Tiene Root Node (Padre), Leaf Nodes (Hoja finales) y Internal Nodes (Hojas intermedias)
Si no se especifica el modo del indice, por defecto sera B-Tree

----- PARTE 3 ------

DESNORMALIZACION / REDUNDANCIA

Consta de añadir redundancias al modelo que ya estaba acabado para mejorar el rendimiento y recuperacion de informacion, sin embargo, esto va en contra de los principios de normalizacion acoplando datos repetidos en otras tablas y perjudicando el rendimiento (mucho o poco) dependiendo de la cantidad de redundancia que añadamos

VISTAS 

- Vistas virtualizadas: Se tienen que generar cada vez que se mencionan. Este proceso se llama resolucion de vista
- Vistas materializada: Guarda temporalmente en memoria o disco el contenido de la vista, la cual se construye la primera vez que se usa y ya. La desventaja que tienen es que sin son muy grandes ocupan mucho espacio. 

- IMPORTANTE: Las vistas normalmente no se crean de verdad en disco, sino que son un alias en memoria para realizar la consulta

Existen las tablas heredadas (parent y chill). Se incluyen todas las filas y columnas pero no se heredan claves primarias, foraneas NI NA.


TABLAS PARTICIONADAS
Tienen un uso similar a las tablas heredadas, sirviendo para el particionado de datos.
En la tabla particionada meter los datos insertados al crear la tabla particionada, en la heredada debemos meter manualmente los datos que queremos que esten, sino se heredan todos.

Por ejemplo al crear una vista particionada por un rango especifico de la tabla parent,
los datos de la tabla parent que correspondan a esas fechas se meteran en la tabla particionada,
si se actualiza con mas datos la tabla parent, si pertenecen al rango de fechas de la tabla
particionada se meteran instantaneamente.
Si esto lo quieres hacer en una tabla heredada, debes de hacerlo a mano o con un trigger


----- PARTE 4 ------

PERMISOS Y ROLES
Gestion de permisos y roles
- Roles: Superusuario, usuario, Rol de Aplicacion.
- Permisos: Base de Datos, Esquema, Tabla o Vista.
Para cada uno de los anteriores hay privilegios especificos (roles) o operaciones permitidas (Permisos)

SEGURIDAD
La dbms debe seguir 4 principios neccesarios para proteger la informacion:
- Confidencialidad, Integridad, Disponibilidad y Autenticidad.

CIFRADO
El cifrado es la BASE PRINCIPAL de la base de datos.
- Cifrado de datos en REPOSO: Se cifra los datos de la base de datos
- cifrado de datos en TRANSMISION: Se cifran los datos en la transmision del cliente y servidor

MONOTIRAZION DEL RENDIMIENTO
EXPLICACION DE LOGS CHATGPT: 
Los logs no almacenan los resultados de las consultas ni optimizan directamente las futuras ejecuciones. Más bien, los logs son simplemente un registro de lo 
que ocurrió en la base de datos. Por ejemplo, si una consulta tardó mucho tiempo en ejecutarse, el sistema puede guardar 
información sobre esta consulta (como la instrucción SQL, el tiempo que tomó, los recursos que consumió, etc.) para que el administrador pueda analizarla y decidir cómo mejorarla.
Es importante monotorizar los casos peores que ocurrar con mas frecuencia

CONSULTAS PARALELIZADAS
Se saca partido de esto y las consultas van mucho mas rapido. Usando el hardware multi-CPU.
Aunque no siempre es posible por limitaciones, o porque no es mas rapido que como se hacia anteriormente del hardware (Esto es en serie)
Las que más beneficio extraen son consultas que afectan a grandes cantidades de datos
pero devuelven solo unas pocas filas.


----- PARTE 5 ------

TRANSACCIONES
Las transacciones son consultas que se ejecutan todas o ninguna, dependiendo si son coherentes o no.
Se basan en el modelo ACID, Atomicidad, Consistencia, Aislamiento y Durabilidad.
Se usa Begin al comienzo, Commit al realizarse y actualizar, Rollback si hay algun fallo que vuelve al inicio del begin y revierte la transaccion.

Consistencia = De un estado consistente a otro, significa que las reglas de integridad,
relaciones y restricciones se mantienen en la transaccion.