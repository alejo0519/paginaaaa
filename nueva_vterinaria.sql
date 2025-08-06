-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 05-08-2025 a las 21:32:21
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `nueva_vterinaria`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `agenda`
--

CREATE TABLE `agenda` (
  `id_agenda` int(11) NOT NULL,
  `fecha` date DEFAULT NULL,
  `hora` time DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `nombre_mascota` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `agenda`
--

INSERT INTO `agenda` (`id_agenda`, `fecha`, `hora`, `usuario_id`, `nombre_mascota`) VALUES
(1, '2025-08-06', '09:00:00', 1, 'Max'),
(2, '2025-08-06', '10:00:00', 2, 'Michi'),
(3, '2025-08-06', '11:00:00', 3, 'Piolín'),
(4, '2025-08-06', '12:00:00', 4, 'Rocky'),
(5, '2025-08-06', '13:00:00', 5, 'Pelusa'),
(6, '2025-08-07', '09:30:00', 6, 'Nube'),
(7, '2025-08-07', '10:30:00', 7, 'Luna'),
(8, '2025-08-07', '11:30:00', 8, 'Coco'),
(9, '2025-08-07', '12:30:00', 9, 'Tigre'),
(10, '2025-08-07', '13:30:00', 10, 'Thor'),
(11, '2025-08-08', '09:00:00', 11, 'Brisa'),
(12, '2025-08-08', '10:00:00', 12, 'Simba'),
(13, '2025-08-08', '11:00:00', 13, 'Zeus'),
(14, '2025-08-08', '12:00:00', 14, 'Kiwi'),
(15, '2025-08-08', '13:00:00', 15, 'Luna'),
(16, '2025-08-09', '09:00:00', 1, 'Max'),
(17, '2025-08-06', '09:00:00', 1, 'Max'),
(18, '2025-08-06', '10:00:00', 2, 'Michi'),
(19, '2025-08-06', '11:00:00', 3, 'Piolín'),
(20, '2025-08-06', '12:00:00', 4, 'Rocky'),
(21, '2025-08-06', '13:00:00', 5, 'Pelusa'),
(22, '2025-08-07', '09:30:00', 6, 'Nube'),
(23, '2025-08-07', '10:30:00', 7, 'Luna'),
(24, '2025-08-07', '11:30:00', 8, 'Coco'),
(25, '2025-08-07', '12:30:00', 9, 'Tigre'),
(26, '2025-08-07', '13:30:00', 10, 'Thor'),
(27, '2025-08-08', '09:00:00', 11, 'Brisa'),
(28, '2025-08-08', '10:00:00', 12, 'Simba'),
(29, '2025-08-08', '11:00:00', 13, 'Zeus'),
(30, '2025-08-08', '12:00:00', 14, 'Kiwi'),
(31, '2025-08-08', '13:00:00', 15, 'Luna'),
(32, '2025-08-09', '09:00:00', 1, 'Max');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `agenda_servicios`
--

CREATE TABLE `agenda_servicios` (
  `id_agenda` int(11) NOT NULL,
  `id_servicio` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `agenda_servicios`
--

INSERT INTO `agenda_servicios` (`id_agenda`, `id_servicio`) VALUES
(1, 1),
(1, 5),
(2, 2),
(2, 6),
(3, 3),
(3, 7),
(4, 4),
(4, 8),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `id_pedido` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `producto_id` decimal(10,2) DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `direccion` varchar(150) DEFAULT NULL,
  `hora` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedidos`
--

INSERT INTO `pedidos` (`id_pedido`, `usuario_id`, `producto_id`, `precio`, `direccion`, `hora`) VALUES
(1, 1, 1.00, 45.00, 'Calle 123 #45-67', '10:00:00'),
(2, 2, 2.00, 40.00, 'Av. Siempre Viva 742', '11:30:00'),
(3, 3, 3.00, 25.50, 'Cra 10 #20-30', '14:00:00'),
(4, 4, 4.00, 22.00, 'Calle 50 #30-20', '09:45:00'),
(5, 5, 5.00, 80.00, 'Cra 15 #60-10', '13:15:00'),
(6, 6, 6.00, 30.00, 'Calle 80 #40-60', '16:00:00'),
(7, 7, 7.00, 15.00, 'Av. Central 100', '12:00:00'),
(8, 8, 8.00, 12.00, 'Cra 5 #25-50', '17:30:00'),
(9, 9, 9.00, 18.00, 'Calle 90 #70-80', '08:30:00'),
(10, 10, 10.00, 16.00, 'Cra 8 #45-90', '15:45:00'),
(11, 11, 11.00, 35.00, 'Calle 60 #20-10', '10:30:00'),
(12, 12, 12.00, 38.00, 'Cra 3 #12-34', '11:00:00'),
(13, 13, 13.00, 20.00, 'Calle 100 #50-60', '13:00:00'),
(14, 14, 14.00, 55.00, 'Cra 7 #70-20', '14:30:00'),
(15, 15, 15.00, 28.00, 'Calle 30 #10-20', '09:00:00'),
(16, 1, 16.00, 26.00, 'Av. Norte 200', '16:45:00'),
(17, 1, 1.00, 45.00, 'Calle 123 #45-67', '10:00:00'),
(18, 2, 2.00, 40.00, 'Av. Siempre Viva 742', '11:30:00'),
(19, 3, 3.00, 25.50, 'Cra 10 #20-30', '14:00:00'),
(20, 4, 4.00, 22.00, 'Calle 50 #30-20', '09:45:00'),
(21, 5, 5.00, 80.00, 'Cra 15 #60-10', '13:15:00'),
(22, 6, 6.00, 30.00, 'Calle 80 #40-60', '16:00:00'),
(23, 7, 7.00, 15.00, 'Av. Central 100', '12:00:00'),
(24, 8, 8.00, 12.00, 'Cra 5 #25-50', '17:30:00'),
(25, 9, 9.00, 18.00, 'Calle 90 #70-80', '08:30:00'),
(26, 10, 10.00, 16.00, 'Cra 8 #45-90', '15:45:00'),
(27, 11, 11.00, 35.00, 'Calle 60 #20-10', '10:30:00'),
(28, 12, 12.00, 38.00, 'Cra 3 #12-34', '11:00:00'),
(29, 13, 13.00, 20.00, 'Calle 100 #50-60', '13:00:00'),
(30, 14, 14.00, 55.00, 'Cra 7 #70-20', '14:30:00'),
(31, 15, 15.00, 28.00, 'Calle 30 #10-20', '09:00:00'),
(32, 1, 16.00, 26.00, 'Av. Norte 200', '16:45:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` decimal(10,2) NOT NULL,
  `categoria` int(11) DEFAULT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `categoria`, `nombre`, `precio`) VALUES
(1.00, 1, 'Alimento para perros', 45.00),
(2.00, 1, 'Alimento para gatos', 40.00),
(3.00, 2, 'Juguete para perros', 25.50),
(4.00, 2, 'Juguete para gatos', 22.00),
(5.00, 3, 'Jaula para aves', 80.00),
(6.00, 3, 'Arena para gatos', 30.00),
(7.00, 1, 'Snacks para perros', 15.00),
(8.00, 1, 'Snacks para gatos', 12.00),
(9.00, 2, 'Collar para perros', 18.00),
(10.00, 2, 'Collar para gatos', 16.00),
(11.00, 3, 'Bebedero automático', 35.00),
(12.00, 1, 'Alimento para conejos', 38.00),
(13.00, 2, 'Cepillo para mascotas', 20.00),
(14.00, 3, 'Transportadora', 55.00),
(15.00, 1, 'Vitaminas para perros', 28.00),
(16.00, 1, 'Vitaminas para gatos', 26.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicios`
--

CREATE TABLE `servicios` (
  `id_servicio` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `precio` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `servicios`
--

INSERT INTO `servicios` (`id_servicio`, `nombre`, `precio`) VALUES
(1, 'Consulta general', 50.00),
(2, 'Vacunación', 30.00),
(3, 'Desparasitación', 25.00),
(4, 'Corte de uñas', 15.00),
(5, 'Baño y peluquería', 40.00),
(6, 'Radiografía', 60.00),
(7, 'Cirugía menor', 120.00),
(8, 'Chequeo dental', 35.00),
(9, 'Urgencias 24h', 100.00),
(10, 'Control de peso', 20.00),
(11, 'Terapia física', 70.00),
(12, 'Microchip', 45.00),
(13, 'Análisis de sangre', 55.00),
(14, 'Esterilización', 90.00),
(15, 'Consulta exótica', 65.00),
(16, 'Consulta geriátrica', 50.00),
(17, 'Consulta general', 50.00),
(18, 'Vacunación', 30.00),
(19, 'Desparasitación', 25.00),
(20, 'Corte de uñas', 15.00),
(21, 'Baño y peluquería', 40.00),
(22, 'Radiografía', 60.00),
(23, 'Cirugía menor', 120.00),
(24, 'Chequeo dental', 35.00),
(25, 'Urgencias 24h', 100.00),
(26, 'Control de peso', 20.00),
(27, 'Terapia física', 70.00),
(28, 'Microchip', 45.00),
(29, 'Análisis de sangre', 55.00),
(30, 'Esterilización', 90.00),
(31, 'Consulta exótica', 65.00),
(32, 'Consulta geriátrica', 50.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicio_pedidos`
--

CREATE TABLE `servicio_pedidos` (
  `id_servicio` int(11) NOT NULL,
  `id_pedido` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `servicio_pedidos`
--

INSERT INTO `servicio_pedidos` (`id_servicio`, `id_pedido`) VALUES
(1, 1),
(1, 3),
(2, 2),
(2, 5),
(3, 3),
(3, 7),
(4, 4),
(4, 9),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `contraseña` varchar(100) DEFAULT NULL,
  `tipo_mascota` varchar(50) DEFAULT NULL,
  `mascota` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre`, `email`, `contraseña`, `tipo_mascota`, `mascota`) VALUES
(1, 'Laura Gómez', 'laura@gmail.com', '1234laura', 'Perro', 'Max'),
(2, 'Carlos Ruiz', 'carlos@gmail.com', 'passcarlos', 'Gato', 'Michi'),
(3, 'Ana Torres', 'ana@gmail.com', 'anapass', 'Ave', 'Piolín'),
(4, 'Luis Martínez', 'luis@gmail.com', 'luism123', 'Perro', 'Rocky'),
(5, 'María López', 'maria@gmail.com', 'maria2023', 'Conejo', 'Pelusa'),
(6, 'Jorge Díaz', 'jorge@gmail.com', 'jorgepass', 'Gato', 'Nube'),
(7, 'Sofía Herrera', 'sofia@gmail.com', 'sofiapass', 'Perro', 'Luna'),
(8, 'Pedro Sánchez', 'pedro@gmail.com', 'pedropass', 'Ave', 'Coco'),
(9, 'Lucía Ramírez', 'lucia@gmail.com', 'lucia123', 'Gato', 'Tigre'),
(10, 'Andrés Castro', 'andres@gmail.com', 'andrespass', 'Perro', 'Thor'),
(11, 'Valentina Ríos', 'valentina@gmail.com', 'valenpass', 'Conejo', 'Brisa'),
(12, 'Mateo Vargas', 'mateo@gmail.com', 'mateopass', 'Gato', 'Simba'),
(13, 'Camila Peña', 'camila@gmail.com', 'camilapass', 'Perro', 'Zeus'),
(14, 'Esteban Mora', 'esteban@gmail.com', 'estebanpass', 'Ave', 'Kiwi'),
(15, 'Daniela Pardo', 'daniela@gmail.com', 'danipass', 'Gato', 'Luna'),
(16, 'Felipe Navarro', 'felipe@gmail.com', 'felipepass', 'Perro', 'Bobby');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_agenda`
--

CREATE TABLE `usuario_agenda` (
  `id_usuario` int(11) NOT NULL,
  `id_agenda` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario_agenda`
--

INSERT INTO `usuario_agenda` (`id_usuario`, `id_agenda`) VALUES
(1, 1),
(1, 16),
(2, 2),
(2, 16),
(3, 3),
(3, 16),
(4, 4),
(4, 16),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `agenda`
--
ALTER TABLE `agenda`
  ADD PRIMARY KEY (`id_agenda`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `agenda_servicios`
--
ALTER TABLE `agenda_servicios`
  ADD PRIMARY KEY (`id_agenda`,`id_servicio`),
  ADD KEY `id_servicio` (`id_servicio`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `producto_id` (`producto_id`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`);

--
-- Indices de la tabla `servicios`
--
ALTER TABLE `servicios`
  ADD PRIMARY KEY (`id_servicio`);

--
-- Indices de la tabla `servicio_pedidos`
--
ALTER TABLE `servicio_pedidos`
  ADD PRIMARY KEY (`id_servicio`,`id_pedido`),
  ADD KEY `id_pedido` (`id_pedido`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indices de la tabla `usuario_agenda`
--
ALTER TABLE `usuario_agenda`
  ADD PRIMARY KEY (`id_usuario`,`id_agenda`),
  ADD KEY `id_agenda` (`id_agenda`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `agenda`
--
ALTER TABLE `agenda`
  MODIFY `id_agenda` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de la tabla `servicios`
--
ALTER TABLE `servicios`
  MODIFY `id_servicio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `agenda`
--
ALTER TABLE `agenda`
  ADD CONSTRAINT `agenda_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `agenda_servicios`
--
ALTER TABLE `agenda_servicios`
  ADD CONSTRAINT `agenda_servicios_ibfk_1` FOREIGN KEY (`id_agenda`) REFERENCES `agenda` (`id_agenda`),
  ADD CONSTRAINT `agenda_servicios_ibfk_2` FOREIGN KEY (`id_servicio`) REFERENCES `servicios` (`id_servicio`);

--
-- Filtros para la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `pedidos_ibfk_2` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id_producto`);

--
-- Filtros para la tabla `servicio_pedidos`
--
ALTER TABLE `servicio_pedidos`
  ADD CONSTRAINT `servicio_pedidos_ibfk_1` FOREIGN KEY (`id_servicio`) REFERENCES `servicios` (`id_servicio`),
  ADD CONSTRAINT `servicio_pedidos_ibfk_2` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`);

--
-- Filtros para la tabla `usuario_agenda`
--
ALTER TABLE `usuario_agenda`
  ADD CONSTRAINT `usuario_agenda_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `usuario_agenda_ibfk_2` FOREIGN KEY (`id_agenda`) REFERENCES `agenda` (`id_agenda`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
