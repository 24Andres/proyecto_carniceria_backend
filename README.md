# 📋 CAMBIOS EN EL BACKEND - GUÍA PARA EL FRONTEND

## ⚠️ IMPORTANTE: Cambios en la estructura de la base de datos

El backend ha sido actualizado para trabajar con una nueva estructura de base de datos. A continuación se detallan todos los cambios que debes implementar en el frontend.

---

## 🔴 CAMBIOS CRÍTICOS - ENDPOINTS ELIMINADOS

### 1. **Endpoint `/api/inventario` - ELIMINADO**

- ❌ **Ya no existe** la ruta `/api/inventario`
- ✅ **El inventario ahora está directamente en productos**
- 📍 Ver sección "Cambios en Productos" para más detalles

### 2. **Endpoint `/api/ingredientes-receta` - ELIMINADO**

- ❌ **Ya no existe** la ruta `/api/ingredientes-receta`
- ✅ Los ingredientes base ahora están en la tabla `recetas` directamente
- 📍 Ver sección "Cambios en Recetas" para más detalles

---

## 📦 CAMBIOS EN PRODUCTOS (`/api/productos`)

### **Nuevos campos en la respuesta:**

```json
{
  "id_producto": 1,
  "nombre_producto": "Carne de Res", // ⚠️ ANTES: "nombre"
  "descripcion": "...",
  "precio_producto": 18000.0,
  "imagen": "res.jpg",
  "unidad_medida": "lb",

  // ✅ NUEVOS CAMPOS DE INVENTARIO (antes estaban en tabla separada)
  "inventario_inicial": 1500.0,
  "entrada_compras": 100.0,
  "salida_pedidos": 10.0,
  "stock_actual": 1590.0, // ⚠️ Calculado automáticamente (inventario_inicial + entrada_compras - salida_pedidos)
  "stock_minimo": 20.0,
  "costo": 18000.0,

  "estado": "activo",
  "id_categoria": 1,
  "categoria_nombre": "Carnes",
  "fecha_creacion": "2024-01-01T00:00:00.000Z",
  "fecha_actualizacion": "2024-01-01T00:00:00.000Z"
}
```

### **Cambios en nombres de campos:**

| Campo Antiguo       | Campo Nuevo                                                   |
| ------------------- | ------------------------------------------------------------- |
| `nombre`            | `nombre_producto`                                             |
| `cantidad_producto` | ❌ **ELIMINADO** (usar `stock_actual` o `inventario_inicial`) |

### **Al crear/actualizar productos:**

**Antes:**

```json
{
  "nombre": "Carne de Res",
  "cantidad_producto": 100,
  ...
}
```

**Ahora:**

```json
{
  "nombre_producto": "Carne de Res",
  "inventario_inicial": 100,
  "entrada_compras": 0,
  "salida_pedidos": 0,
  "stock_minimo": 20,
  "costo": 18000.00,
  ...
}
```

⚠️ **NOTA:** El campo `stock_actual` es **calculado automáticamente** por la base de datos, no se puede modificar directamente.

---

## 👥 CAMBIOS EN CLIENTES (`/api/clientes`)

### **Cambios en nombres de campos:**

| Campo Antiguo | Campo Nuevo        |
| ------------- | ------------------ |
| `nombre`      | `nombre_cliente`   |
| `apellido`    | `apellido_cliente` |

### **Ejemplo de respuesta:**

**Antes:**

```json
{
  "id_cliente": 1,
  "nombre": "Juan",
  "apellido": "Pérez",
  ...
}
```

**Ahora:**

```json
{
  "id_cliente": 1,
  "nombre_cliente": "Juan",
  "apellido_cliente": "Pérez",
  ...
}
```

---

## 🏢 CAMBIOS EN PROVEEDORES (`/api/proveedores`)

### **Cambios en nombres de campos:**

| Campo Antiguo      | Campo Nuevo        |
| ------------------ | ------------------ |
| `nombre_comercial` | `nombre_proveedor` |

### **Ejemplo de respuesta:**

**Antes:**

```json
{
  "id_proveedor": 1,
  "nombre_comercial": "Proveedor S.A.",
  ...
}
```

**Ahora:**

```json
{
  "id_proveedor": 1,
  "nombre_proveedor": "Proveedor S.A.",
  ...
}
```

---

## 👤 CAMBIOS EN USUARIOS (`/api/usuarios`)

### **Cambios en nombres de campos:**

| Campo Antiguo | Campo Nuevo      |
| ------------- | ---------------- |
| `nombre`      | `nombre_usuario` |

### **Ejemplo de respuesta:**

**Antes:**

```json
{
  "id_usuario": 1,
  "nombre": "Admin",
  "rol": "Administrador",
  ...
}
```

**Ahora:**

```json
{
  "id_usuario": 1,
  "nombre_usuario": "Admin",
  "rol": "Administrador",
  ...
}
```

---

## 🎭 CAMBIOS EN ROLES (`/api/roles`)

### **Cambios en nombres de campos:**

| Campo Antiguo | Campo Nuevo  |
| ------------- | ------------ |
| `nombre`      | `nombre_rol` |

### **Ejemplo de respuesta:**

**Antes:**

```json
{
  "id_rol": 1,
  "nombre": "Administrador",
  ...
}
```

**Ahora:**

```json
{
  "id_rol": 1,
  "nombre_rol": "Administrador",
  ...
}
```

---

## 📁 CAMBIOS EN CATEGORÍAS (`/api/categorias`)

### **Cambios en nombres de campos:**

| Campo Antiguo | Campo Nuevo        |
| ------------- | ------------------ |
| `nombre`      | `nombre_categoria` |

### **Ejemplo de respuesta:**

**Antes:**

```json
{
  "id_categoria": 1,
  "nombre": "Carnes",
  ...
}
```

**Ahora:**

```json
{
  "id_categoria": 1,
  "nombre_categoria": "Carnes",
  ...
}
```

---

## 🔐 CAMBIOS EN PERMISOS (`/api/permisos`)

### **Cambios en nombres de campos:**

| Campo Antiguo | Campo Nuevo      |
| ------------- | ---------------- |
| `nombre`      | `nombre_permiso` |

### **Ejemplo de respuesta:**

**Antes:**

```json
{
  "id_permiso": 1,
  "nombre": "Crear",
  ...
}
```

**Ahora:**

```json
{
  "id_permiso": 1,
  "nombre_permiso": "Crear",
  ...
}
```

---

## 📝 CAMBIOS EN RECETAS (`/api/recetas`)

### **Cambios en nombres de campos:**

| Campo Antiguo | Campo Nuevo     |
| ------------- | --------------- |
| `nombre`      | `nombre_receta` |

### **Nuevos campos agregados:**

```json
{
  "id_receta": 1,
  "nombre_receta": "Hamburguesa de Res", // ⚠️ ANTES: "nombre"
  "descripcion": "...",
  "rendimiento": 1.0,
  "unidad": "unidad",
  "estado_receta": "activa",
  "fecha_creacion": "2024-01-01T00:00:00.000Z",

  // ✅ NUEVOS CAMPOS (ingredientes base ahora están aquí)
  "ingrediente_base": "Carne de res",
  "cantidad_base": 0.5,
  "unidad_base": "lb",
  "observaciones": "Receta tradicional"
}
```

⚠️ **NOTA:** La tabla `ingredientes_receta` ya no existe. Los ingredientes base están directamente en la tabla `recetas`.

---

## 🛒 CAMBIOS EN DETALLE PEDIDO (`/api/detalle-pedido`)

### **Cambios críticos:**

| Campo Antiguo   | Campo Nuevo   |
| --------------- | ------------- |
| `id_inventario` | `id_producto` |

### **Ejemplo de respuesta:**

**Antes:**

```json
{
  "id_detalle": 1,
  "id_pedido": 1,
  "id_inventario": 5, // ❌ YA NO EXISTE
  "cantidad": 10,
  "unidad": "lb",
  "precio_unitario": 18000.0,
  "subtotal": 180000.0
}
```

**Ahora:**

```json
{
  "id_detalle": 1,
  "id_pedido": 1,
  "id_producto": 1, // ✅ Ahora referencia directamente al producto
  "cantidad": 10,
  "unidad": "lb",
  "precio_unitario": 18000.0,
  "subtotal": 180000.0
}
```

### **Al crear/actualizar detalle pedido:**

**Antes:**

```json
{
  "id_pedido": 1,
  "id_inventario": 5,
  "cantidad": 10,
  ...
}
```

**Ahora:**

```json
{
  "id_pedido": 1,
  "id_producto": 1,  // ✅ Usar id_producto directamente
  "cantidad": 10,
  ...
}
```

---

## 🏭 CAMBIOS EN DETALLE PRODUCCIÓN (`/api/detalle-produccion`)

### **Cambios críticos:**

| Campo Antiguo   | Campo Nuevo                                  |
| --------------- | -------------------------------------------- |
| `id_inventario` | `id_producto_entrada` y `id_producto_salida` |

### **Nuevos campos agregados:**

```json
{
  "id_detalle_produccion": 1,
  "id_produccion": 1,
  "id_producto_entrada": 1, // ✅ Producto que se usa como insumo
  "id_producto_salida": 2, // ✅ Producto que se genera (opcional)
  "cantidad_usada": 2.5, // ⚠️ ANTES: "cantidad"
  "cantidad_generada": 10.0, // ✅ NUEVO
  "unidad": "lb",
  "costo_unitario": 18000.0 // ✅ NUEVO
}
```

### **Al crear/actualizar detalle producción:**

**Antes:**

```json
{
  "id_produccion": 1,
  "id_inventario": 5,
  "cantidad_usada": 2.5,
  "unidad": "lb"
}
```

**Ahora:**

```json
{
  "id_produccion": 1,
  "id_producto_entrada": 1, // ✅ Producto que se consume
  "id_producto_salida": 2, // ✅ Opcional: producto que se genera
  "cantidad_usada": 2.5,
  "cantidad_generada": 10.0, // ✅ Opcional
  "unidad": "lb",
  "costo_unitario": 18000.0 // ✅ Opcional
}
```

---

## 🏭 CAMBIOS EN PRODUCCIONES (`/api/producciones`)

### **Nuevos campos agregados:**

```json
{
  "id_produccion": 1,
  "id_receta": 1,
  "referencia": "PROD-001", // ✅ NUEVO
  "cantidad_producida": 10.0,
  "unidad": "unidad",
  "factor_conversion": 1.0,
  "rendimiento": 0.95,
  "fecha_produccion": "2024-01-01T00:00:00.000Z",
  "observaciones": "Primera producción del mes" // ✅ NUEVO
}
```

---

## 🔄 TRIGGERS AUTOMÁTICOS EN LA BASE DE DATOS

La base de datos ahora tiene triggers que actualizan automáticamente el inventario:

1. **Al registrar una compra** (`detalle_compra`):

   - Se actualiza `entrada_compras` en `productos`
   - El `stock_actual` se recalcula automáticamente

2. **Al registrar un pedido** (`detalle_pedido`):

   - Se actualiza `salida_pedidos` en `productos`
   - El `stock_actual` se recalcula automáticamente

3. **Al registrar producción** (`detalle_produccion`):
   - Se actualiza `salida_pedidos` para el producto entrada
   - Se actualiza `entrada_compras` para el producto salida (si existe)
   - Se valida que haya stock suficiente antes de registrar

⚠️ **IMPORTANTE:** No es necesario actualizar manualmente el inventario, los triggers lo hacen automáticamente.

---

## 📊 RESUMEN DE CAMBIOS POR TABLA

| Tabla/Endpoint         | Campos Renombrados                                              | Campos Nuevos                                                                      | Campos Eliminados   |
| ---------------------- | --------------------------------------------------------------- | ---------------------------------------------------------------------------------- | ------------------- |
| **productos**          | `nombre` → `nombre_producto`                                    | `inventario_inicial`, `entrada_compras`, `salida_pedidos`, `stock_actual`, `costo` | `cantidad_producto` |
| **clientes**           | `nombre` → `nombre_cliente`<br>`apellido` → `apellido_cliente`  | -                                                                                  | -                   |
| **proveedores**        | `nombre_comercial` → `nombre_proveedor`                         | -                                                                                  | -                   |
| **usuarios**           | `nombre` → `nombre_usuario`                                     | -                                                                                  | -                   |
| **roles**              | `nombre` → `nombre_rol`                                         | -                                                                                  | -                   |
| **categorias**         | `nombre` → `nombre_categoria`                                   | -                                                                                  | -                   |
| **permisos**           | `nombre` → `nombre_permiso`                                     | -                                                                                  | -                   |
| **recetas**            | `nombre` → `nombre_receta`                                      | `ingrediente_base`, `cantidad_base`, `unidad_base`, `observaciones`                | -                   |
| **detalle_pedido**     | `id_inventario` → `id_producto`                                 | -                                                                                  | -                   |
| **detalle_produccion** | `id_inventario` → `id_producto_entrada`<br>`id_producto_salida` | `cantidad_generada`, `costo_unitario`                                              | -                   |
| **producciones**       | -                                                               | `referencia`, `observaciones`                                                      | -                   |

---

## 🚫 TABLAS/ENDPOINTS ELIMINADOS

1. ❌ **`/api/inventario`** - Ya no existe

   - El inventario ahora está en `productos`

2. ❌ **`/api/ingredientes-receta`** - Ya no existe
   - Los ingredientes base están en `recetas`

---

## ✅ CHECKLIST PARA EL FRONTEND

- [ ] Actualizar todas las referencias de `nombre` a `nombre_producto` en productos
- [ ] Actualizar todas las referencias de `nombre` a `nombre_cliente` en clientes
- [ ] Actualizar todas las referencias de `apellido` a `apellido_cliente` en clientes
- [ ] Actualizar todas las referencias de `nombre_comercial` a `nombre_proveedor` en proveedores
- [ ] Actualizar todas las referencias de `nombre` a `nombre_usuario` en usuarios
- [ ] Actualizar todas las referencias de `nombre` a `nombre_rol` en roles
- [ ] Actualizar todas las referencias de `nombre` a `nombre_categoria` en categorías
- [ ] Actualizar todas las referencias de `nombre` a `nombre_permiso` en permisos
- [ ] Actualizar todas las referencias de `nombre` a `nombre_receta` en recetas
- [ ] Eliminar todas las llamadas a `/api/inventario`
- [ ] Eliminar todas las llamadas a `/api/ingredientes-receta`
- [ ] Actualizar detalle_pedido para usar `id_producto` en lugar de `id_inventario`
- [ ] Actualizar detalle_produccion para usar `id_producto_entrada` y `id_producto_salida`
- [ ] Actualizar formularios de productos para incluir campos de inventario
- [ ] Actualizar formularios de recetas para incluir campos de ingredientes base
- [ ] Actualizar formularios de producción para incluir `referencia` y `observaciones`
- [ ] Actualizar visualización de inventario para obtenerlo desde productos
- [ ] Actualizar lógica de stock para usar `stock_actual` de productos

---

## 📞 SOPORTE

Si tienes dudas sobre algún cambio, revisa:

1. La estructura de la base de datos en `src/db/delicias_diestra_BD_completa.sql`
2. Los controladores actualizados en `src/controllers/`
3. Esta documentación

---

**Fecha de actualización:** Diciembre 2024  
**Versión del backend:** Compatible con nueva estructura de BD
