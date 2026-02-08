RESUMEN FORMATOS DE REPRESENTACION


----- PARTE 1 -----

- ¿Que son los formatos de datos? Los formatos de representacion son las conveciones utilizadas para representar datos.
- ¿Que importancia tienen? El formato se basa en terminos de estructura, esquemas y flexibilidad. Es fundamental para la gestion de datos, ya que es la forma de almacenarlos y de acceder a ellos.
- ¿Que tipos hay? Se clasifican en datos estructurados, semiestructurados y no estructurados. Cada uno con sus caracteristicas

TIPOS DE FORMATOS DE DATOS

- Datos estructurados: Los datos estan sujetos a un esquema fijo, conocido de antemano.
Los datos estructurados suelen ser para bases de datos relacionales
Por ejemplo CSV / TSV
- Datos semi-estructurados: Sujetos a un esquema flexible. Se definen campos y el tipo de dato de cada campo. Son semi-estruvturados pq puede que falte algun campo o atributo.
Por ejemplo XML, JSON/JSONB 
- Datos no estructurados: La estructura y organizacion de su contenido es libre y no se conoce de antemano, se pueden interpretar siguiendo un conjunto de reglas.

ORIGEN BASES DE DATOS

Las bases de datos surguieron para guardar datos de forma estructurada con un esquema fijo.Una vez acordado este esquema no se puede cambiar. En caso de querer cambiar la estructura de la tabla se debe reconstruir entera.
Muchas bases de datos relacionales han avanzado para poder alamcenar datos semi-estructurados (Recordar que las tablas de datos relacionales sueler ser bases estructuradas)


PostgreSQL y Oracle: Incluye soporte para datos semi-estr como JSON o XML
Ademas en PostgreSQL existen los siguientes estandares: CSV/TSV, JSON/JSONB, YAML, XML


----- CSV -----
RESUMEN:

- Formato clasico para representar datos estructurados
- Formato altamente flexible
- Se pueden definir varios dialectos, caracter separador de items en filas, caracter separador de strings, caracter separador de decimales, caracteres especiales...
- No es ni mucho menos universal
- Es una forma muy rapida de volcar datos o de cargarlos en una base de datos.
- Se separan los REGISTROS o filas por delimitadores, es decir en campos distintos
Ejemplo: aaaaaaaaaaaaaaaaaaaaa - bbbb - ccccccccccc -  - sdcfscas
Si algun campo falta se deja hueco entre los delimitadores


----- JSON -----
RESUMEN:

- Formato estandar para los datos semi-estructurados, es bastante ligero
- No tienen un esquema definido, sino que se van aguprando por etiquetas. 
IMPORTANTE: 
Se representan los datos por clave-valor
Un objeto se delimita por {} y un array po [], sepadores de nombres con : - valores con ,
- Es facilmente legible, inspirado en JavaScript


----- JSON SCHEMA -----
RESUMEN:

- Es un vocabulario que se usa para mayor consistencia, interoperabilidad y validez del lenguaje, se usa como herramienta para validar estructuras de datos JSON.
- Postgre usa JSON y JSONB.
ES UNA HERRAMIENTA que tiene validadores de esquemas, para ver si los datos JSON cumplen con el esquema
JSON almacena una copia exacta del texto con espacios y orden (No permite la indexacion- No se pueden crear indices en la base de datos para optimizar el uso.)
JSONB almacena los datos en formato binario descompuesto, de forma que tiene una busqueda y manipulacion mas eficientes.

----- XML -----
RESUMEN: 

- Es un metalenguaje que permite crear etiquetas personalizadas para HTML 
- Se creo para transportar almacenar y transportar datos
- Es un lenguaje autodescriptivo, las etiquetas propocionan informacion sobre los datos contenidos.
- Es un lenguaje abierto, simple, extensible y reutilizable
- Almacena los datos en texto plano.
- Soporte en bases relacionales: SQL / XML

ESTRUCTURA DOCUMENTO XML
- Elemento raiz o root: Se encarga de contener a todos los demas
- Prologo o declaracion: Seccion inicial y opcional. Contiene informacion del documento xml (Version, codificacion...)
- Etiquetas: Situadas entre <...>, sensibles a mayusculas o minusculas. Cada documento va delimitado por una etiqueta de inicio y una etiqueta de fin.
- Entidades: Sirven para caracteres especiales reservados. 
< → &lt; (lover than)
> → &gt; (bigger than)
& → &amp; (and)
′ → &apos; (apostof)
'"'→ &quot; (ni idea hulio) Es simplemente el "" pero uno solo


--- DTD de XML ---

- Para que un documento XML pueda ser valido debe cumplir ciertas reglas especificadas en el DTD (Definicion de Tipo de Documento)
Este documento indica el formato y numero de veces (ocurrencias) que un elemento puede aparecer en el XML.
- NUMERO DE OCURRENCIAS: * (0 o + ocurrencias), + (1 o + ocurrencias), ? (0 o 1 ocurrencia), si no tiene nada solo puede ocurrir 1 vez
- FORMATO: #PCDATA (Formato parseable, es decir, analizable por parser que es el interprete de consultas), CDATA (pasar el texto de la base directamente a la aplicacion)


----- OTRAS TECNOLOGIAS -----

- Existen otras tecnologias que permiten trabajar con documentos XML
- Namespaces, son los nombre de elementos 
- Mecanismos de transformacion como XSLT, que pasan de XML a otros formatos como HTML o SQL
- Xpath que es un lenguaje para recuperar elementos de XML
- Xpointer que proporciona acceso a valores de xml
- XML Schema: Ayuda a definir la estructura del xml de forma con robusta con DTD

PostrgreSQL incluye funciones y tipo de datos XML.


----- GIS -----

- Sistema de informacion geografica, el cual debe implentar caracteristicas para manipulacion de datos geograficos, como lectura, alamacenamiento y gestion de datos espaciales (Espacios de terreno por ejemplo). Ademas de analasis de datos (consultas tanto sencillas como complejas) y generacion de resultados (informes, mapas...)

----- POSTGIS -----

Es una extension de PostSQL, que añade objetos geograficos permitiendo consultas de localizacion
Tambien se puede añadir alguna otra caracteristica, especifica de esa base de datos espaciales.
Incluye el tipo Geography que añade caracteristicas espaciales como coordenadas graficas (latitud y longitud por ejemplo)
Permite ejecutarse consultas para recuperar datos espaciales. Ademas se pueden volcar datos a un archivo.
Indices especificamente para datos espaciales (GiST, BRIN, SP-GiST)


----- APACHE PARQUET ------

- Formato de almacenamiento de datos de forma COLUMNAR, incluye optimizaciones para el analasis de datos
- Comprime los datos en columnas ahorrando espacio de almacenamiento y permitiendo lectura de columnas, sin la necesidad de leer archivos completos.
- Mas eficiente que CVS o JSON

----- APACHE AVRO ------

- Formato de serializacion orientado a filas. 
- Permite alamcenamineto persistente, y envio de datos
- Se puede realizar en JSON


----- APACHE ARROW ------

- Presentacion de datos de forma columnar EN MEMORIA
- Soporta datos planos y zero-copy reads (permite acceder a los datos en memoria sin necesidad de copiarlos de un lugar a otro)
- Usa multiples lenguajes

Explicacion del zero-copy reads: Normalmente, cuando los datos se transfieren de una aplicación a otra o entre diferentes partes de un programa, 
el procesador realiza copias de datos entre áreas de memoria (Intuyo que para facilitar el acceso a esos datos). 
Con zero-copy, esta operación de copia se elimina, reduciendo el uso de CPU.
Permite acceder a datos directamente desde la memoria, sin necesidad de copiarlos entre procesos o áreas de memoria. 
Esto reduce significativamente la latencia y el uso de recursos.

CSV y TSV - Datos estructurados (Base de datos relacional)
XML y JSON/JSONB - Datos semiestructurados
Documento de texto - Datos no estructurados

GIS - Todo tipo de datos (estru, semi-estru, no estru)

Falta YAML, Datos GIS, apaches...   