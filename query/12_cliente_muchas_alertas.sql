SELECT 
    cu.id_cliente,
    COUNT(a.id_alerta) alertas
FROM alertas_fraude a
JOIN transacciones t ON a.id_transaccion = t.id_transaccion
JOIN cuentas cu ON t.id_cuenta = cu.id_cuenta
GROUP BY cu.id_cliente
ORDER BY alertas DESC;