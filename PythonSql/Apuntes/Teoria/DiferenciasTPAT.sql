RESUMEN TRIGGERS, PROCESOS ALMACENADOS Y TRANSACCIONES

1- Los triggers ejecutan acciones automáticamente (antes o después de un evento) y se usan para actualizar tablas, validar datos, o registrar auditorías.
2- Los procedimientos almacenados son bloques reutilizables que automatizan tareas repetitivas o complejas y deben ser invocados explícitamente.
3- Las transacciones garantizan la integridad de las operaciones complejas agrupándolas en una unidad lógica y permiten deshacer cambios en caso de errores.



Definiciones claras:

Triggers:
        Para qué sirven: Ejecutan acciones automáticamente en respuesta a eventos (INSERT, UPDATE, DELETE) en una tabla. Se utilizan para automatizar procesos, validar datos y mantener la integridad de la información (como actualizaciones automáticas o auditorías).
        Cuándo se usan: Cuando necesitas que una acción ocurra automáticamente al modificar datos en la base de datos.

Procedimientos almacenados:
        Para qué sirven: Automatizan tareas repetitivas o complejas mediante bloques de código que se almacenan y ejecutan directamente en la base de datos. Reducen el tráfico entre cliente y servidor, centralizan la lógica de negocio y facilitan la reutilización del código.
        Cuándo se usan: Cuando necesitas realizar procesos frecuentes o cálculos complejos que no dependen de un evento específico.

Transacciones:
        Para qué sirven: Agrupan varias operaciones en una sola unidad lógica para garantizar que se ejecuten completamente o no se ejecuten en absoluto. Aseguran la integridad de los datos y permiten deshacer cambios en caso de errores.
        Cuándo se usan: Cuando trabajas con operaciones interdependientes y necesitas mantener la consistencia, como en actualizaciones de múltiples tablas relacionadas.

Resumen rápido:

    Triggers: Responden automáticamente a eventos.
    Procedimientos almacenados: Automatizan tareas repetitivas o complejas bajo demanda.
    Transacciones: Garantizan la integridad en operaciones relacionadas o críticas.

