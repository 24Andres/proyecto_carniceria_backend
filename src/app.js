require('dotenv').config();
const express = require('express'); // Framework Express para la creación del servidor
const cors = require('cors');       // Permite solicitudes de otros dominios
const multer = require('multer');  // Para manejo de archivos
const path = require('path');     // Para manejo de rutas de archivos

const app = express();

// MIDDLEWARE CRÍTICO: Servir archivos estáticos desde uploads
app.use('/uploads', express.static(path.join(__dirname, '../uploads')));

// Log para confirmar configuración
console.log('📁 Servidor de archivos estáticos configurado en /uploads');
console.log('📁 Ruta física:', path.join(__dirname, '../uploads'));

// Configurar multer para manejar archivos
const storage = multer.diskStorage({
    destination: function (req, file, cb) {
        const uploadPath = path.join(__dirname, '../uploads/productos');
        cb(null, uploadPath);
    },
    filename: function (req, file, cb) {
        const uniqueSuffix = Date.now() + '-' + Math.round(Math.random() * 1E9);
        cb(null, file.fieldname + '-' + uniqueSuffix + path.extname(file.originalname));
    }
});

const upload = multer({ 
    storage: storage,
    limits: {
        fileSize: 5 * 1024 * 1024 // 5MB
    },
    fileFilter: function (req, file, cb) {
        if (file.mimetype.startsWith('image/')) {
            cb(null, true);
        } else {
            cb(new Error('Solo se permiten archivos de imagen'));
        }
    }
});

// Middlewares
app.use(cors()); 
app.use(express.json({ limit: '20mb' })); // Recibe datos en formato JSON con límite
app.use(express.urlencoded({ extended: true, limit: '20mb' })); // Recibe datos codificados

// Middleware de multer para productos (opcional - solo procesa si hay archivo)
// Se aplica solo a POST y PUT, y es opcional para no fallar si no se envía imagen
const multerMiddleware = (req, res, next) => {
  // Solo procesar archivos en POST y PUT
  if (req.method === 'POST' || req.method === 'PUT') {
    upload.single('imagen')(req, res, (err) => {
      if (err) {
        console.error('❌ Error en multer:', err.message);
        return res.status(400).json({ error: err.message });
      }
      next();
    });
  } else {
    next();
  }
};

app.use('/api/productos', multerMiddleware);

// Rutas
app.use('/api/auth', require('./routes/auth.routes'));
app.use('/api/permisos', require('./routes/permisos.routes'));
app.use('/api/rol-permiso', require('./routes/roles_permisos.routes'));
app.use('/api/roles', require('./routes/roles.routes'));
app.use('/api/usuarios', require('./routes/usuarios.routes'));
app.use('/api/categorias', require('./routes/categorias.routes'));
app.use('/api/clientes', require('./routes/clientes.routes'));
app.use('/api/productos', require('./routes/productos.routes'));
app.use('/api/proveedores', require('./routes/proveedores.routes'));
app.use('/api/compras', require('./routes/compras.routes'));
app.use('/api/detalle-compra', require('./routes/detalle_compra.routes'));
app.use('/api/pedidos', require('./routes/pedidos.routes'));
// app.use('/api/inventario', require('./routes/inventario.routes')); // Tabla inventario eliminada - el inventario ahora está en productos
app.use('/api/detalle-pedido', require('./routes/detalle_pedido.routes'));
app.use('/api/recetas', require('./routes/recetas.routes'));
// app.use('/api/ingredientes-receta', require('./routes/ingredientes_receta.routes')); // Tabla ingredientes_receta eliminada - los ingredientes base están ahora en recetas
app.use('/api/producciones', require('./routes/producciones.routes'));
app.use('/api/detalle-produccion', require('./routes/detalle_produccion.routes'));
app.use('/api/dashboard', require('./routes/dashboard.routes'));

module.exports = app;