const express = require('express');
const cors = require('cors');
const dotenv = require('dotenv');
const authRoutes = require('./routes/authRoutes');
const productoRoutes = require('./routes/productoRoutes');
const servicioRoutes = require('./routes/servicioRoutes');

dotenv.config();
const app = express();
app.use(cors());
app.use(express.json());

app.use('/api/usuarios', authRoutes);
app.use('/api/productos', productoRoutes);
app.use('/api/servicios', servicioRoutes);

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Servidor corriendo en el puerto ${PORT}`);
});
