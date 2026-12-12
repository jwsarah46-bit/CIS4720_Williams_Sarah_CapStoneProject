--Show prices and grooming services
SELECT service_id AS value,
   service_name || ' - $' || PRINTF('%.2f', price) AS label
FROM SERVICE
ORDER BY service_name;