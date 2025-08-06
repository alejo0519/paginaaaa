const db = require('../db/connection');

exports.agregarProducto = (req, res) => {
  const { nombre, descripcion, precio } = req.body;
  db.query('INSERT INTO productos (nombre, descripcion, precio) VALUES (?, ?, ?)', [nombre, descripcion, precio], (err) => {
    if (err) return res.status(500).json({ error: err });
    res.status(201).json({ mensaje: 'Producto agregado' });
  });
};

exports.obtenerProductos = (req, res) => {
  db.query('SELECT * FROM productos', (err, results) => {
    if (err) return res.status(500).json({ error: err });
    res.json(results);
  });
};
