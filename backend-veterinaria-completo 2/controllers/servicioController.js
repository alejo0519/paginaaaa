const db = require('../db/connection');

exports.agregarServicio = (req, res) => {
  const { nombre, descripcion, precio } = req.body;
  db.query('INSERT INTO servicios (nombre, descripcion, precio) VALUES (?, ?, ?)', [nombre, descripcion, precio], (err) => {
    if (err) return res.status(500).json({ error: err });
    res.status(201).json({ mensaje: 'Servicio agregado' });
  });
};

exports.obtenerServicios = (req, res) => {
  db.query('SELECT * FROM servicios', (err, results) => {
    if (err) return res.status(500).json({ error: err });
    res.json(results);
  });
};
