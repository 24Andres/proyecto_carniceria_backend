# 📋 Guía de Verificación de Imágenes de Productos

Esta guía te ayudará a verificar y diagnosticar problemas con las imágenes de productos en el backend.

## 🔍 Verificaciones a Realizar

### 1. Verificar Logs en la Consola del Backend

Cuando creas o actualizas un producto, revisa la consola del backend para estos logs:

#### Al Crear un Producto:
- ✅ `🔄 Creando producto...`
- ✅ `📋 req.body:` - Muestra todos los datos recibidos
- ✅ `📋 req.file:` - Muestra información del archivo si se envió, o `null` si no
- ✅ `📁 Archivo guardado: nombre-archivo.jpg` - Solo aparece si se guardó un archivo
- ✅ `📁 URL de acceso: http://localhost:3000/uploads/productos/nombre-archivo.jpg`
- ✅ `✅ Campo imagen en datosProducto:` - Muestra el nombre del archivo que se guardará
- ✅ `📋 Datos del producto a insertar:` - Muestra todos los datos que se insertarán en la BD

#### Al Actualizar un Producto:
- ✅ `🔄 Actualizando producto ID: X`
- ✅ `📋 req.body:` - Muestra todos los datos recibidos
- ✅ `📋 req.file:` - Muestra información del archivo nuevo si se envió
- ✅ `📁 Nueva imagen guardada:` - Solo aparece si se subió una nueva imagen
- ✅ `📁 Manteniendo imagen actual:` - Aparece si se mantiene la imagen existente
- ✅ `⚠️ No se actualizará el campo imagen` - Aparece si no hay archivo nuevo ni imagen_actual
- ✅ `✅ Producto actualizado correctamente`
- ✅ `📋 Producto actualizado:` - Muestra el producto después de la actualización

### 2. Verificar en la Base de Datos

Ejecuta el script SQL completo:

```bash
# Desde tu cliente MySQL (MySQL Workbench, phpMyAdmin, etc.)
# Ejecuta el archivo: scripts/verificar_imagenes_productos_completo.sql
```

O ejecuta estas consultas manualmente:

#### Ver productos más recientes:
```sql
SELECT 
    id_producto,
    nombre_producto,
    imagen,
    mostrar_en_catalogo,
    estado,
    fecha_creacion
FROM productos 
ORDER BY fecha_creacion DESC 
LIMIT 5;
```

#### Ver productos sin imagen:
```sql
SELECT 
    id_producto,
    nombre_producto,
    imagen,
    estado,
    mostrar_en_catalogo
FROM productos 
WHERE mostrar_en_catalogo = 1 
  AND estado = 'activo'
  AND (imagen IS NULL OR imagen = '' OR imagen = 'null');
```

### 3. Verificar Archivos Físicos

Ejecuta el script PowerShell:

```powershell
# Desde PowerShell en la raíz del proyecto
.\scripts\verificar_archivos_imagenes.ps1
```

O manualmente:

```powershell
# Ver archivos más recientes
Get-ChildItem "uploads\productos" -File | Sort-Object LastWriteTime -Descending | Select-Object -First 5 Name, LastWriteTime, Length

# Ver todos los archivos
Get-ChildItem "uploads\productos" -File | Format-Table Name, Length, LastWriteTime
```

### 4. Verificar cuando se Actualiza desde Inventario Inicial

Cuando actualizas un producto que viene del Inventario Inicial:

1. **Verifica en el Frontend:**
   - ¿Se está enviando la imagen en el FormData?
   - ¿El campo `imagen_actual` contiene el nombre del archivo actual?
   - ¿Se está enviando un nuevo archivo en el campo `imagen`?

2. **Verifica en el Backend (logs):**
   - `📋 req.file:` - Debe mostrar el archivo si se envió uno nuevo
   - `📋 req.body.imagen_actual:` - Debe contener el nombre del archivo actual si no se envía uno nuevo

3. **Verifica en la Base de Datos:**
   - Ejecuta la consulta para ver el producto actualizado
   - Verifica que el campo `imagen` tenga un valor

## 🐛 Problemas Comunes y Soluciones

### Problema 1: La imagen no se guarda al crear un producto

**Síntomas:**
- El log muestra `⚠️ No se recibió archivo de imagen`
- El campo `imagen` en la BD es `NULL`

**Soluciones:**
1. Verifica que el frontend esté enviando el archivo en un FormData
2. Verifica que el campo del formulario se llame `imagen`
3. Verifica que el Content-Type sea `multipart/form-data`
4. Revisa los logs de multer para ver si hay errores

### Problema 2: La imagen se pierde al actualizar un producto

**Síntomas:**
- El producto tenía imagen antes
- Después de actualizar, el campo `imagen` es `NULL`

**Soluciones:**
1. Verifica que el frontend envíe `imagen_actual` con el nombre del archivo actual
2. Si no se envía un archivo nuevo, el backend debe recibir `imagen_actual`
3. Revisa los logs para ver qué se recibió en `req.body.imagen_actual`

### Problema 3: El archivo se guarda pero no se muestra

**Síntomas:**
- El archivo existe en `uploads/productos/`
- El campo `imagen` en la BD tiene el nombre correcto
- Pero la imagen no se muestra en el frontend

**Soluciones:**
1. Verifica que el servidor esté sirviendo archivos estáticos desde `/uploads`
2. Verifica la URL: `http://localhost:3000/uploads/productos/nombre-archivo.jpg`
3. Verifica que el nombre del archivo en la BD coincida con el archivo físico

## 📝 Checklist de Verificación

Usa este checklist cuando tengas problemas con imágenes:

- [ ] Verificar logs del backend al crear/actualizar
- [ ] Verificar que `req.file` no sea `null` (si se envió archivo)
- [ ] Verificar que el campo `imagen` en `datosProducto` tenga valor
- [ ] Verificar en la BD que el campo `imagen` tenga un valor
- [ ] Verificar que el archivo físico exista en `uploads/productos/`
- [ ] Verificar que el nombre del archivo en la BD coincida con el archivo físico
- [ ] Verificar que el servidor esté sirviendo archivos estáticos
- [ ] Verificar la URL de acceso en el navegador

## 🔧 Configuración del Backend

### Middleware de Multer

El middleware de multer está configurado en `src/app.js`:

- **Ruta de destino:** `uploads/productos/`
- **Tamaño máximo:** 5MB
- **Tipos permitidos:** Solo imágenes (`image/*`)
- **Campo del formulario:** `imagen`
- **Aplicado a:** Solo rutas POST y PUT de `/api/productos`

### Servidor de Archivos Estáticos

Los archivos se sirven desde:
- **URL:** `http://localhost:3000/uploads/productos/nombre-archivo.jpg`
- **Ruta física:** `backend_delicias_diestra/uploads/productos/nombre-archivo.jpg`

## 📞 Soporte

Si después de seguir esta guía aún tienes problemas:

1. Revisa los logs completos del backend
2. Verifica la configuración de multer
3. Verifica que la carpeta `uploads/productos` exista y tenga permisos de escritura
4. Verifica que el frontend esté enviando los datos correctamente

