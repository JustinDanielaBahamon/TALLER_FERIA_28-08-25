USE FERIA2;

SELECT 
    e.nombre AS Empresa,
    p.nombre AS Producto,
    pb.nombre AS Pabellon,
    ex.ciudad AS Ciudad_Exhibicion
FROM Empresa e
JOIN Stand s ON e.id_empresa = s.id_empresa
JOIN Producto p ON s.id_stand = p.id_stand
JOIN Pabellon pb ON s.id_pabellon = pb.id_pabellon
JOIN Excibicion ex ON pb.id_excibicion = ex.id_excibicion
ORDER BY ex.ciudad, pb.nombre, e.nombre;

SELECT 
    v.nombre AS Visitante,
    v.documento,
    c.tema AS Charla,
    p.nombre AS Ponente,
    c.hora
FROM Asistencia a
JOIN Visitante v ON a.id_visitante = v.id_visitante
JOIN Charla c ON a.id_charla = c.id_charla
JOIN Ponente p ON c.id_ponente = p.id_ponente
ORDER BY c.hora, v.nombre;

SELECT 
    em.nombre AS EmpresaPatrocinadora,
    pr.nombre AS Producto,
    pb.nombre AS Pabellon,
    ex.ciudad AS Ciudad_Exhibicion
FROM Patrocinio pa
JOIN Empresa em ON pa.id_empresa = em.id_empresa
JOIN Stand st ON em.id_empresa = st.id_empresa
JOIN Producto pr ON st.id_stand = pr.id_stand
JOIN Pabellon pb ON st.id_pabellon = pb.id_pabellon
JOIN Excibicion ex ON pb.id_excibicion = ex.id_excibicion
ORDER BY ex.ciudad, pb.nombre, em.nombre;
