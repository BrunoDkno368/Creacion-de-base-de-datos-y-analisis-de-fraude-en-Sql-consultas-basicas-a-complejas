SELECT 
    cu.id_cliente,
    COUNT(DISTINCT t.pais) paises_distintos
FROM transacciones t
JOIN cuentas cu ON t.id_cuenta = cu.id_cuenta
GROUP BY cu.id_cliente
HAVING paises_distintos > 1;