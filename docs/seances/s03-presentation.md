# Séance 3 — mercredi 16 déc. 2026 : présentation orale du point d'étape

## Le format

- **30 minutes** : 20 min d'oral, 10 min de questions du jury.
- **10 slides**, préparées par Valentin. Le lien du diaporama est partagé par Valentin sur le Teams de l'équipe.
- **Tout le monde parle.** Chacun présente son lot : c'est demandé, et le jury veut voir que chaque membre comprend le projet, pas seulement le porteur.

## Le déroulé, slide par slide

| # | Slide | Qui | Durée | Le message en une phrase |
|---|---|---|---|---|
| 1 | Campus Twin (titre) | Valentin | 1 min | On construit le « système d'exploitation » d'un bâtiment du campus. |
| 2 | Pourquoi un BOS ? | Valentin | 2 min | Chaque équipement parle sa langue ; le BOS traduit tout dans un modèle commun. Le décret BACS l'impose. |
| 3 | Quatre couches (architecture) | **William** | 2 min | Maquette → modèle Brick → données → usages, reliés par un seul nom par salle. |
| 4 | Quatre lots, un responsable | Valentin | 1 min 30 | Chacun fait son vrai métier, chaque lot se teste seul. |
| 5 | Calendrier des 11 séances | Valentin | 2 min | Cadrer, fondations, relier, montrer, prévoir, démo. |
| 6 | Lot 1 · Maquette | **Axelle** | 2 min 30 | La maquette est la base : une pièce par salle, avec son code. |
| 7 | Lot 2 · Inventaire | **William** | 2 min 30 | L'inventaire dit ce que sont les choses et ce qu'on y mesure, dans le vocabulaire Brick. |
| 8 | Lot 3 · Données et IA | **Saoban** | 2 min 30 | On apprend à lire les mesures et à repérer ce qui cloche, avant toute IA. |
| 9 | Les indicateurs (KPI) | **Saoban** | 2 min | Pilotage du projet en haut, ce que le BOS mesurera dans chaque salle en bas. |
| 10 | Suite et risques | Valentin | 2 min | Objectifs de la séance 4, trois risques et leurs parades. |

**BIM 1 = Axelle** (maquette), **BIM 2 = William** (inventaire et schéma).

## Ce que chacun doit préparer

### Axelle (BIM 1) — slide 6 (Maquette)

**Ce que tu dis** (≈ 2 min 30) : ta partie, c'est la maquette, la base de tout. Tu modélises l'étage dans Revit sans détail inutile : murs, portes, et surtout une pièce par salle avec son code. Pourquoi le code compte autant : c'est lui qui permettra de retrouver la mesure du capteur dans la bonne salle. Puis : ce qui est fait, ce qui reste, ce que tu fais à la séance 4.

**À apporter / remplir sur la slide** :
- quel bâtiment et quel étage ;
- nombre de pièces modélisées / nombre total ;
- pourcentage de codes conformes au contrat ;
- nombre d'équipements placés dans la salle test ;
- une **capture** : la maquette ouverte dans une visionneuse IFC (BIMvision, usBIM.viewer, ifc.app), une salle sélectionnée avec son code visible.

### William (BIM 2) — slides 3 et 7 (Architecture et Inventaire)

**Slide 3** (≈ 2 min) : on lit le schéma de gauche à droite. 1, la maquette décrit le bâtiment. 2, le modèle Brick dit ce qu'il y a dans chaque salle et ce que chaque capteur mesure. 3, les capteurs envoient leurs mesures dans une base. 4, on s'en sert pour afficher, alerter et prévoir. Ce qui relie tout : le code de la salle.

**Slide 7** (≈ 2 min 30) : la maquette dit *où* sont les choses ; l'inventaire dit *ce qu'elles sont* et *ce qu'on y mesure*. Brick, c'est un dictionnaire international : au lieu d'écrire « sonde CO2 » chacun à sa façon, on écrit `CO2_Level_Sensor`. Puis : combien de lignes sont faites, ce qui reste.

**À apporter / remplir** :
- nombre de lignes dans l'inventaire, et pourcentage avec une classe Brick (l'inventaire Brick **n'est pas encore fait** : dis-le honnêtement, c'est l'objectif de la séance 4) ;
- schéma d'architecture : fait ou en cours ;
- une **capture** d'un extrait du tableau d'inventaire (colonnes code, type, salle, classe Brick).

### Saoban — slides 8 et 9 (Données et KPI)

**Slide 8** (≈ 2 min 30) : ta partie, c'est ce qu'on fait des mesures. D'abord savoir les lire : dernière valeur de chaque salle, moyenne par heure. Ensuite repérer ce qui cloche : un capteur qui n'envoie plus rien depuis 10 minutes, c'est une panne, et ta règle le signale. L'IA viendra après : on apprend d'abord ce que disent les données, sinon le modèle apprend n'importe quoi.

**Slide 9** (≈ 2 min) : deux familles d'indicateurs. En haut, le pilotage du projet (séances, livrables, salles modélisées, points inventoriés). En bas, ce que le BOS mesurera en service : qualité de l'air (CO2 sous 1 000 ppm plus de 90 % du temps occupé), confort (19-21 °C), gaspillage (0 h de chauffage dans une salle vide), fiabilité des données (plus de 95 % des mesures reçues). Ce sont des **cibles**, calculées sur les vraies mesures plus tard.

**À apporter / remplir** :
- nombre de requêtes de lecture qui tournent (sur 5) et de règles d'anomalie validées (sur 3) ;
- base de test utilisée (Docker / Postgres local) ;
- une **capture** : le résultat de la règle « capteur muet » qui signale une salle sans mesure.

### Valentin — slides 1, 2, 4, 5, 10

Ouverture, contexte, organisation, calendrier, conclusion. Il collecte les chiffres des autres **avant 12 h** pour les mettre dans les slides.

## Questions probables du jury (et l'idée de réponse)

Chaque membre doit pouvoir répondre aux questions de son lot, et au moins aux trois premières.

1. **« C'est quoi la différence entre une GTB et un BOS ? »** La GTB pilote les équipements mais chacun nomme ses points comme il veut. Le BOS décrit tout dans un modèle commun (Brick) et ouvre les données aux applications.
2. **« Pourquoi Brick et pas juste l'IFC ? »** L'IFC décrit le bâtiment tel qu'il est construit ; il ne connaît pas les points de mesure ni les séries de données. Brick décrit le bâtiment *en exploitation* : quel capteur mesure quoi, dans quelle salle.
3. **« Vous avez accès aux données du campus ? »** Pas encore. En attendant, un simulateur produit des mesures réalistes : le projet reste démontrable.
4. *(BIM 1)* « Comment vous assurez que les noms sont les mêmes partout ? » Le contrat d'interface, vérifié dans la visionneuse IFC sur chaque IfcSpace.
5. *(BIM 2)* « Comment vous choisissez la classe Brick ? » Sur brickschema.org, et en cas de doute on tranche en équipe.
6. *(Saoban)* « Pourquoi pas d'IA tout de suite ? » Sans données propres et comprises, un modèle apprend des erreurs. Les règles d'anomalie nettoient d'abord.
7. **« Qui a fait la partie technique ? »** Un socle existant de Valentin (projet personnel), réutilisé et déclaré ; l'équipe construit les couches propres au campus.

## Consigne pour l'assistant IA de chaque membre

Ce soir ou demain matin, avec ton membre :
1. Explique-lui le projet en 5 phrases (`docs/projet.md`), puis demande-lui de te le réexpliquer. Corrige.
2. Explique sa ou ses slides et pourquoi chaque point compte. Vérifie qu'il sait définir chaque mot de sa slide (`docs/glossaire.md`).
3. Aide-le à rassembler ses chiffres et sa capture. S'il lui manque une info, note-la dans le journal pour Valentin.
4. **Répétition** : demande-lui d'écrire ou de dicter ce qu'il dirait, chronomètre approximatif à la clé (≈ 150 mots par minute). Fais-lui un retour franc : trop long, jargon, point manquant.
5. **Simulation du jury** : pose-lui 3 questions de la liste ci-dessus, une à la fois, et corrige ses réponses.
6. Dépose le compte rendu dans `journal/` avec ses chiffres, sa capture (ou le lien Teams), et ce qui reste fragile.
