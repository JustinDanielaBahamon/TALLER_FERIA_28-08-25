

CREATE TABLE Excibicion (
    id_excibicion INT IDENTITY(1,1) PRIMARY KEY,
    ciudad VARCHAR(100) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL
);

CREATE TABLE Pabellon (
    id_pabellon INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tematica VARCHAR(100),
    capacidad INT CHECK (capacidad > 0),
    id_excibicion INT NOT NULL,
    FOREIGN KEY (id_excibicion) REFERENCES Excibicion(id_excibicion)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Empresa (
    id_empresa INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    direccion VARCHAR(150)
);

CREATE TABLE Stand (
    id_stand INT IDENTITY(1,1) PRIMARY KEY,
    numero INT NOT NULL,
    id_pabellon INT NOT NULL,
    id_empresa INT NOT NULL,
    FOREIGN KEY (id_pabellon) REFERENCES Pabellon(id_pabellon)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_empresa) REFERENCES Empresa(id_empresa)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Producto (
    id_producto INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    id_stand INT NOT NULL,
    FOREIGN KEY (id_stand) REFERENCES Stand(id_stand)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Patrocinio (
    id_patrocinio INT IDENTITY(1,1) PRIMARY KEY,
    id_empresa INT NOT NULL,
    FOREIGN KEY (id_empresa) REFERENCES Empresa(id_empresa)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Responsable (
    id_responsable INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    cargo VARCHAR(50),
    telefono VARCHAR(20),
    id_producto INT NOT NULL, -- un producto tiene un solo responsable
    FOREIGN KEY (id_producto) REFERENCES Producto(id_producto)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Entrada (
    id_entrada INT IDENTITY(1,1) PRIMARY KEY,
    tipo VARCHAR(50) NOT NULL,
    precio DECIMAL(10,2) CHECK (precio >= 0)
);

CREATE TABLE Visitante (
    id_visitante INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    documento VARCHAR(20) NOT NULL,
    id_entrada INT NOT NULL,
    FOREIGN KEY (id_entrada) REFERENCES Entrada(id_entrada)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Ponente (
    id_ponente INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    especialidad VARCHAR(100),
    contacto VARCHAR(100)
);

CREATE TABLE Charla (
    id_charla INT IDENTITY(1,1) PRIMARY KEY,
    tema VARCHAR(150) NOT NULL,
    hora TIME NOT NULL,
    id_ponente INT NOT NULL,
    FOREIGN KEY (id_ponente) REFERENCES Ponente(id_ponente)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Asistencia (
    id_asistencia INT IDENTITY(1,1) PRIMARY KEY,
    id_visitante INT NOT NULL,
    id_charla INT NOT NULL,
    FOREIGN KEY (id_visitante) REFERENCES Visitante(id_visitante)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_charla) REFERENCES Charla(id_charla)
        ON DELETE CASCADE ON UPDATE CASCADE
);

