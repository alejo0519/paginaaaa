const express = require('express');
const router = express.Router();
const servicioController = require('../controllers/servicioController');
const authMiddleware = require('../middleware/authMiddleware');

router.post('/', authMiddleware, servicioController.agregarServicio);
router.get('/', servicioController.obtenerServicios);

module.exports = router;
