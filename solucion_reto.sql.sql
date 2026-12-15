
SELECT 
    region,
    COUNT(*) AS pedidos,
    COUNT(DISTINCT customer_id) AS clientes_distintos,
    SUM(amount) AS ventas_totales,
    AVG(amount) AS ticket_medio
FROM orders
WHERE order_status = 'paid'
GROUP BY region
ORDER BY ventas_totales DESC;



# p1. Crear categorias

SELECT order_id, amount,
       CASE 
           WHEN amount >= 100 THEN 'Alto'
           WHEN amount >= 60 THEN 'Medio'
           ELSE 'Bajo' 
       END AS ticket
FROM orders 
ORDER BY order_id;


# ML08.1 Pedidos pagados

SELECT COUNT(*) AS pedidos, 
       SUM(amount) AS ventas, 
       AVG(amount) AS ticket_medio
FROM orders 
WHERE order_status = 'paid';


 # ML08.2 Orden min and max

SELECT MIN(amount) AS minimo, 
       MAX(amount) AS maximo
FROM orders 
WHERE order_status = 'paid';


 #ML08.3 Valores no nulos

SELECT COUNT(*) AS clientes, 
       COUNT(email) AS correos
FROM customers;

#p2. Métricas globales

SELECT 
    COUNT(*) AS total_pedidos,
    COUNT(CASE WHEN order_status = 'paid' THEN 1 END) AS pedidos_pagados
FROM orders;

# Calculo suma, media minimo

SELECT 
    SUM(amount) AS ventas_totales,
    AVG(amount) AS ticket_medio,
    MIN(amount) AS pedido_minimo,
    MAX(amount) AS pedido_maximo
FROM orders
WHERE order_status = 'paid';


# Clientes registrados

SELECT 
    COUNT(*) AS total_clientes, 
    COUNT(email) AS clientes_con_correo
FROM customers;


# p3. Métrica por segmento

SELECT 
    order_status, 
    COUNT(*) AS pedidos
FROM orders
GROUP BY order_status
ORDER BY pedidos DESC;


# Pedidos pagados por region

SELECT 
    region, 
    COUNT(*) AS pedidos_pagados,
    SUM(amount) AS ventas_totales
FROM orders
WHERE order_status = 'paid'
GROUP BY region
ORDER BY ventas_totales DESC

# Ticket medio pagado por region

SELECT 
    region, 
    AVG(amount) AS ticket_medio
FROM orders
WHERE order_status = 'paid'
GROUP BY region
ORDER BY ticket_medio DESC;

# Clientes distintos por región

SELECT 
    region, 
    COUNT(*) AS total_pedidos,
    COUNT(DISTINCT customer_id) AS clientes_distintos
FROM orders
GROUP BY region
ORDER BY region;

