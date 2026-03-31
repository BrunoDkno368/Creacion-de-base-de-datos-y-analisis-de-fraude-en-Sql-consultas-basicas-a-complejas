SELECT 
    t.id_cuenta,
    COUNT(*) total,
    SUM(fraude) fraude
FROM transacciones t
GROUP BY t.id_cuenta
ORDER BY fraude DESC
LIMIT 10;