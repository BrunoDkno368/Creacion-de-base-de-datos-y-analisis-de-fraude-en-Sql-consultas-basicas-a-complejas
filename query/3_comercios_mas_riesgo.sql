SELECT 
    c.nombre,
    COUNT(*) total,
    SUM(t.fraude) fraude
FROM transacciones t
JOIN comercios c ON t.id_comercio = c.id_comercio
GROUP BY c.nombre
ORDER BY fraude DESC;