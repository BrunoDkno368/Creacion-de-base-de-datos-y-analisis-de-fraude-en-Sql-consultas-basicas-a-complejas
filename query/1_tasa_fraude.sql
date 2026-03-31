SELECT 
    COUNT(*) total,
    SUM(fraude) fraude,
    SUM(fraude)/COUNT(*) AS tasa
FROM transacciones;