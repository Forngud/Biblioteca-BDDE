CREATE DATABASE Biblioteca;
USE Biblioteca;

-- Tabla Editorial
CREATE TABLE Editorial (
    id_editorial INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    ubicacion VARCHAR(150)
);

-- Tabla Publicacion
CREATE TABLE Publicacion (
    id_publicacion INT PRIMARY KEY,
    id_editorial INT NOT NULL,
    titulo VARCHAR(200) NOT NULL,
    año INT,
    tipo VARCHAR(50),
    FOREIGN KEY (id_editorial) REFERENCES Editorial(id_editorial)
        ON DELETE CASCADE
);

-- Tabla Autor
CREATE TABLE Autor (
    id_autor INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo_autor VARCHAR(50)
);

-- Tabla Descriptor
CREATE TABLE Descriptor (
    id_descriptor INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

-- Tabla Edicion
CREATE TABLE Edicion (
    id_publicacion INT PRIMARY KEY,
    numero INT,
    volumen INT,
    FOREIGN KEY (id_publicacion) REFERENCES Publicacion(id_publicacion)
        ON DELETE CASCADE
);

-- Tabla intermedia Publicacion_Autor
CREATE TABLE Publicacion_Autor (
    id_publicacion INT,
    id_autor INT,
    PRIMARY KEY (id_publicacion, id_autor),
    FOREIGN KEY (id_publicacion) REFERENCES Publicacion(id_publicacion)
        ON DELETE CASCADE,
    FOREIGN KEY (id_autor) REFERENCES Autor(id_autor)
        ON DELETE CASCADE
);

-- Tabla intermedia Publicacion_Descriptor
CREATE TABLE Publicacion_Descriptor (
    id_publicacion INT,
    id_descriptor INT,
    PRIMARY KEY (id_publicacion, id_descriptor),
    FOREIGN KEY (id_publicacion) REFERENCES Publicacion(id_publicacion)
        ON DELETE CASCADE,
    FOREIGN KEY (id_descriptor) REFERENCES Descriptor(id_descriptor)
        ON DELETE CASCADE
);
