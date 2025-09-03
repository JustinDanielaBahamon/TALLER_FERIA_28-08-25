IF OBJECT_ID('dbo.Crear_Insertar_Reportar_Feria2', 'P') IS NOT NULL
    DROP PROCEDURE dbo.Crear_Insertar_Reportar_Feria2;
GO

CREATE PROCEDURE Crear_Insertar_Reportar_Feria2
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        -- 1) CREAR BASE DE DATOS
        IF DB_ID(N'FERIA2') IS NULL
            EXEC(N'CREATE DATABASE [FERIA2];');

        -- 2) CREAR TABLAS (DDL)
        
        -- Excibicion
        IF OBJECT_ID(N'FERIA2.dbo.Excibicion','U') IS NULL
        EXEC(N'
            CREATE TABLE FERIA2.dbo.Excibicion (
                id_excibicion INT IDENTITY(1,1) PRIMARY KEY,
                ciudad VARCHAR(100) NOT NULL,
                fecha_inicio DATE NOT NULL,
                fecha_fin DATE NOT NULL
            );
        ');

        -- Pabellon
        IF OBJECT_ID(N'FERIA2.dbo.Pabellon','U') IS NULL
        EXEC(N'
            CREATE TABLE FERIA2.dbo.Pabellon (
                id_pabellon INT IDENTITY(1,1) PRIMARY KEY,
                nombre VARCHAR(100) NOT NULL,
                tematica VARCHAR(100),
                capacidad INT CHECK (capacidad > 0),
                id_excibicion INT NOT NULL,
                FOREIGN KEY (id_excibicion) REFERENCES FERIA2.dbo.Excibicion(id_excibicion)
                    ON DELETE CASCADE ON UPDATE CASCADE
            );
        ');

        -- Empresa
        IF OBJECT_ID(N'FERIA2.dbo.Empresa','U') IS NULL
        EXEC(N'
            CREATE TABLE FERIA2.dbo.Empresa (
                id_empresa INT IDENTITY(1,1) PRIMARY KEY,
                nombre VARCHAR(100) NOT NULL,
                telefono VARCHAR(20),
                direccion VARCHAR(150)
            );
        ');

        -- Stand
        IF OBJECT_ID(N'FERIA2.dbo.Stand','U') IS NULL
        EXEC(N'
            CREATE TABLE FERIA2.dbo.Stand (
                id_stand INT IDENTITY(1,1) PRIMARY KEY,
                numero INT NOT NULL,
                id_pabellon INT NOT NULL,
                id_empresa INT NOT NULL,
                FOREIGN KEY (id_pabellon) REFERENCES FERIA2.dbo.Pabellon(id_pabellon)
                    ON DELETE CASCADE ON UPDATE CASCADE,
                FOREIGN KEY (id_empresa) REFERENCES FERIA2.dbo.Empresa(id_empresa)
                    ON DELETE CASCADE ON UPDATE CASCADE
            );
        ');

        -- Producto
        IF OBJECT_ID(N'FERIA2.dbo.Producto','U') IS NULL
        EXEC(N'
            CREATE TABLE FERIA2.dbo.Producto (
                id_producto INT IDENTITY(1,1) PRIMARY KEY,
                nombre VARCHAR(100) NOT NULL,
                descripcion TEXT,
                id_stand INT NOT NULL,
                FOREIGN KEY (id_stand) REFERENCES FERIA2.dbo.Stand(id_stand)
                    ON DELETE CASCADE ON UPDATE CASCADE
            );
        ');

        -- Patrocinio
        IF OBJECT_ID(N'FERIA2.dbo.Patrocinio','U') IS NULL
        EXEC(N'
            CREATE TABLE FERIA2.dbo.Patrocinio (
                id_patrocinio INT IDENTITY(1,1) PRIMARY KEY,
                id_empresa INT NOT NULL,
                FOREIGN KEY (id_empresa) REFERENCES FERIA2.dbo.Empresa(id_empresa)
                    ON DELETE CASCADE ON UPDATE CASCADE
            );
        ');

        -- Responsable
        IF OBJECT_ID(N'FERIA2.dbo.Responsable','U') IS NULL
        EXEC(N'
            CREATE TABLE FERIA2.dbo.Responsable (
                id_responsable INT IDENTITY(1,1) PRIMARY KEY,
                nombre VARCHAR(100) NOT NULL,
                cargo VARCHAR(50),
                telefono VARCHAR(20),
                id_producto INT NOT NULL,
                FOREIGN KEY (id_producto) REFERENCES FERIA2.dbo.Producto(id_producto)
                    ON DELETE CASCADE ON UPDATE CASCADE
            );
        ');

        -- Entrada
        IF OBJECT_ID(N'FERIA2.dbo.Entrada','U') IS NULL
        EXEC(N'
            CREATE TABLE FERIA2.dbo.Entrada (
                id_entrada INT IDENTITY(1,1) PRIMARY KEY,
                tipo VARCHAR(50) NOT NULL,
                precio DECIMAL(10,2) CHECK (precio >= 0)
            );
        ');

        -- Visitante
        IF OBJECT_ID(N'FERIA2.dbo.Visitante','U') IS NULL
        EXEC(N'
            CREATE TABLE FERIA2.dbo.Visitante (
                id_visitante INT IDENTITY(1,1) PRIMARY KEY,
                nombre VARCHAR(100) NOT NULL,
                documento VARCHAR(20) NOT NULL,
                id_entrada INT NOT NULL,
                FOREIGN KEY (id_entrada) REFERENCES FERIA2.dbo.Entrada(id_entrada)
                    ON DELETE CASCADE ON UPDATE CASCADE
            );
        ');

        -- Ponente
        IF OBJECT_ID(N'FERIA2.dbo.Ponente','U') IS NULL
        EXEC(N'
            CREATE TABLE FERIA2.dbo.Ponente (
                id_ponente INT IDENTITY(1,1) PRIMARY KEY,
                nombre VARCHAR(100) NOT NULL,
                especialidad VARCHAR(100),
                contacto VARCHAR(100)
            );
        ');

        -- Charla
        IF OBJECT_ID(N'FERIA2.dbo.Charla','U') IS NULL
        EXEC(N'
            CREATE TABLE FERIA2.dbo.Charla (
                id_charla INT IDENTITY(1,1) PRIMARY KEY,
                tema VARCHAR(150) NOT NULL,
                hora TIME NOT NULL,
                id_ponente INT NOT NULL,
                FOREIGN KEY (id_ponente) REFERENCES FERIA2.dbo.Ponente(id_ponente)
                    ON DELETE CASCADE ON UPDATE CASCADE
            );
        ');

        -- Asistencia
        IF OBJECT_ID(N'FERIA2.dbo.Asistencia','U') IS NULL
        EXEC(N'
            CREATE TABLE FERIA2.dbo.Asistencia (
                id_asistencia INT IDENTITY(1,1) PRIMARY KEY,
                id_visitante INT NOT NULL,
                id_charla INT NOT NULL,
                FOREIGN KEY (id_visitante) REFERENCES FERIA2.dbo.Visitante(id_visitante)
                    ON DELETE CASCADE ON UPDATE CASCADE,
                FOREIGN KEY (id_charla) REFERENCES FERIA2.dbo.Charla(id_charla)
                    ON DELETE CASCADE ON UPDATE CASCADE
            );
        ');
        -- 3) INSERTS (DML)
BEGIN TRAN;

-- Excibicion
IF NOT EXISTS (SELECT 1 FROM FERIA2.dbo.Excibicion WHERE id_excibicion = 1)
INSERT INTO FERIA2.dbo.Excibicion (ciudad, fecha_inicio, fecha_fin)
VALUES
('Bogotá', '2025-09-01', '2025-09-10'),
('Medellín', '2025-10-05', '2025-10-12'),
('Cali', '2025-11-01', '2025-11-07'),
('Barranquilla', '2026-01-15', '2026-01-20'),
('Cartagena', '2026-02-10', '2026-02-15'),
('Pereira', '2026-03-05', '2026-03-10'),
('Bucaramanga', '2026-04-01', '2026-04-07'),
('Santa Marta', '2026-05-12', '2026-05-18'),
('Manizales', '2026-06-08', '2026-06-14'),
('Cúcuta', '2026-07-20', '2026-07-25');

-- Pabellon
IF NOT EXISTS (SELECT 1 FROM FERIA2.dbo.Pabellon WHERE id_pabellon = 1)
INSERT INTO FERIA2.dbo.Pabellon (nombre, tematica, capacidad, id_excibicion)
VALUES
('Pabellon Innovación', 'Tecnología', 500, 1),
('Pabellon Sabores', 'Gastronomía', 300, 1),
('Pabellon Estilo', 'Moda', 400, 2),
('Pabellon Salud', 'Bienestar', 350, 3),
('Pabellon Arte', 'Arte Moderno', 250, 4),
('Pabellon Ciencia', 'Investigación', 450, 5),
('Pabellon Música', 'Conciertos', 600, 6),
('Pabellon Cine', 'Audiovisuales', 320, 7),
('Pabellon Deportes', 'Fitness', 380, 8),
('Pabellon Turismo', 'Cultura y Viajes', 290, 9);

-- Empresa
IF NOT EXISTS (SELECT 1 FROM FERIA2.dbo.Empresa WHERE id_empresa = 1)
INSERT INTO FERIA2.dbo.Empresa (nombre, telefono, direccion)
VALUES
('TechCol', '3101111111', 'Calle 10 #20-30, Bogotá'),
('Delicias Andinas', '3102222222', 'Cra 15 #45-20, Medellín'),
('Moda Viva', '3103333333', 'Av. 3N #56-78, Cali'),
('BioHealth', '3104444444', 'Calle 50 #12-34, Barranquilla'),
('Arte Express', '3105555555', 'Cra 8 #23-45, Cartagena'),
('InnovaLab', '3106666666', 'Av. Circunvalar 12-60, Pereira'),
('MusicWorld', '3107777777', 'Cra 9 #67-89, Bucaramanga'),
('CinePlus', '3108888888', 'Av. 19 #100-20, Santa Marta'),
('FitLife', '3109999999', 'Cra 25 #33-12, Manizales'),
('TravelCo', '3110000000', 'Calle 80 #45-32, Cúcuta');

-- Stand
IF NOT EXISTS (SELECT 1 FROM FERIA2.dbo.Stand WHERE id_stand = 1)
INSERT INTO FERIA2.dbo.Stand (numero, id_pabellon, id_empresa)
VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5),
(6, 6, 6),
(7, 7, 7),
(8, 8, 8),
(9, 9, 9),
(10, 10, 10);

-- Producto
IF NOT EXISTS (SELECT 1 FROM FERIA2.dbo.Producto WHERE id_producto = 1)
INSERT INTO FERIA2.dbo.Producto (nombre, descripcion, id_stand)
VALUES
('Software ERP', 'Sistema empresarial', 1),
('Empanadas Gourmet', 'Receta típica mejorada', 2),
('Colección Verano', 'Moda fresca 2025', 3),
('Suplemento Natural', 'Vitaminas orgánicas', 4),
('Cuadro Moderno', 'Arte abstracto', 5),
('Robot Educativo', 'Aprendizaje STEM', 6),
('Guitarra Eléctrica', 'Instrumento profesional', 7),
('Cámara 4K', 'Producción audiovisual', 8),
('Pesas Ajustables', 'Entrenamiento funcional', 9),
('Guía de Viajes', 'Turismo internacional', 10);

-- Patrocinio
IF NOT EXISTS (SELECT 1 FROM FERIA2.dbo.Patrocinio WHERE id_patrocinio = 1)
INSERT INTO FERIA2.dbo.Patrocinio (id_empresa)
VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10);

-- Responsable
IF NOT EXISTS (SELECT 1 FROM FERIA2.dbo.Responsable WHERE id_responsable = 1)
INSERT INTO FERIA2.dbo.Responsable (nombre, cargo, telefono, id_producto)
VALUES
('Carlos Pérez', 'Gerente', '3201111111', 1),
('Ana Gómez', 'Chef', '3202222222', 2),
('Laura Torres', 'Diseñadora', '3203333333', 3),
('Luis Fernández', 'Nutricionista', '3204444444', 4),
('Marta Díaz', 'Artista', '3205555555', 5),
('Pedro Ramírez', 'Ingeniero', '3206666666', 6),
('Sofía Ríos', 'Músico', '3207777777', 7),
('Daniel Castro', 'Productor', '3208888888', 8),
('Andrea Morales', 'Entrenadora', '3209999999', 9),
('Jorge López', 'Agente de Viajes', '3210000000', 10);

-- Entrada
IF NOT EXISTS (SELECT 1 FROM FERIA2.dbo.Entrada WHERE id_entrada = 1)
INSERT INTO FERIA2.dbo.Entrada (tipo, precio)
VALUES
('General', 20000),
('VIP', 50000),
('Estudiante', 10000),
('Adulto Mayor', 15000),
('Niños', 8000),
('Corporativa', 100000),
('Prensa', 0),
('Expositor', 0),
('Invitado Especial', 0),
('Acceso Total', 150000);

-- Visitante
IF NOT EXISTS (SELECT 1 FROM FERIA2.dbo.Visitante WHERE id_visitante = 1)
INSERT INTO FERIA2.dbo.Visitante (nombre, documento, id_entrada)
VALUES
('Juan Martínez', '1002003001', 1),
('María López', '1002003002', 2),
('Pedro Sánchez', '1002003003', 3),
('Ana Torres', '1002003004', 4),
('Luis Díaz', '1002003005', 5),
('Carolina Ruiz', '1002003006', 6),
('Felipe Gómez', '1002003007', 7),
('Laura Méndez', '1002003008', 8),
('Andrés Cárdenas', '1002003009', 9),
('Sofía Herrera', '1002003010', 10);

-- Ponente
IF NOT EXISTS (SELECT 1 FROM FERIA2.dbo.Ponente WHERE id_ponente = 1)
INSERT INTO FERIA2.dbo.Ponente (nombre, especialidad, contacto)
VALUES
('Dr. Roberto Díaz', 'IA', 'roberto@ai.com'),
('Chef Sofía Ríos', 'Cocina Fusión', 'sofia@chef.com'),
('Paula Méndez', 'Alta Costura', 'paula@moda.com'),
('Carlos Medina', 'Salud Natural', 'carlos@bio.com'),
('Martín González', 'Pintura Moderna', 'martin@arte.com'),
('Lucía Fernández', 'Robótica', 'lucia@innova.com'),
('Diego Torres', 'Música', 'diego@music.com'),
('Verónica Álvarez', 'Cine', 'vero@cine.com'),
('Esteban Rodríguez', 'Fitness', 'esteban@fit.com'),
('Claudia Ramírez', 'Turismo', 'claudia@travel.com');

-- Charla
IF NOT EXISTS (SELECT 1 FROM FERIA2.dbo.Charla WHERE id_charla = 1)
INSERT INTO FERIA2.dbo.Charla (tema, hora, id_ponente)
VALUES
('El Futuro de la IA', '10:00:00', 1),
('Secretos de la Cocina Fusión', '11:00:00', 2),
('Tendencias de Moda', '12:00:00', 3),
('Vida Saludable', '13:00:00', 4),
('El Arte Abstracto', '14:00:00', 5),
('Robótica Educativa', '15:00:00', 6),
('La Música del Futuro', '16:00:00', 7),
('El Cine Digital', '17:00:00', 8),
('Fitness en Casa', '18:00:00', 9),
('Turismo Sostenible', '19:00:00', 10);

-- Asistencia
IF NOT EXISTS (SELECT 1 FROM FERIA2.dbo.Asistencia WHERE id_asistencia = 1)
INSERT INTO FERIA2.dbo.Asistencia (id_visitante, id_charla)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10);

COMMIT TRAN;

-- 4) Reportes
-- 4.1 Estado general: Empresas, Productos, Pabellones, Exhibiciones
EXEC(N'
    SELECT e.nombre AS Empresa,
           p.nombre AS Producto,
           pb.nombre AS Pabellon,
           ex.ciudad AS Ciudad_Exhibicion
    FROM FERIA2.dbo.Empresa e
    JOIN FERIA2.dbo.Stand s ON e.id_empresa = s.id_empresa
    JOIN FERIA2.dbo.Producto p ON s.id_stand = p.id_stand
    JOIN FERIA2.dbo.Pabellon pb ON s.id_pabellon = pb.id_pabellon
    JOIN FERIA2.dbo.Excibicion ex ON pb.id_excibicion = ex.id_excibicion
    ORDER BY ex.ciudad, pb.nombre, e.nombre;
');

-- 4.2 Agenda de Asistencias y Charlas
EXEC(N'
    SELECT v.nombre AS Visitante,
           v.documento,
           c.tema AS Charla,
           p.nombre AS Ponente,
           c.hora
    FROM FERIA2.dbo.Asistencia a
    JOIN FERIA2.dbo.Visitante v ON a.id_visitante = v.id_visitante
    JOIN FERIA2.dbo.Charla c ON a.id_charla = c.id_charla
    JOIN FERIA2.dbo.Ponente p ON c.id_ponente = p.id_ponente
    ORDER BY c.hora, v.nombre;
');

-- 4.3 Empresas Patrocinadoras, Productos y Pabellones
EXEC(N'
    SELECT em.nombre AS EmpresaPatrocinadora,
           pr.nombre AS Producto,
           pb.nombre AS Pabellon,
           ex.ciudad AS Ciudad_Exhibicion
    FROM FERIA2.dbo.Patrocinio pa
    JOIN FERIA2.dbo.Empresa em ON pa.id_empresa = em.id_empresa
    JOIN FERIA2.dbo.Stand st ON em.id_empresa = st.id_empresa
    JOIN FERIA2.dbo.Producto pr ON st.id_stand = pr.id_stand
    JOIN FERIA2.dbo.Pabellon pb ON st.id_pabellon = pb.id_pabellon
    JOIN FERIA2.dbo.Excibicion ex ON pb.id_excibicion = ex.id_excibicion
    ORDER BY ex.ciudad, pb.nombre, em.nombre;
');
END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRAN;
        THROW; 
    END CATCH
END;
GO

--para ejecutar el procedimiento almacenado
EXEC dbo.Crear_Insertar_Reportar_Feria2;