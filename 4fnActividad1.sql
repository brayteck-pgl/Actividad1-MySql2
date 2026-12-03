CREATE DATABASE Universidad;
USE Universidad;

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