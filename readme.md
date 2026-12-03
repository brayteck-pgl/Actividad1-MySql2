Normalización de la Base de Datos Universidad
Descripción del Problema
Se parte de una tabla monolítica denominada Universidad, la cual almacena información de estudiantes, cursos, profesores y departamentos en una única estructura.

CREATE TABLE Universidad (
    EstudianteID INT,
    NombreEstudiante VARCHAR(100),
    CursoID INT,
    NombreCurso VARCHAR(100),
    ProfesorID INT,
    NombreProfesor VARCHAR(100),
    Departamento VARCHAR(100)
);
Esta estructura presenta problemas de redundancia y posibles anomalías de inserción, actualización y eliminación.

Dependencias Funcionales Identificadas
EstudianteID → NombreEstudiante

CursoID → NombreCurso, ProfesorID

ProfesorID → NombreProfesor, Departamento
Primera Forma Normal (1FN)
Objetivo
Eliminar grupos repetitivos y garantizar que todos los atributos sean atómicos.

Acciones Realizadas
Se verificó que cada atributo contiene valores indivisibles.
Se definió una clave primaria compuesta.
Se identificó la relación entre estudiantes y cursos.
Estructura 1FN
CREATE TABLE Universidad_1FN (
    EstudianteID INT,
    CursoID INT,
    NombreEstudiante VARCHAR(100),
    NombreCurso VARCHAR(100),
    ProfesorID INT,
    NombreProfesor VARCHAR(100),
    Departamento VARCHAR(100),

    PRIMARY KEY (EstudianteID, CursoID)
);
Beneficios
Elimina grupos repetitivos.
Garantiza la atomicidad de los datos.
Permite identificar cada registro de manera única.
Segunda Forma Normal (2FN)
Objetivo
Eliminar dependencias parciales respecto de la clave primaria compuesta.

Dependencias Parciales Detectadas
EstudianteID → NombreEstudiante

CursoID → NombreCurso
Acciones Realizadas
Tabla Estudiante
CREATE TABLE Estudiante (
    EstudianteID INT PRIMARY KEY,
    NombreEstudiante VARCHAR(100)
);
Tabla Curso
CREATE TABLE Curso (
    CursoID INT PRIMARY KEY,
    NombreCurso VARCHAR(100),
    ProfesorID INT,
    NombreProfesor VARCHAR(100),
    Departamento VARCHAR(100)
);
Tabla Matricula
CREATE TABLE Matricula (
    EstudianteID INT,
    CursoID INT,

    PRIMARY KEY (EstudianteID, CursoID),

    FOREIGN KEY (EstudianteID)
        REFERENCES Estudiante(EstudianteID),

    FOREIGN KEY (CursoID)
        REFERENCES Curso(CursoID)
);
Beneficios
Elimina atributos dependientes solo de una parte de la clave.
Reduce redundancia.
Facilita la administración de estudiantes y cursos.
Tercera Forma Normal (3FN)
Objetivo
Eliminar dependencias transitivas.

Dependencia Transitiva Detectada
CursoID → ProfesorID

ProfesorID → NombreProfesor, Departamento
Acciones Realizadas
Se crea una entidad independiente para la información de los profesores.

Entidad Estudiante
CREATE TABLE Estudiante (
    EstudianteID INT PRIMARY KEY,
    NombreEstudiante VARCHAR(100) NOT NULL
);
Entidad Profesor
CREATE TABLE Profesor (
    ProfesorID INT PRIMARY KEY,
    NombreProfesor VARCHAR(100) NOT NULL,
    Departamento VARCHAR(100) NOT NULL
);
Entidad Curso
CREATE TABLE Curso (
    CursoID INT PRIMARY KEY,
    NombreCurso VARCHAR(100) NOT NULL,
    ProfesorID INT NOT NULL,

    FOREIGN KEY (ProfesorID)
        REFERENCES Profesor(ProfesorID)
);
Entidad Matricula
CREATE TABLE Matricula (
    EstudianteID INT,
    CursoID INT,

    PRIMARY KEY (EstudianteID, CursoID),

    FOREIGN KEY (EstudianteID)
        REFERENCES Estudiante(EstudianteID),

    FOREIGN KEY (CursoID)
        REFERENCES Curso(CursoID)
);
Modelo Entidad-Relación (3FN)
ESTUDIANTE
--------------------------
PK EstudianteID
NombreEstudiante

          1
          |
          |
          N

MATRICULA
--------------------------
PK/FK EstudianteID
PK/FK CursoID

          N
          |
          |
          1

CURSO
--------------------------
PK CursoID
NombreCurso
FK ProfesorID

          N
          |
          |
          1

PROFESOR
--------------------------
PK ProfesorID
NombreProfesor
Departamento
Beneficios
Elimina dependencias transitivas.
Evita duplicación de información de profesores.
Mejora la integridad referencial.
Cuarta Forma Normal (4FN)
Objetivo
Eliminar dependencias multivaluadas.

Análisis
Una dependencia multivaluada ocurre cuando un registro almacena múltiples conjuntos de datos independientes.

Ejemplo:

ProfesorID
Idioma
Especialidad
Si un profesor posee varios idiomas y varias especialidades, aparecen combinaciones redundantes que obligan a separar la información en nuevas tablas.

Validación del Modelo
En la base de datos Universidad no existen atributos multivaluados.

No se encontraron relaciones del tipo:

Profesor - Idiomas
Profesor - Especialidades
Estudiante - Teléfonos
Estudiante - Correos
Por lo tanto:

El modelo obtenido en 3FN también cumple BCNF y 4FN.
Estructura Final (4FN)
Estudiante
CREATE TABLE Estudiante (
    EstudianteID INT PRIMARY KEY,
    NombreEstudiante VARCHAR(100) NOT NULL
);
Profesor
CREATE TABLE Profesor (
    ProfesorID INT PRIMARY KEY,
    NombreProfesor VARCHAR(100) NOT NULL,
    Departamento VARCHAR(100) NOT NULL
);
Curso
CREATE TABLE Curso (
    CursoID INT PRIMARY KEY,
    NombreCurso VARCHAR(100) NOT NULL,
    ProfesorID INT NOT NULL,

    FOREIGN KEY (ProfesorID)
        REFERENCES Profesor(ProfesorID)
);
Matricula
CREATE TABLE Matricula (
    EstudianteID INT,
    CursoID INT,

    PRIMARY KEY (EstudianteID, CursoID),

    FOREIGN KEY (EstudianteID)
        REFERENCES Estudiante(EstudianteID),

    FOREIGN KEY (CursoID)
        REFERENCES Curso(CursoID)
);
Script SQL Final
CREATE DATABASE Universidad_Normalizada;
USE Universidad_Normalizada;

CREATE TABLE Estudiante (
    EstudianteID INT PRIMARY KEY,
    NombreEstudiante VARCHAR(100) NOT NULL
);

CREATE TABLE Profesor (
    ProfesorID INT PRIMARY KEY,
    NombreProfesor VARCHAR(100) NOT NULL,
    Departamento VARCHAR(100) NOT NULL
);

CREATE TABLE Curso (
    CursoID INT PRIMARY KEY,
    NombreCurso VARCHAR(100) NOT NULL,
    ProfesorID INT NOT NULL,
    FOREIGN KEY (ProfesorID)
        REFERENCES Profesor(ProfesorID)
);

CREATE TABLE Matricula (
    EstudianteID INT,
    CursoID INT,

    PRIMARY KEY (EstudianteID, CursoID),

    FOREIGN KEY (EstudianteID)
        REFERENCES Estudiante(EstudianteID),

    FOREIGN KEY (CursoID)
        REFERENCES Curso(CursoID)
);
Beneficios de la Normalización
Eliminación de redundancia de datos.
Reducción del almacenamiento utilizado.
Prevención de anomalías de inserción.
Prevención de anomalías de actualización.
Prevención de anomalías de eliminación.
Mejora de la integridad referencial.
Mayor escalabilidad y mantenibilidad.
Estructura del Repositorio
universidad-normalizada/
│
├── README.md
│
├── sql/
│   ├── 01_tabla_original.sql
│   ├── 02_1FN.sql
│   ├── 03_2FN.sql
│   ├── 04_3FN.sql
│   ├── 05_4FN.sql
│   └── ddl_final.sql
│
└── diagramas/
    └── diagrama_ER.png
Conclusión
La tabla original Universidad fue normalizada mediante la aplicación de la Primera, Segunda, Tercera y Cuarta Forma Normal. Como resultado se obtuvo un modelo relacional compuesto por las entidades Estudiante, Profesor, Curso y Matricula, minimizando la redundancia y garantizando una mejor integridad de la información.