SELECT pais, COUNT(*) total, SUM(fraude) fraude
FROM transacciones
GROUP BY pais;