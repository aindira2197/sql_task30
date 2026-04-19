SELECT 
  AVG(CASE 
      WHEN id BETWEEN (SELECT id FROM (SELECT id, ROW_NUMBER() OVER (ORDER BY salary) AS row_num FROM employees) AS subquery WHERE row_num = (SELECT COUNT(*) / 2 FROM employees)) 
      AND (SELECT id FROM (SELECT id, ROW_NUMBER() OVER (ORDER BY salary) AS row_num FROM employees) AS subquery WHERE row_num = (SELECT COUNT(*) / 2 + 1 FROM employees)) 
      THEN salary 
    END) AS median
FROM 
  employees
UNION ALL
SELECT 
  salary AS median
FROM 
  employees
WHERE 
  id = (SELECT id FROM (SELECT id, ROW_NUMBER() OVER (ORDER BY salary) AS row_num FROM employees) AS subquery WHERE row_num = (SELECT COUNT(*) / 2 + 0.5 FROM employees))
UNION ALL
SELECT 
  AVG(salary) AS median
FROM 
  employees
WHERE 
  id BETWEEN (SELECT id FROM (SELECT id, ROW_NUMBER() OVER (ORDER BY salary) AS row_num FROM employees) AS subquery WHERE row_num = (SELECT COUNT(*) / 2 - 0.5 FROM employees)) 
  AND (SELECT id FROM (SELECT id, ROW_NUMBER() OVER (ORDER BY salary) AS row_num FROM employees) AS subquery WHERE row_num = (SELECT COUNT(*) / 2 + 0.5 FROM employees))
UNION ALL
SELECT 
  salary AS median
FROM 
  employees
WHERE 
  id = (SELECT id FROM (SELECT id, ROW_NUMBER() OVER (ORDER BY salary) AS row_num FROM employees) AS subquery WHERE row_num = (SELECT COUNT(*) / 2 FROM employees))
UNION ALL
SELECT 
  salary AS median
FROM 
  employees
WHERE 
  id = (SELECT id FROM (SELECT id, ROW_NUMBER() OVER (ORDER BY salary) AS row_num FROM employees) AS subquery WHERE row_num = (SELECT COUNT(*) / 2 + 1 FROM employees))