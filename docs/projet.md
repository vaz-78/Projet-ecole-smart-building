# Campus Twin — le projet en une page

## En une phrase

On construit le **système d'exploitation d'un bâtiment du campus** (un BOS, *Building Operating System*) : l'outil qui réunit la maquette du bâtiment, les capteurs et les données au même endroit, pour savoir en temps réel ce qui se passe dans chaque salle, puis alerter et prévoir.

C'est le sujet imposé par le cours : « faire un environnement BOS, réel ou virtuel ». Le projet compte pour une grande part du diplôme et se termine par une démo et une soutenance.

## Notre client : l'école

L'exploitant du campus (direction, services techniques) paie l'énergie et répond du confort des étudiants, mais n'a aucune vue salle par salle : on chauffe par habitude et on réagit aux plaintes. Image de l'accroche : « Salle 204, on étouffe. Salle 206, chauffée pour personne. Le bâtiment ne le sait pas. »

## L'ambition : un agent IA qui pilote le bâtiment

À terme (séances 9-10, d'abord en simulation), un agent IA surveille le bâtiment 24 h/24 : il baisse le chauffage d'une salle vide, le relance avant un cours, prévient un enseignant quand l'air est mauvais, et **explique chaque décision**. Un humain voit tout et peut annuler. Objectif mesurable : −30 % d'heures de chauffage en salle vide, en simulation.

## Le problème qu'on résout

Dans un bâtiment tertiaire, chaque équipement (chauffage, ventilation, éclairage, capteurs) a sa propre marque et son propre protocole. La **GTB** (gestion technique du bâtiment) centralise ces milliers de points de mesure, mais chaque installateur les nomme comme il veut : `TEMP_AMB_S101`, `T_Salle101`, `ZN-101-TMP`… Personne ne sait relire ni croiser ces données.

Le **BOS** se place au-dessus : il traduit tout dans **un modèle commun** (Brick), et ouvre les données à n'importe quelle application. Il sait que tel capteur mesure le CO2 de la salle 101, quelle que soit la marque.

Pourquoi maintenant : le **décret BACS** rend obligatoire l'automatisation et le contrôle des bâtiments tertiaires (au-dessus de 290 kW de chauffage ou de climatisation depuis 2025, de 70 kW en 2030). C'est un métier qui recrute.

## Comment c'est construit : quatre couches

| Couche | Ce qu'elle fait | Outils | Lot |
|---|---|---|---|
| 1. Maquette | Décrit le bâtiment : murs, salles, équipements | Revit → IFC4 | Maquette (BIM) |
| 2. Modèle | Dit ce qu'il y a dans chaque salle et ce que chaque capteur mesure | Brick (classes `Room`, `CO2_Level_Sensor`…) | Inventaire (BIM) |
| 3. Données | Reçoit et stocke les mesures horodatées de chaque salle | Capteurs → MQTT → TimescaleDB (SQL) | Données et IA |
| 4. Usages | Affiche, alerte, prévoit | Tableau de bord, vue 3D, règles d'anomalie, IA | Tous, intégré par Valentin |

**Le fil rouge : un seul nom par salle**, de la maquette Revit jusqu'à la base de données (voir `contrat-interface.md`). Si le nom change en route, la mesure ne retrouve plus sa salle.

## Les lots et qui fait quoi

| Lot | Responsable | Mission | Livrable clé |
|---|---|---|---|
| Maquette | Axelle (BIM 1) | Modéliser l'étage dans Revit, une pièce par salle avec son code | IFC4 vérifié |
| Inventaire et modèle | William (BIM 2) | Lister espaces, équipements et mesures, leur donner une classe Brick, dessiner le schéma d'architecture | Inventaire + schéma |
| Données et IA | Saoban | Base de mesures, requêtes SQL, règles d'anomalie, puis prévision | Requêtes et alertes |
| Intégration | Valentin | Architecture, chaîne capteurs → base, lien entre les lots, relation avec l'école | Plateforme qui tourne |

Chaque lot livre quelque chose qui se teste seul. Valentin assemble.

## Le socle technique

Valentin a construit en dehors de l'école un projet personnel qui fait déjà la chaîne complète sur sa propre chambre : capteurs ESP32, MQTT, base TimescaleDB, Grafana, automate BACnet, modèle Brick, API, vue 3D. Dépôt public : https://github.com/vaz-78/Projet-vitrine-smart-building . Le projet d'école réutilise ce socle, de façon **déclarée**, et l'équipe construit les couches propres au campus (maquette, inventaire, règles sur les données du campus).

## Données réelles ou simulées

Si l'école n'ouvre pas l'accès à sa GTB ou n'autorise pas de capteurs, un **simulateur** produit des mesures réalistes pour chaque salle. Le projet reste démontrable de bout en bout.
