-- Дополнительный сценарий для учебной базы после первой сборки dbt.
-- Клиент без поездок и новая поездка Анны на 300 рублей.
BEGIN;

INSERT INTO raw.clients (client_id, full_name, city, is_active, registered_at, updated_at)
VALUES (9, 'Алексей Новиков', 'Казань', 'yes', '2025-06-01 09:00:00', '2025-06-01 09:00:00')
ON CONFLICT (client_id) DO NOTHING;

INSERT INTO raw.rides (ride_id, client_id, station_code, ride_date, status, amount, updated_at)
VALUES (25, 2, ' st-02 ', '2025-11-08', ' COMPLETED ', 300, CURRENT_TIMESTAMP)
ON CONFLICT (ride_id) DO NOTHING;

COMMIT;
