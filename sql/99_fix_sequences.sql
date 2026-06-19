SELECT setval(pg_get_serial_sequence('wells', 'well_id'), COALESCE((SELECT MAX(well_id) FROM wells), 1));
SELECT setval(pg_get_serial_sequence('pumps', 'pump_id'), COALESCE((SELECT MAX(pump_id) FROM pumps), 1));
SELECT setval(pg_get_serial_sequence('drivers', 'driver_id'), COALESCE((SELECT MAX(driver_id) FROM drivers), 1));
SELECT setval(pg_get_serial_sequence('vehicles', 'vehicle_id'), COALESCE((SELECT MAX(vehicle_id) FROM vehicles), 1));
SELECT setval(pg_get_serial_sequence('oil_stations', 'station_id'), COALESCE((SELECT MAX(station_id) FROM oil_stations), 1));