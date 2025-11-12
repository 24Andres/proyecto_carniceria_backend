const db = require('../config/conexion_db');
const bcrypt = require('bcrypt');

class ClientesController {
  // Obtener todos los clientes
  async obtenerClientes(req, res) {
    try {
      const [clientes] = await db.query(
        `SELECT 
          id_cliente,
          nombre_cliente,
          apellido_cliente,
          tipo_documento,
          numero_documento,
          telefono,
          direccion,
          email,
          fecha_registro,
          estado
        FROM clientes 
        ORDER BY fecha_registro DESC`
      );

      res.json(clientes);
    } catch (error) {
      console.error(error);
      res.status(500).json({ error: 'Error al obtener clientes' });
    }
  }

  // Obtener cliente por ID
  async obtenerClientePorId(req, res) {
    const { id } = req.params;
    try {
      const [cliente] = await db.query(
        `SELECT 
          id_cliente,
          nombre_cliente,
          apellido_cliente,
          tipo_documento,
          numero_documento,
          telefono,
          direccion,
          email,
          fecha_registro,
          estado
        FROM clientes 
        WHERE id_cliente = ?`,
        [id]
      );

      if (cliente.length === 0) {
        return res.status(404).json({ error: 'Cliente no encontrado' });
      }

      res.json(cliente[0]);
    } catch (error) {
      console.error(error);
      res.status(500).json({ error: 'Error al obtener cliente' });
    }
  }

  // Agregar un cliente nuevo
  async agregarCliente(req, res) {
    const { nombre_cliente, apellido_cliente, tipo_documento, numero_documento, telefono, direccion, email, clave } = req.body;
    try {
      // Cifrar clave
      const hash = await bcrypt.hash(clave, 10);

      await db.query(
        'INSERT INTO clientes (nombre_cliente, apellido_cliente, tipo_documento, numero_documento, telefono, direccion, email, clave) VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
        [nombre_cliente, apellido_cliente, tipo_documento, numero_documento, telefono, direccion, email, hash]
      );
      res.json({ mensaje: 'Cliente agregado correctamente' });
    } catch (error) {
      console.error(error);
      res.status(500).json({ error: 'Error al agregar cliente' });
    }
  }

  // Actualizar cliente (opcionalmente cambiar clave)
  async actualizarCliente(req, res) {
    const { id } = req.params;
    const { nombre_cliente, apellido_cliente, tipo_documento, numero_documento, telefono, direccion, email, clave, estado } = req.body;
    try {
      if (clave && clave.trim() !== '') {
        const hash = await bcrypt.hash(clave, 10);
        await db.query(
          'UPDATE clientes SET nombre_cliente = ?, apellido_cliente = ?, tipo_documento = ?, numero_documento = ?, telefono = ?, direccion = ?, email = ?, clave = ?, estado = ? WHERE id_cliente = ?',
          [nombre_cliente, apellido_cliente, tipo_documento, numero_documento, telefono, direccion, email, hash, estado, id]
        );
      } else {
        await db.query(
          'UPDATE clientes SET nombre_cliente = ?, apellido_cliente = ?, tipo_documento = ?, numero_documento = ?, telefono = ?, direccion = ?, email = ?, estado = ? WHERE id_cliente = ?',
          [nombre_cliente, apellido_cliente, tipo_documento, numero_documento, telefono, direccion, email, estado, id]
        );
      }
      res.json({ mensaje: 'Cliente actualizado correctamente' });
    } catch (error) {
      console.error(error);
      res.status(500).json({ error: 'Error al actualizar cliente' });
    }
  }

  // Eliminar cliente
  async eliminarCliente(req, res) {
    const { id } = req.params;
    try {
      await db.query('DELETE FROM clientes WHERE id_cliente = ?', [id]);
      res.json({ mensaje: 'Cliente eliminado correctamente' });
    } catch (error) {
      console.error(error);
      res.status(500).json({ error: 'Error al eliminar cliente' });
    }
  }
}

module.exports = ClientesController;