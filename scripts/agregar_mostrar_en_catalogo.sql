-- Script para agregar el campo mostrar_en_catalogo a la tabla productos
-- Este campo indica si el producto debe mostrarse en el catálogo público

-- Agregar el campo mostrar_en_catalogo (BOOLEAN, por defecto TRUE para productos existentes)
ALTER TABLE productos 
ADD COLUMN mostrar_en_catalogo BOOLEAN DEFAULT TRUE NOT NULL 
AFTER estado;

-- Actualizar productos existentes: todos se muestran en catálogo por defecto
-- Usando WHERE con columna KEY para evitar error de safe update mode
UPDATE productos 
SET mostrar_en_catalogo = TRUE 
WHERE id_producto > 0;

-- Comentario: Los productos creados desde Inventario Inicial tendrán mostrar_en_catalogo = FALSE
-- Los productos creados desde Crear Producto tendrán mostrar_en_catalogo = TRUE

