-- Script para verificar productos sin imagen y ayudar a actualizarlos
-- Ejecutar este script para ver qué productos necesitan imágenes

-- 1. Ver productos del catálogo sin imagen
SELECT 
    id_producto,
    nombre_producto,
    imagen,
    estado,
    mostrar_en_catalogo
FROM productos 
WHERE mostrar_en_catalogo = 1 
  AND estado = 'activo'
  AND (imagen IS NULL OR imagen = '' OR imagen = 'null')
ORDER BY id_producto;

-- 2. Ver TODOS los productos y sus imágenes (para referencia)
SELECT 
    id_producto,
    nombre_producto,
    imagen,
    estado,
    mostrar_en_catalogo
FROM productos 
ORDER BY id_producto;

-- 3. Si tienes imágenes en la carpeta uploads/productos/ y quieres actualizar manualmente:
-- Ejemplo: Actualizar un producto específico con el nombre de la imagen
-- UPDATE productos 
-- SET imagen = 'nombre-del-archivo.jpg' 
-- WHERE id_producto = 8;

-- NOTA: Reemplaza 'nombre-del-archivo.jpg' con el nombre real del archivo de imagen
-- que está en la carpeta: backend_delicias_diestra/uploads/productos/

