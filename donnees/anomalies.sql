-- 1. Capteur muet : Quels capteurs n'ont émis aucune mesure depuis plus de 10 minutes ?
SELECT 
    building,
    space,
    point,
    MAX(ts) AS derniere_mesure,
    NOW() - MAX(ts) AS silence_depuis
FROM measurements
GROUP BY building, space, point
HAVING MAX(ts) < NOW() - INTERVAL '10 minutes'
ORDER BY silence_depuis DESC;

-- 2. Valeur figée : Quels capteurs ont un écart-type nul (valeur identique en boucle) sur la dernière heure ?
SELECT 
    building,
    space,
    point,
    COUNT(*) AS nb_mesures,
    AVG(value) AS valeur_figee,
    unit
FROM measurements
WHERE ts >= NOW() - INTERVAL '1 hour'
GROUP BY building, space, point, unit
HAVING COUNT(*) > 1 AND STDDEV(value) = 0;

-- 3. Valeur aberrante : Quelles mesures sont hors des plages physiques attendues (CO2 hors 350-5000 ppm, Température hors 5-40 °C) ?
SELECT 
    ts,
    building,
    space,
    point,
    value,
    unit
FROM measurements
WHERE (point ILIKE '%co2%' AND (value < 350 OR value > 5000))
   OR (point ILIKE '%temp%' AND (value < 5 OR value > 40))
ORDER BY ts DESC;
