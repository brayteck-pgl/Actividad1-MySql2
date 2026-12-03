# Ejercicio 1: Normalización de la BD Universidad

## Punto de partida
Tabla monolítica `Universidad(EstudianteID, NombreEstudiante, CursoID, NombreCurso, ProfesorID, NombreProfesor, Departamento)`.

Reglas del negocio:
- Varios profesores pertenecen a un departamento.
- Varios estudiantes pertenecen a un curso (y un estudiante puede cursar varios).
- Un profesor puede dictar varios cursos; cada curso tiene un solo profesor.

Problemas: **redundancia** (nombres de cursos, profesores y departamentos se repiten en cada fila), **dependencias parciales** y **dependencias transitivas**, que generan anomalías de inserción, actualización y borrado.

## Primera Forma Normal (1FN)
- Todos los atributos son atómicos (sin listas ni grupos repetidos).
- Se define la clave primaria compuesta **(EstudianteID, CursoID)**, que identifica cada fila.

## Segunda Forma Normal (2FN)
Debe estar en 1FN y ningún atributo no clave puede depender de solo una parte de la clave compuesta.
- `NombreEstudiante` depende solo de `EstudianteID` → tabla **Estudiante**.
- `NombreCurso`, `ProfesorID`, `NombreProfesor` y `Departamento` dependen solo de `CursoID` → tabla **Curso**.
- Lo que queda es la relación estudiante–curso → tabla **Inscripcion (EstudianteID, CursoID)**.

## Tercera Forma Normal (3FN)
Debe estar en 2FN y sin dependencias transitivas (atributo no clave que depende de otro no clave).
- En Curso: `CursoID → ProfesorID → NombreProfesor, Departamento`. Se separa en la tabla **Profesor**.
- En Profesor: `ProfesorID → Departamento`, y el nombre del departamento se repite para varios profesores. Se separa en la tabla **Departamento** y Profesor queda con la FK `DepartamentoID`.

## Forma Normal de Boyce-Codd (FNBC / 4ª forma)
Debe estar en 3FN y todo determinante debe ser clave candidata.
- Se revisó cada tabla: todos los determinantes (`EstudianteID`, `CursoID`, `ProfesorID`, `DepartamentoID`, y el par `EstudianteID+CursoID`) son claves primarias.
- Se agregó `UNIQUE` a `NombreDepartamento` para que también sea clave candidata y no haya departamentos duplicados.
- Por tanto el modelo cumple FNBC. Además no existen dependencias multivaluadas independientes, así que también cumple la 4FN.

## Modelo final
| Tabla | Clave primaria | Claves foráneas |
|---|---|---|
| Departamento | DepartamentoID | — |
| Profesor | ProfesorID | DepartamentoID |
| Curso | CursoID | ProfesorID |
| Estudiante | EstudianteID | — |
| Inscripcion | (EstudianteID, CursoID) | EstudianteID, CursoID |

Relaciones: Departamento 1–N Profesor · Profesor 1–N Curso · Estudiante N–M Curso (vía Inscripcion).

## Archivos
- `diagrama_ER.md`: diagrama E-R
- `01_crear_base_datos.sql`: creación de la BD
- `02_crear_tablas.sql`: DDL de las tablas

Ejecutar en orden: primero el 01 y luego el 02.
