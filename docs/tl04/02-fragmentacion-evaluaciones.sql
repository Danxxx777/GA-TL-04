-- Definición de los fragmentos sobre la tabla lógica de origen.
-- La columna convocatoria_id se declara UUID NOT NULL.
SELECT *
FROM evaluaciones
WHERE left(convocatoria_id::text, 1) IN ('0', '1', '2', '3', '4', '5', '6', '7');

SELECT *
FROM evaluaciones
WHERE left(convocatoria_id::text, 1) IN ('8', '9', 'a', 'b', 'c', 'd', 'e', 'f');

-- Reconstrucción a partir de los fragmentos con el esquema lógico de origen.
SELECT id, convocatoria_id, postulacion_id, puntaje_total
FROM evaluaciones_0
UNION ALL
SELECT id, convocatoria_id, postulacion_id, puntaje_total
FROM evaluaciones_1;
