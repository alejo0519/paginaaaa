const express = require('express');
const router = express.Router();
const productoController = require('../controllers/productoController');
const authMiddleware = require('../middleware/authMiddleware');

router.post('/', authMiddleware, productoController.agregarProducto);
router.get('/', productoController.obtenerProductos);

module.exports = router;
