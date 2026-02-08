--- CSV ---
Datos estructurados
Multiples dialectos (multiples tipo de carater separador)
Forma mas rapida de volcar los datos
No es universal
Cada registro = fila , separado por limitadores, si algun campo vacio,se deja
en blanco el  hueco

--- JSON ---
Datos semi-estructurados, no esquema definido
Sintaxis inspirada en JavaScript
Definiciones de uso, objetos {}, arrays [], separadores : y ,
No permite indexacion (no creacion de indices para optimizacion de uso)
Guarda con espacios y orden de claves

--- JSONB ---
Datos semi-estructurados
Datos JSON en formato binario, sin espacios, sin orden de claves y sin claves duplicadas
Si permite indexacion (si creacion de indices para optimizacion)
Mas eficiente que JSON normal

--- JSON SCHEMA ---
Herramienta para validacion del cotenido de JSON, basado en esquemas validadores
Propociona mayor consistencia, validez e interoperabilidad
Validad los formatos JSON / JSONB

--- XML ---
Datos semi-estructurados
Sigue reglas definidas en el DTD (formato y numero de ocurrencias de los elementos)
Metalenguaje (sirve para describir otros lenguajes)
Sirve como creacion de etiquetas personalizadas para HTML
Autodescriptivo
Simple, abierto ... almacena datos en texto plano
Formado por elemento raiz, prologo, etiquetas y entindades

--- GIS --- (Sistema de informacion geografica)
Todo tipo de datos (estru, semi-estru, no estru)
Manipulacion de datos espaciales (latitud, longitud, creo que vectores, lineas... )
SQL no tiene geometrias para la parte espacial, necesita OpenGIS Geometry Model
PostGIS extension para SQL para objetos geograficos (latitud,longitud)

----- APACHE PARQUET ------
Formato de almacenamiento de datos de forma COLUMNAR, incluye optimizaciones para el analasis de datos
Comprime los datos en columnas ahorrando espacio de almacenamiento y permitiendo lectura de columnas, sin la necesidad de leer archivos completos.
Mas eficiente que CVS o JSON

----- APACHE AVRO ------
Formato de serializacion orientado a filas. 
Permite alamcenamineto persistente, y envio de datos
Se puede realizar en JSON

----- APACHE ARROW ------
Presentacion de datos de forma columnar EN MEMORIA
Soporta datos planos y zero-copy reads (permite acceder a los datos en memoria sin necesidad de copiarlos de un lugar a otro)
Usa multiples lenguajes

