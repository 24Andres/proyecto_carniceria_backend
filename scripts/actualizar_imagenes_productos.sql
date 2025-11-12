-- Script para actualizar imágenes de productos del catálogo
-- Ejecutar estas consultas paso a paso

-- PASO 1: Ver productos del catálogo con sus fechas de creación
SELECT 
    id_producto,
    nombre_producto,
    imagen,
    fecha_creacion,
    fecha_actualizacion
FROM productos 
WHERE mostrar_en_catalogo = 1 
  AND estado = 'activo'
ORDER BY fecha_creacion DESC;

-- PASO 2: Ver las imágenes más recientes disponibles
-- (Las imágenes están ordenadas por fecha de creación/modificación)
-- Imágenes más recientes del 07/11/2025:
-- - imagen-1762542038350-769876994.jpg (14:00:38)
-- - imagen-1762541406092-337806056.jpg (13:50:06)
-- - imagen-1762541192389-865272665.jpg (13:46:32)
-- - imagen-1762541103823-116721584.jpg (13:45:03)
-- - imagen-1762540718537-945875051.jpg (13:38:38)
-- - imagen-1762538037014-603265852.jpg (12:53:57)
-- - imagen-1762537780975-427014180.jpg (12:49:40)

-- PASO 3: Actualizar productos con imágenes
-- IMPORTANTE: Ajusta los nombres de archivo según corresponda a cada producto
-- Si no estás seguro, es mejor usar el módulo de administración para subir las imágenes

-- Ejemplo para actualizar los 3 productos:
-- (Descomenta y ajusta según corresponda)

-- UPDATE productos 
-- SET imagen = 'imagen-1762537780975-427014180.jpg' 
-- WHERE id_producto = 8 AND nombre_producto = 'Caderita Especial';

-- UPDATE productos 
-- SET imagen = 'imagen-1762538037014-603265852.jpg' 
-- WHERE id_producto = 9 AND nombre_producto = 'Pechuga';

-- UPDATE productos 
-- SET imagen = 'imagen-1762540718537-945875051.jpg' 
-- WHERE id_producto = 10 AND nombre_producto = 'pierna de cercdo';

-- PASO 4: Verificar que se actualizaron correctamente
-- SELECT id_producto, nombre_producto, imagen 
-- FROM productos 
-- WHERE mostrar_en_catalogo = 1 AND estado = 'activo';

