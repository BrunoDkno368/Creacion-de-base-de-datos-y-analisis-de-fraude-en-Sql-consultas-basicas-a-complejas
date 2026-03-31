SELECT 
    id_cuenta,
    DATE(fecha) dia,
    COUNT(*) cantidad
FROM transacciones
GROUP BY id_cuenta, DATE(fecha)
HAVING cantidad > 20;