const db = require('../config/conexion_db');

class PedidosController {
  // Obtener todos los pedidos con información del cliente
  async obtenerPedidos(req, res) {
    try {
      const [pedidos] = await db.query(
        `SELECT p.id_pedido, p.id_cliente, 
          CONCAT(c.nombre_cliente, ' ', c.apellido_cliente) AS nombre_cliente,
          p.fecha_pedido, p.metodo_pago, p.total, p.estado
        FROM pedidos p
        LEFT JOIN clientes c ON p.id_cliente = c.id_cliente
        ORDER BY p.fecha_pedido DESC`
      );

      res.json(pedidos);
    } catch (error) {
      console.error('Error al obtener pedidos:', error);
      res.status(500).json({ error: 'Error al obtener pedidos', detalles: error.message });
    }
  }

  // Obtener pedido por ID
  async obtenerPedidoPorId(req, res) {
    const { id } = req.params;
    try {
      const [pedido] = await db.query(
        `SELECT p.id_pedido, p.id_cliente, 
          CONCAT(c.nombre_cliente, ' ', c.apellido_cliente) AS nombre_cliente,
          p.fecha_pedido, p.metodo_pago, p.total, p.estado
        FROM pedidos p
        LEFT JOIN clientes c ON p.id_cliente = c.id_cliente
        WHERE p.id_pedido = ?`,
        [id]
      );

      if (pedido.length === 0) {
        return res.status(404).json({ error: 'Pedido no encontrado' });
      }

      res.json(pedido[0]);
    } catch (error) {
      console.error('Error al obtener pedido:', error);
      res.status(500).json({ error: 'Error al obtener pedido', detalles: error.message });
    }
  }

  // Agregar un pedido nuevo
  async agregarPedido(req, res) {
    const { id_cliente, fecha_pedido, metodo_pago, total, estado } = req.body;
    try {
      await db.query(
        'INSERT INTO pedidos (id_cliente, fecha_pedido, metodo_pago, total, estado) VALUES (?, ?, ?, ?, ?)',
        [id_cliente, fecha_pedido || null, metodo_pago, total || 0, estado || 'Pendiente']
      );
      res.json({ mensaje: 'Pedido agregado correctamente' });
    } catch (error) {
      console.error(error);
      res.status(500).json({ error: 'Error al agregar pedido' });
    }
  }

  // Actualizar pedido
  async actualizarPedido(req, res) {
    const { id } = req.params;
    const { id_cliente, fecha_pedido, metodo_pago, total, estado } = req.body;
    try {
      await db.query(
        'UPDATE pedidos SET id_cliente = ?, fecha_pedido = ?, metodo_pago = ?, total = ?, estado = ? WHERE id_pedido = ?',
        [id_cliente, fecha_pedido, metodo_pago, total, estado, id]
      );
      res.json({ mensaje: 'Pedido actualizado correctamente' });
    } catch (error) {
      console.error(error);
      res.status(500).json({ error: 'Error al actualizar pedido' });
    }
  }

  // Eliminar pedido
  async eliminarPedido(req, res) {
    const { id } = req.params;
    try {
      await db.query('DELETE FROM pedidos WHERE id_pedido = ?', [id]);
      res.json({ mensaje: 'Pedido eliminado correctamente' });
    } catch (error) {
      console.error(error);
      res.status(500).json({ error: 'Error al eliminar pedido' });
    }
  }
}

module.exports = PedidosController;




