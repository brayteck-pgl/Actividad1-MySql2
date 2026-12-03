
CREATE DATABASE universidad;

USE universidad;

-- Un departamento agrupa a varios profesores
CREATE TABLE Departamento (
  DepartamentoID INT NOT NULL AUTO_INCREMENT,
  NombreDepartamento VARCHAR(100) NOT NULL,
  CONSTRAINT pk_departamento PRIMARY KEY (DepartamentoID),
  CONSTRAINT uq_departamento_nombre UNIQUE (NombreDepartamento)
);

-- Cada profesor pertenece a un único departamento
CREATE TABLE Profesor (
  ProfesorID INT NOT NULL AUTO_INCREMENT,
  NombreProfesor VARCHAR(100) NOT NULL,
  DepartamentoID INT NOT NULL,
  CONSTRAINT pk_profesor PRIMARY KEY (ProfesorID),
  CONSTRAINT fk_profesor_departamento FOREIGN KEY (DepartamentoID)
    REFERENCES Departamento (DepartamentoID)
);

-- Un profesor puede dictar varios cursos; cada curso tiene un profesor
CREATE TABLE Curso (
  CursoID INT NOT NULL AUTO_INCREMENT,
  NombreCurso VARCHAR(100) NOT NULL,
  ProfesorID INT NOT NULL,
  CONSTRAINT pk_curso PRIMARY KEY (CursoID),
  CONSTRAINT fk_curso_profesor FOREIGN KEY (ProfesorID)
    REFERENCES Profesor (ProfesorID)
);

CREATE TABLE Estudiante (
  EstudianteID INT NOT NULL AUTO_INCREMENT,
  NombreEstudiante VARCHAR(100) NOT NULL,
  CONSTRAINT pk_estudiante PRIMARY KEY (EstudianteID)
);

-- Tabla intermedia: varios estudiantes en un curso (y un estudiante en varios cursos)
CREATE TABLE Inscripcion (
  EstudianteID INT NOT NULL,
  CursoID INT NOT NULL,
  CONSTRAINT pk_inscripcion PRIMARY KEY (EstudianteID, CursoID),
  CONSTRAINT fk_inscripcion_estudiante FOREIGN KEY (EstudianteID) REFERENCES Estudiante (EstudianteID),
  CONSTRAINT fk_inscripcion_curso FOREIGN KEY (CursoID) REFERENCES Curso (CursoID)
);