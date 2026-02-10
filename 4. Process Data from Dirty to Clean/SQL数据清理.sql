--Inspect the fuel_type column

-- SELECT DISTINCT fuel_type
-- FROM `marine-base-425909-k0.cars.car_info`
-- LIMIT 1000

--Inspect the length column

-- SELECT
--   MIN(length) AS min_length,
--   MAX(length) AS max_length
-- FROM
--   `marine-base-425909-k0.cars.car_info`

--Fill in missing data
-- SELECT
--   *
-- FROM
--   `marine-base-425909-k0.cars.car_info`
-- WHERE 
--   num_of_doors IS NULL;

-- UPDATE
--   `marine-base-425909-k0.cars.car_info`
-- SET
--   num_of_doors = "four"
-- WHERE
--   make = "dodge"
--   AND fuel_type = "gas"
--   AND body_style = "sedan";

--Identify spelling errors

-- SELECT
--   DISTINCT num_of_cylinders
-- FROM
--   `marine-base-425909-k0.cars.car_info`

-- UPDATE
--   `marine-base-425909-k0.cars.car_info`
-- SET
--   num_of_cylinders = "two"
-- WHERE
--   num_of_cylinders = "tow";

--Identify max_number errors

-- SELECT
--   MIN(compression_ratio) AS min_compression_ratio,
--   MAX(compression_ratio) AS max_compression_ratio
-- FROM
--   `marine-base-425909-k0.cars.car_info`
-- WHERE
--   compression_ratio <> 70;

--Delete wrong rows

-- SELECT
--    COUNT(*) AS num_of_rows_to_delete
-- FROM
--    `marine-base-425909-k0.cars.car_info`
-- WHERE
--    compression_ratio = 70;

-- DELETE `marine-base-425909-k0.cars.car_info`
-- WHERE compression_ratio = 70;

--Ensure consistency

-- SELECT
--   DISTINCT drive_wheels,
--   LENGTH(drive_wheels) AS string_length
-- FROM
--   `marine-base-425909-k0.cars.car_info`

-- UPDATE
--   `marine-base-425909-k0.cars.car_info`
-- SET
--   drive_wheels = TRIM(drive_wheels)
-- WHERE TRUE;
