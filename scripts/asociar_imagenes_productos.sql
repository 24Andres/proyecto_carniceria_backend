-- Script para verificar y asociar imágenes a productos
-- Ejecutar estas consultas para ver el estado actual

-- 1. Ver productos del catálogo y sus imágenes actuales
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

-- 2. Ver productos SIN imagen (necesitan actualización)
SELECT 
    id_producto,
    nombre_producto,
    imagen,
    fecha_creacion
FROM productos 
WHERE mostrar_en_catalogo = 1 
  AND estado = 'activo'
  AND (imagen IS NULL OR imagen = '' OR imagen = 'null')
ORDER BY fecha_creacion DESC;

-- 3. Ver TODOS los productos con sus imágenes (para referencia completa)
SELECT 
    id_producto,
    nombre_producto,
    imagen,
    estado,
    mostrar_en_catalogo,
    fecha_creacion
FROM productos 
ORDER BY fecha_creacion DESC;

-- ============================================
-- ACTUALIZACIONES MANUALES (ejecutar según necesidad)
-- ============================================

-- IMPORTANTE: Las imágenes más recientes son:
-- - imagen-1762542038350-769876994.jpg (07/11/2025 14:00:38)
-- - imagen-1762541406092-337806056.jpg (07/11/2025 13:50:06)
-- - imagen-1762541192389-865272665.jpg (07/11/2025 13:46:32)
-- - imagen-1762541103823-116721584.jpg (07/11/2025 13:45:03)
-- - imagen-1762540718537-945875051.jpg (07/11/2025 13:38:38)
-- - imagen-1762538037014-603265852.jpg (07/11/2025 12:53:57)
-- - imagen-1762537780975-427014180.jpg (07/11/2025 12:49:40) - Esta es la más reciente antes de hoy

-- Ejemplo: Actualizar productos según su fecha de creación
-- (Ajusta los nombres de archivo según corresponda)

-- Producto ID 8: Caderita Especial
-- UPDATE productos 
-- SET imagen = 'imagen-1762537780975-427014180.jpg' 
-- WHERE id_producto = 8;

-- Producto ID 9: Pechuga
-- UPDATE productos 
-- SET imagen = 'imagen-1762538037014-603265852.jpg' 
-- WHERE id_producto = 9;

-- Producto ID 10: pierna de cercdo
-- UPDATE productos 
-- SET imagen = 'imagen-1762540718537-945875051.jpg' 
-- WHERE id_producto = 10;

-- NOTA: Descomenta las líneas UPDATE y ajusta los nombres de archivo
-- según corresponda a cada producto. Es mejor hacerlo desde el módulo
-- de administración para asegurar que la imagen sea la correcta.

