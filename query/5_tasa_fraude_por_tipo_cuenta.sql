SELECT 
    cu.tipo_cuenta,
    COUNT(*) total,
    SUM(t.fraude) fraude,
    SUM(t.fraude) * 1.0 / COUNT(*) tasa_fraude
FROM transacciones t
JOIN cuentas cu ON t.id_cuenta = cu.id_cuenta
GROUP BY cu.tipo_cuenta;