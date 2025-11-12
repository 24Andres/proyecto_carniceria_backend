-- ============================================
-- SCRIPT DE VERIFICACIÓN COMPLETO DE IMÁGENES
-- ============================================
-- Este script verifica el estado de las imágenes de productos en la base de datos

-- 1. PRODUCTOS MÁS RECIENTES Y SUS IMÁGENES
-- Verifica los últimos 5 productos creados
SELECT 
    id_producto,
    nombre_producto,
    imagen,
    mostrar_en_catalogo,
    estado,
    fecha_creacion,
    fecha_actualizacion
FROM productos 
ORDER BY fecha_creacion DESC 
LIMIT 5;

-- 2. PRODUCTOS DEL CATÁLOGO SIN IMAGEN
-- Productos que deberían mostrarse pero no tienen imagen
SELECT 
    id_producto,
    nombre_producto,
    imagen,
    estado,
    mostrar_en_catalogo,
    fecha_creacion
FROM productos 
WHERE mostrar_en_catalogo = 1 
  AND estado = 'activo'
  AND (imagen IS NULL OR imagen = '' OR imagen = 'null')
ORDER BY fecha_creacion DESC;

-- 3. PRODUCTOS CON IMAGEN
-- Verifica productos que SÍ tienen imagen asignada
SELECT 
    id_producto,
    nombre_producto,
    imagen,
    estado,
    mostrar_en_catalogo,
    fecha_creacion
FROM productos 
WHERE imagen IS NOT NULL 
  AND imagen != '' 
  AND imagen != 'null'
ORDER BY fecha_creacion DESC;

-- 4. RESUMEN ESTADÍSTICO
-- Cuenta productos con y sin imagen
SELECT 
    COUNT(*) as total_productos,
    SUM(CASE WHEN imagen IS NOT NULL AND imagen != '' AND imagen != 'null' THEN 1 ELSE 0 END) as con_imagen,
    SUM(CASE WHEN imagen IS NULL OR imagen = '' OR imagen = 'null' THEN 1 ELSE 0 END) as sin_imagen,
    SUM(CASE WHEN mostrar_en_catalogo = 1 AND estado = 'activo' AND (imagen IS NULL OR imagen = '' OR imagen = 'null') THEN 1 ELSE 0 END) as catalogo_sin_imagen
FROM productos;

-- 5. PRODUCTOS ACTUALIZADOS RECIENTEMENTE
-- Verifica productos que fueron actualizados recientemente
SELECT 
    id_producto,
    nombre_producto,
    imagen,
    estado,
    mostrar_en_catalogo,
    fecha_creacion,
    fecha_actualizacion
FROM productos 
WHERE fecha_actualizacion IS NOT NULL
ORDER BY fecha_actualizacion DESC 
LIMIT 10;

-- 6. VERIFICAR PRODUCTOS ESPECÍFICOS
-- Reemplaza los IDs con los productos que quieras verificar
-- SELECT 
--     id_producto,
--     nombre_producto,
--     imagen,
--     estado,
--     mostrar_en_catalogo
-- FROM productos 
-- WHERE id_producto IN (1, 2, 3, 4, 5);

