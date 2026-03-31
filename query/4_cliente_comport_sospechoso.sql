SELECT 
    cu.id_cliente,
    COUNT(*) transacciones,
    SUM(t.fraude) fraude
FROM transacciones t
JOIN cuentas cu ON t.id_cuenta = cu.id_cuenta
GROUP BY cu.id_cliente
HAVING fraude > 5;