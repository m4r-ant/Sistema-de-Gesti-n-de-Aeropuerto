INSERT INTO aeronave (modelo, matricula, capacidad)
VALUES ('Airbus A320', 'DEMO-A320', 180);

INSERT INTO puerta_embarque (numero_puerta, terminal)
VALUES ('A1', 'Terminal Demo');

INSERT INTO vuelo (numero_vuelo, fecha_salida, hora_salida, estado, id_aeronave, id_puerta)
SELECT 'DEMO101', CURRENT_DATE, TIME '14:30:00', 'Programado', aeronave.id_aeronave, puerta_embarque.id_puerta
FROM aeronave CROSS JOIN puerta_embarque
WHERE aeronave.matricula = 'DEMO-A320' AND puerta_embarque.numero_puerta = 'A1';

INSERT INTO persona (nombre, apellido, email)
VALUES ('Pasajera', 'Demo', 'pasajera@example.test');

INSERT INTO pasajero (id_persona, nacionalidad, tipo_documento)
SELECT id_persona, 'Peruana', 'DNI' FROM persona WHERE email = 'pasajera@example.test';

INSERT INTO reserva (id_pasajero, id_vuelo, codigo_reserva, estado, precio)
SELECT pasajero.id_pasajero, vuelo.id_vuelo, 'DEMORSV1', 'Confirmada', 149.90
FROM pasajero CROSS JOIN vuelo WHERE vuelo.numero_vuelo = 'DEMO101';

INSERT INTO equipaje (id_pasajero, peso, tipo, localizacion)
SELECT id_pasajero, 12.50, 'Maleta', 'Terminal Demo' FROM pasajero;
