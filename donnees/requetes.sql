-- 1. Question métier : Quelle est la dernière valeur enregistrée pour chaque pièce et chaque grandeur ?
SELECT DISTINCT ON (building, space, point)
    building,
    space,
    point,
    value,
    unit,
    ts
FROM measurements
ORDER BY building, space, point, ts DESC;

-- 2. Question métier : Quelle est la moyenne par heure sur les dernières 24 heures pour chaque pièce et chaque grandeur ?
SELECT 
    time_bucket('1 hour', ts) AS heure,
    building,
    space,
    point,
    AVG(value) AS moyenne
FROM measurements
WHERE ts >= NOW() - INTERVAL '24 hours'
GROUP BY 1, 2, 3, 4
ORDER BY 1 DESC, 2, 3, 4;

-- 3. Question métier : Quelles sont les valeurs minimale et maximale enregistrées aujourd'hui par pièce et par grandeur ?
SELECT 
    building,
    space,
    point,
    MIN(value) AS val_min,
    MAX(value) AS val_max,
    unit
FROM measurements
WHERE ts >= CURRENT_DATE
GROUP BY building, space, point, unit 
ORDER BY building, space, point;

-- 4. Question métier : Quelles pièces ont dépassé 1000 ppm de CO2 dans la dernière heure ?
SELECT DISTINCT 
    building,
    space
FROM measurements
WHERE point ILIKE '%co2%'
  AND ts >= NOW() - INTERVAL '1 hour'
  AND value > 1000;

-- 5. Question métier : Combien de mesures chaque capteur (triplet bâtiment/pièce/point) envoie-t-il par heure ?
SELECT 
    time_bucket('1 hour', ts) AS heure,
    building,
    space,
    point,
    COUNT(*) AS nb_mesures
FROM measurements
GROUP BY heure, building, space, point
ORDER BY heure DESC, building, space, point;
