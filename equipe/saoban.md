# Saoban Adechina Radji — Data/IA

- GitHub : `saobanr`
- Assistant IA : Gemini, via Antigravity (voir `demarrage/antigravity.md`)
- **Lot : Données et IA**

## Mission

Savoir interroger la base de mesures du BOS et poser les règles qui détectent un problème. L'IA (prévision) vient après : on apprend d'abord ce que disent les données.

## Tâches en cours

1. **Présentation du 16 déc.** : slides 4 (l'agent IA) et 5 (objectifs mesurables), voir `docs/seances/s03-presentation.md`.
2. Base TimescaleDB : montée. Ranger dans `donnees/` les requêtes de lecture commentées (`requetes.sql`) :
   dernière mesure par salle ; moyenne par heure sur 24 h (`time_bucket`) ; min et max du jour ; salles au-dessus de 1 000 ppm de CO2 dans la dernière heure ; nombre de mesures par capteur et par heure.
3. Règles d'anomalie en SQL (`anomalies.sql`) : capteur muet (aucune mesure depuis 10 min), valeur figée (écart-type nul sur 1 h), valeur aberrante (CO2 hors 350-5 000 ppm, température hors 5-40 °C). Les tester en coupant un capteur simulé.
4. Bonus : notebook pandas qui trace le CO2 d'une salle et marque les points à plus de 3 écarts-types de la moyenne glissante.

## Où il en est

*(tenu à jour par son assistant à chaque compte rendu)*

- 15 déc. : base TimescaleDB montée. Dépôt commun ouvert ; installer Antigravity et faire une première session avant la présentation du 16 déc.
- 16 déc. : `donnees/requetes.sql` (5 requêtes) et `donnees/anomalies.sql` (3 règles) déposés. Préparation de l'oral S3 démarrée (pitch client ok, slides 4-5 et jury à répéter).

## Compris / à revoir

*(tenu à jour par son assistant)*

- Compris : pitch client du projet (gaspillage/inconfort vs jumeau numérique et régulation).
- À revoir : explication en 2 phrases des requêtes/anomalies SQL, confirmation des tests sur TimescaleDB, définitions des 3 pannes et du simulateur, répétition slides 4-5.
