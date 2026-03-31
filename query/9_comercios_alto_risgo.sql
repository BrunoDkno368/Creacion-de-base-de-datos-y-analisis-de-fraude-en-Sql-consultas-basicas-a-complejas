SELECT 
    co.nombre,
    co.riesgo,
    COUNT(*) total,
    SUM(t.fraude) fraude
FROM transacciones t
JOIN comercios co ON t.id_comercio = co.id_comercio
WHERE co.riesgo = 3
GROUP BY co.nombre;