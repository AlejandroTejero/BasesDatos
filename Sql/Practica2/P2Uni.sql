--Ejercicios Universidad

--Ejercicio1
--Listar el nombre completo (Nombre y Apellido) de todos los estudiantes y sus asignaturas matriculadas.
select estudiantes.nombre, estudiantes.apellido, asignaturas.idasignatura
from estudiantes
inner join matriculas on estudiantes.matricula = matriculas.matricula
inner join asignaturas on matriculas.idasignatura = asignaturas.idasignatura

--Ejercicio2
--Calcular el promedio de edad de todos los estudiantes matriculados en asignaturas del Departamento de Ïngenieria
select round(avg(estudiantes.edad),1), profesores.departamento
from estudiantes
inner join matriculas on estudiantes.matricula = matriculas.matricula
inner join asignaturas on matriculas.idasignatura = asignaturas.idasignatura
inner join profesores on asignaturas.idprofesor = profesores.idprofesor
where profesores.departamento = 'Ingenieria'
group by profesores.departamento

--Ejercicio3
--Calcular el promedio de edad de todos los estudiantes matriculados en la asignatura ’Historia’.
select round(avg(estudiantes.edad),1), asignaturas.nombre
from estudiantes
inner join matriculas on estudiantes.matricula = matriculas.matricula
inner join asignaturas on matriculas.idasignatura = asignaturas.idasignatura
where asignaturas.nombre = 'Historia' 
group by asignaturas.nombre

--Ejercicio4
--Listar el nombre de todas las asignaturas y el nombre del profesor que las imparte, solo para asignaturas con más de 3 créditos.
select asignaturas.nombre, profesores.nombre
from asignaturas
inner join profesores on asignaturas.idprofesor = profesores.idprofesor
where asignaturas.creditos >= 3

--Ejercicio5 
--Obtener el nombre del alumno, la asignatura y la nota numérica para cada asignatura en la que están matriculado.
select estudiantes.nombre, asignaturas.nombre, matriculas.notanumerica
from estudiantes
inner join matriculas on estudiantes.matricula = matriculas.matricula
inner join asignaturas on matriculas.idasignatura = asignaturas.idasignatura

--Ejercicio6
--Listar el nombre de los profesores y la cantidad de asignaturas que imparten (incluyendo si hubiera profesores sin asignaturas asignadas)
select profesores.nombre, profesores.idprofesor, count(asignaturas.idprofesor)
from profesores
inner join asignaturas on asignaturas.idprofesor = profesores.idprofesor
group by profesores.nombre, profesores.idprofesor

--Ejercicio7
--Obtener el nombre del estudiante y el nombre de la asignatura en la que ha obtenido la nota más alta.
select estudiantes.nombre, asignaturas.nombre, matriculas.notanumerica
from estudiantes
inner join matriculas on estudiantes.matricula = matriculas.matricula
inner join asignaturas on matriculas.idasignatura = asignaturas.idasignatura
--Anidada
WHERE 
    matriculas.notanumerica = (
    SELECT MAX(matriculas.notanumerica)
    FROM matriculas
    WHERE matriculas.matricula = estudiantes.matricula
);

--Ejercicio8
--Calcular la nota promedio (redondeada a 2 decimales)de todas las asignaturas para un estudiante específico (por Matrícula),
-- incluyendo asignaturas sin calificaciones para ese estudiante y ordenadas por matrícula.
select round(avg(matriculas.notanumerica),2), matriculas.matricula
from matriculas
left join asignaturas on matriculas.idasignatura = asignaturas.idasignatura
group by matriculas.matricula

--Ejercicio9
--Muestra el nombre de cada asignatura con la nota media de los alumnos matriculados en ella.
select asignaturas.nombre, round(avg(matriculas.notanumerica),1)
from asignaturas
inner join matriculas on asignaturas.idasignatura = matriculas.idasignatura
group by asignaturas.nombre

--Ejercicio10
--Muestra el nombre, apellido y nombre de asignatura de aquellos alumnos cuya nota en cada
--asignatura sea superior a la media de esa asignatura.

select estudiantes.nombre, estudiantes.apellido, asignaturas.nombre
from estudiantes
inner join matriculas on estudiantes.matricula = matriculas.matricula
inner join asignaturas on matriculas.idasignatura = asignaturas.idasignatura
where matriculas.notanumerica > (
	select avg(m1.notanumerica)
	from matriculas as m1
	where m1.idasignatura = matriculas.idasignatura
) 

--Ejercicio11
--Obtener la matrícula y el nombre de los estudiantes que han matriculado más de 2 asignaturas en
--el primer semestre.
select estudiantes.nombre, matriculas.matricula, asignaturas.semestre
from estudiantes
inner join matriculas on estudiantes.matricula = matriculas.matricula
inner join asignaturas on matriculas.idasignatura = asignaturas.idasignatura
where asignaturas.semestre = 1
group by estudiantes.nombre, matriculas.matricula, asignaturas.semestre
having count(asignaturas.semestre) > 2

--Ejercicio12
--Calcular el total de créditos matriculados por cada estudiante y mostrar solo aquellos con más de
--12 créditos.
select estudiantes.nombre, sum(asignaturas.creditos) as creditos
from estudiantes
inner join matriculas on estudiantes.matricula = matriculas.matricula
inner join asignaturas on matriculas.idasignatura = asignaturas.idasignatura
group by estudiantes.nombre
having (sum(asignaturas.creditos)) > 12

--Ejercicio13
--Listar el nombre de las asignaturas y el nombre del profesor que las imparte, ordenadas por nom-
--bre de asignatura
select asignaturas.nombre, profesores.nombre
from asignaturas
inner join profesores on asignaturas.idprofesor = profesores.idprofesor
order by asignaturas.nombre

--Ejercicio14
--14. Calcular el promedio de notas numéricas por asignatura, excluyendo asignaturas sin notas.
select matriculas.idasignatura, round(avg(matriculas.idasignatura),2)
from matriculas
inner join asignaturas on matriculas.idasignatura = asignaturas.idasignatura
group by matriculas.idasignatura

--Ejercicio15
--Mostrar el nombre de las asignaturas que no tienen estudiantes matriculados.
select asignaturas.nombre
from asignaturas
left join matriculas on asignaturas.idasignatura = matriculas.idasignatura
group by asignaturas.nombre
having count(matriculas.matricula) = 0
--Otra forma seria
--Mostrar el nombre de las asignaturas que no tienen estudiantes matriculados.
select asignaturas.nombre
from asignaturas
left join matriculas on asignaturas.idasignatura = matriculas.idasignatura
where matriculas.idasignatura is null

--Ejercicio16
--Listar el nombre de los profesores que tienen un salario superior al promedio de salarios de todos los profesores.
select profesores.nombre, profesores.salario
from profesores
where profesores.salario > (
	select round(avg(profesores.salario),1)
	from profesores
)

--Ejercicio17
--Mostrar el nombre de las asignaturas y el número de estudiantes matriculados, excluyendo asig-
--naturas sin estudiantes.
select asignaturas.nombre, count(matriculas.matricula)
from asignaturas
inner join matriculas on asignaturas.idasignatura = matriculas.idasignatura
group by asignaturas.nombre

--Ejercicio18
--Calcular la cantidad de alumnos matriculados en cada uno de los semestres.
select count(matriculas.matricula), asignaturas.semestre
from matriculas 
inner join asignaturas on matriculas.idasignatura = asignaturas.idasignatura
group by asignaturas.semestre
order by asignaturas.semestre

--Ejercicio19
--Muestra la nota media de las asignaturas de cada departamento para cada uno de los cursos,
--ordenado por cursos.
select profesores.departamento, round(avg(matriculas.notanumerica),1) as media,
asignaturas.semestre
from matriculas
inner join asignaturas on matriculas.idasignatura = asignaturas.idasignatura
inner join profesores on asignaturas.idprofesor = profesores.idprofesor
group by profesores.departamento, asignaturas.semestre
order by asignaturas.semestre
--Otra forma, se adecua mas la anterior pero aun asi esta bien
select asignaturas.nombre, profesores.departamento, round(avg(matriculas.notanumerica),1) as media,
asignaturas.semestre
from matriculas
inner join asignaturas on matriculas.idasignatura = asignaturas.idasignatura
inner join profesores on asignaturas.idprofesor = profesores.idprofesor
group by asignaturas.nombre, profesores.departamento, asignaturas.semestre
order by asignaturas.semestre
--Aqui salen repetidos departamentos, pero si salen los nombres de las asignaturas...

--Ejercicio20
--Encuentra la cantidad de asignaturas por departamento. Muestra el nombre del departamento y
--la cantidad de asignaturas que ofrece
select profesores.departamento, count(asignaturas.idasignatura)
from profesores
inner join asignaturas on profesores.idprofesor = asignaturas.idprofesor
group by profesores.departamento

--Ejercicio21
--Encuentra la cantidad de estudiantes matriculados en cada asignatura. Muestra el nombre de la
--asignatura y la cantidad de estudiantes matriculados en ella.
select asignaturas.nombre, count(matriculas.matricula) as estudiantes_matri
from asignaturas
inner join matriculas on asignaturas.idasignatura = matriculas.idasignatura
group by asignaturas.nombre

--Ejercicio22
--Muestra el correo electrónico de todos los alumnos matriculados en asignaturas del segundo curso
select distinct(estudiantes.correoelectronico)
from estudiantes
inner join matriculas on estudiantes.matricula = matriculas.matricula
inner join asignaturas on matriculas.idasignatura = asignaturas.idasignatura
where asignaturas.semestre = 2

--Ejercicio23
--Muestra la asignatura con la media de edad de alumnos matriculados mayor.
select asignaturas.nombre, round(avg(estudiantes.edad),1) as promedio_edad
from asignaturas
inner join matriculas on asignaturas.idasignatura = matriculas.idasignatura
inner join estudiantes on matriculas.matricula = estudiantes.matricula
group by asignaturas.nombre
order by promedio_edad desc
limit 1

--Ejercicio24
-- Muestra el nombre, apellido y edad del alumno que menos tiempo lleva matriculado en una
--asignatura de primer curso.
select estudiantes.nombre,estudiantes.apellido,estudiantes.edad,
(current_date - matriculas.fechamatriculacion ) as Tiempo
from estudiantes
inner join matriculas on estudiantes.matricula = matriculas.matricula
inner join asignaturas on matriculas.idasignatura = asignaturas.idasignatura
where asignaturas.semestre = 1
order by Tiempo asc
limit 1
--Otra forma la vrd que mas facil:
select e.nombre, e.apellido, e.edad, m.fechamatriculacion
from estudiantes as e
join matriculas as m on e.matricula = m.matricula
join asignaturas as a on m.idasignatura = a.idasignatura
order by m.fechamatriculacion desc
limit 1

--Ejercicio25
--Muestra el correo electrónico y departamento de todos los profesores que impartan asignaturas
--en el primer semestre y que tengan alumnos suspensos.
select profesores.correoelectronico, profesores.departamento
from profesores
inner join asignaturas on profesores.idprofesor = asignaturas.idprofesor
inner join matriculas on asignaturas.idasignatura = matriculas.idasignatura
where asignaturas.semestre = 1 and matriculas.notanumerica < 5


--Ejercicio26
--Muestra el nombre de la asignatura y el nombre del estudiante más joven matriculado en cada una
select a.nombre as asignatura, e.nombre, e.edad
from asignaturas as a
inner join matriculas as m on a.idasignatura = m.idasignatura
inner join estudiantes as e on m.matricula = e.matricula
where e.edad = (
	select min(e2.edad)
	FROM estudiantes e2
	inner join matriculas as m2 on e2.matricula = m2.matricula
	where m2.idasignatura = a.idasignatura
    --inner join asignaturas a2 on m2.idasignatura = a2.idasignatura
	--where a2.idasignatura = a.idasignatura
    --En vez de esas ultimas dos, tmb valdria
)

--Ejercicio27
--Muestra el nombre del estudiante con la nota más alta en cada asignatura en la que están matriculados.
select e.nombre, m.notanumerica, a.nombre
from estudiantes as e
inner join matriculas m on e.matricula = m.matricula
inner join asignaturas a on m.idasignatura = a.idasignatura
where m.notanumerica = (
	select max(m2.notanumerica)
	from matriculas as m2
	where m2.idasignatura = a.idasignatura
)

--Ejercicio28
--Encuentra el nombre de los profesores que tienen el salario más alto.
select nombre, apellido, salario
from profesores
order by salario desc

--Ejercicio29
--Encuentra el nombre y apellido de los estudiantes que tienen la calificación más alta en la asigna-
--tura de ’Matematicas’.
select estudiantes.nombre, estudiantes.apellido, matriculas.notanumerica, matriculas.idasignatura
from estudiantes
inner join matriculas on estudiantes.matricula = matriculas.matricula
where matriculas.idasignatura = 3007
order by matriculas.notanumerica desc


--Ejercicio30
--Calcular el total de créditos matriculados en cada semestre por cada estudiante y mostrar el máximo total por estudiante
--No hacer


--Ejercicio31
--Asignaturas con más de 2 estudiantes matriculados y calificaciones superiores a 8.
select asignaturas.nombre, count(matriculas.matricula)
from asignaturas
inner join matriculas on asignaturas.idasignatura = matriculas.idasignatura
where matriculas.notanumerica > 8
group by asignaturas.nombre
having count(matriculas.matricula) > 2

--Ejercicio 32
--Encuentra el nombre y apellido de los estudiantes que se matricularon en asignaturas durante el año 2022.
select estudiantes.nombre,estudiantes.apellido
from estudiantes
inner join matriculas on estudiantes.matricula = matriculas.matricula
where extract(year from matriculas.fechamatriculacion) = 2022
