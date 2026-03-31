SELECT 
    id_cuenta,
    COUNT(DISTINCT dispositivo) dispositivos
FROM transacciones
GROUP BY id_cuenta
HAVING dispositivos > 2;