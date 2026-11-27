USE `renfe`;

-- 1. Estaciones
INSERT INTO `estacion` (`nombre`) VALUES
  ('Madrid Puerta de Atocha'),
  ('Zaragoza Delicias'),
  ('Barcelona Sants'),
  ('Tarragona');

-- 2. Recorridos
INSERT INTO `recorrido` (`nombre`) VALUES
  ('Corredor Noreste AVE'),
  ('Regional Barcelona - Zaragoza');

-- 3. Paradas por recorrido (orden y tiempo hasta la siguiente parada en minutos)
-- Recorrido 1: Madrid (1) -> Zaragoza (2) -> Barcelona (3)
INSERT INTO `recorrido_has_estacion` (`id_recorrido`, `id_estacion`, `orden_parada`, `tiempo_siguiente_parada_minutos`) VALUES
  (1, 1, 1, 85),
  (1, 2, 2, 95),
  (1, 3, 3, NULL);

-- Recorrido 2: Barcelona (3) -> Tarragona (4) -> Zaragoza (2)
INSERT INTO `recorrido_has_estacion` (`id_recorrido`, `id_estacion`, `orden_parada`, `tiempo_siguiente_parada_minutos`) VALUES
  (2, 3, 1, 55),
  (2, 4, 2, 110),
  (2, 2, 3, NULL);

-- 4. Trenes (conectados a un recorrido, hora de salida en la 1ª estación y número de filas)
INSERT INTO `trenes` (`id_recorrido`, `hora_salida`, `num_filas`) VALUES
  (1, '08:00:00', 20),
  (1, '12:30:00', 25),
  (2, '09:15:00', 15);

-- 5. Precios entre estaciones por recorrido
INSERT INTO `precios` (`id_recorrido`, `precio`, `id_estacion_origen`, `id_estacion_destino`) VALUES
  (1, 42.50, 1, 2),
  (1, 38.00, 2, 3),
  (1, 68.00, 1, 3),
  (2, 14.20, 3, 4),
  (2, 29.50, 4, 2),
  (2, 36.00, 3, 2);

-- 6. Asientos (ejemplo con algunos asientos del tren 1 y del tren 3)
INSERT INTO `asientos` (`id_tren`, `fila`, `letra`, `codigo_asiento`) VALUES
  (1, 1, 'A', '1A'),
  (1, 1, 'B', '1B'),
  (1, 1, 'C', '1C'),
  (1, 1, 'D', '1D'),
  (1, 2, 'A', '2A'),
  (1, 2, 'B', '2B'),
  (3, 1, 'A', '1A'),
  (3, 1, 'B', '1B');

-- 7. Pasajeros (ejemplo de contraseña ya hasheada)
INSERT INTO `pasajeros` (`nombre`, `apellidos`, `dni`, `email`, `password`) VALUES
  ('Lucía', 'Martín Gómez', '12345678A', 'lucia.martin@example.com', '$2y$10$ejemploHashDePrueba12345678901234567890123456789012'),
  ('Carlos', 'Etxebarria Ruiz', '87654321B', 'carlos.etxebarria@example.com', '$2y$10$ejemploHashDePrueba98765432109876543210987654321098');

-- 8. Reservas (con estaciones de salida y llegada, y fecha y hora de reserva y viaje)
INSERT INTO `reservas` (
  `codigo_reserva`,
  `id_pasajero`,
  `id_tren`,
  `id_estacion_llegada`,
  `fecha_hora_reserva`,
  `fecha_hora_viaje`,
  `id_estacion_salida`
) VALUES
  ('RES-2026-0001', 1, 1, 3, '2026-11-26 10:30:00', '2026-12-02 08:00:00', 1),
  ('RES-2026-0002', 2, 3, 2, '2026-11-26 11:00:00', '2026-12-03 09:15:00', 3);

-- 9. Asientos reservados en cada reserva
INSERT INTO `reserva_asientos` (`reservas_id_reserva`, `asientos_id_asiento`) VALUES
  (1, 1), -- Reserva 1: asiento 1A (id_asiento = 1)
  (1, 2), -- Reserva 1: asiento 1B (id_asiento = 2)
  (2, 7); -- Reserva 2: asiento 1A del tren 3 (id_asiento = 7)