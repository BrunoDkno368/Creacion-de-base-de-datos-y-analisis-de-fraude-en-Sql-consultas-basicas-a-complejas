SELECT *
FROM transacciones
WHERE monto > (
    SELECT AVG(monto) * 3 FROM transacciones
);