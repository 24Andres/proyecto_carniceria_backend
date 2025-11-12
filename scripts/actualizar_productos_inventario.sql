-- Script para actualizar productos existentes creados desde Inventario Inicial
-- Establece mostrar_en_catalogo = FALSE para productos que probablemente fueron creados desde inventario
-- (productos con precio_producto = 0.01 y sin imagen)

-- IMPORTANTE: Ejecutar primero agregar_mostrar_en_catalogo.sql

-- Actualizar productos que probablemente fueron creados desde Inventario Inicial
-- Criterios: precio_producto = 0.01 (valor por defecto que usamos) y sin imagen
-- Usando WHERE con columna KEY para evitar error de safe update mode
UPDATE productos 
SET mostrar_en_catalogo = FALSE 
WHERE id_producto > 0
  AND precio_producto = 0.01 
  AND (imagen IS NULL OR imagen = '');

-- Verificar productos actualizados
SELECT 
    id_producto,
    nombre_producto,
    precio_producto,
    imagen,
    mostrar_en_catalogo,
    estado
FROM productos
WHERE mostrar_en_catalogo = FALSE
ORDER BY fecha_creacion DESC;

