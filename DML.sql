USE FERIA2;
INSERT INTO Excibicion (ciudad, fecha_inicio, fecha_fin)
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


INSERT INTO Pabellon (nombre, tematica, capacidad, id_excibicion)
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


INSERT INTO Empresa (nombre, telefono, direccion)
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


INSERT INTO Stand (numero, id_pabellon, id_empresa)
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


INSERT INTO Producto (nombre, descripcion, id_stand)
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


INSERT INTO Patrocinio (id_empresa)
VALUES
(1),(2),(3),(4),(5),(6),(7),(8),(9),(10);


INSERT INTO Responsable (nombre, cargo, telefono, id_producto)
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


INSERT INTO Entrada (tipo, precio)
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


INSERT INTO Visitante (nombre, documento, id_entrada)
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


INSERT INTO Ponente (nombre, especialidad, contacto)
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


INSERT INTO Charla (tema, hora, id_ponente)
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

INSERT INTO Asistencia (id_visitante, id_charla)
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


