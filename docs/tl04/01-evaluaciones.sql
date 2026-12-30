-- PostgreSQL. Ejemplos sobre la relación lógica propuesta.
-- En las sentencias parametrizadas, $1, $2 y $3 siguen el orden indicado.

-- C1: convocatoria, límite y desplazamiento.
SELECT postulacion_id, puntaje_total
FROM evaluaciones
WHERE convocatoria_id = $1 AND puntaje_total IS NOT NULL
ORDER BY puntaje_total DESC, id
LIMIT $2 OFFSET $3;

-- C2: ID de evaluación.
SELECT puntaje_total
FROM evaluaciones
WHERE id = $1;

-- C3: convocatoria y postulación.
SELECT id, puntaje_total
FROM evaluaciones
WHERE convocatoria_id = $1 AND postulacion_id = $2;

-- E1: convocatoria, ID de evaluación y total recalculado.
-- Ejecutar en la misma transacción que el guardado de criterios.
UPDATE evaluaciones
SET puntaje_total = $3
WHERE convocatoria_id = $1 AND id = $2;

-- E2: ID nuevo de evaluación, convocatoria obtenida de la postulación y postulación.
-- El total queda pendiente hasta que se registren los criterios correspondientes.
INSERT INTO evaluaciones (id, convocatoria_id, postulacion_id, puntaje_total)
VALUES ($1, $2, $3, NULL);
