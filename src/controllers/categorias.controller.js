const db = require('../config/conexion_db');

class CategoriasController {
  // Obtener todas las categorías
  async obtenerCategorias(req, res) {
    try {
      const [categorias] = await db.query('SELECT * FROM categorias');
      res.json(categorias);
    } catch (error) {
      console.error(error);
      res.status(500).json({ error: 'Error al obtener las categorías' });
    }
  }

  // Obtener categoría por ID
  async obtenerCategoriaPorId(req, res) {
    const { id } = req.params;
    try {
      const [categoria] = await db.query('SELECT * FROM categorias WHERE id_categoria = ?', [id]);

      if (categoria.length === 0) {
        return res.status(404).json({ error: 'Categoría no encontrada' });
      }

      res.json(categoria[0]);
    } catch (error) {
      console.error(error);
      res.status(500).json({ error: 'Error al obtener la categoría' });
    }
  }

  // Agregar nueva categoría
  async agregarCategoria(req, res) {
    const { nombre_categoria, descripcion } = req.body;
    try {
      await db.query(
        'INSERT INTO categorias (nombre_categoria, descripcion) VALUES (?, ?)',
        [nombre_categoria, descripcion]
      );
      res.json({ mensaje: 'Categoría agregada correctamente' });
    } catch (error) {
      console.error(error);
      res.status(500).json({ error: 'Error al agregar la categoría' });
    }
  }

  // Actualizar categoría
  async actualizarCategoria(req, res) {
    const { id } = req.params;
    const { nombre_categoria, descripcion } = req.body;
    try {
      await db.query(
        'UPDATE categorias SET nombre_categoria = ?, descripcion = ? WHERE id_categoria = ?',
        [nombre_categoria, descripcion, id]
      );
      res.json({ mensaje: 'Categoría actualizada correctamente' });
    } catch (error) {
      console.error(error);
      res.status(500).json({ error: 'Error al actualizar la categoría' });
    }
  }

  // Eliminar categoría
  async eliminarCategoria(req, res) {
    const { id } = req.params;
    try {
      await db.query('DELETE FROM categorias WHERE id_categoria = ?', [id]);
      res.json({ mensaje: 'Categoría eliminada correctamente' });
    } catch (error) {
      console.error(error);
      res.status(500).json({ error: 'Error al eliminar la categoría' });
    }
  }
}

module.exports = CategoriasController;
