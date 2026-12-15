# Glossaire — les mots du projet, en clair

Chaque entrée : à quoi ça sert, puis un exemple du campus.

- **BOS (Building Operating System)** : le « système d'exploitation » du bâtiment. Il réunit toutes les données, les décrit dans un modèle commun et les ouvre aux applications. *Ex. : une appli de réservation de salles demande au BOS « quelles salles sont vides et à moins de 1 000 ppm de CO2 ? ».*
- **GTB (gestion technique du bâtiment)** : le système qui pilote chauffage, ventilation, éclairage. Il centralise les points, mais sans les décrire de façon commune. *Ex. : la GTB du campus sait allumer le chauffage de la salle 101, mais son point s'appelle comme l'installateur l'a voulu.*
- **Décret BACS** : la loi française qui impose une GTB performante dans les bâtiments tertiaires (> 290 kW depuis 2025, > 70 kW en 2030).
- **BIM / maquette numérique** : le modèle 3D du bâtiment où chaque objet porte des informations. *Ex. : la salle 101 dans Revit, avec sa surface et son code.*
- **IFC** : le format ouvert d'échange des maquettes BIM, lisible par tous les logiciels. **IFC4** est la version utilisée.
- **IfcSpace** : dans un fichier IFC, l'objet qui représente une pièce. Son champ *Name* porte le code de la salle.
- **Contrat d'interface** : la règle commune de nommage que tous les lots respectent (voir `contrat-interface.md`).
- **Brick (Brick Schema)** : un dictionnaire international pour décrire un bâtiment et ses capteurs. Au lieu d'écrire « sonde CO2 » chacun à sa façon, on écrit `CO2_Level_Sensor`, et n'importe quel logiciel comprend. Site : https://brickschema.org
- **Classe Brick** : le « type » d'un élément dans Brick : `Room`, `Floor`, `Radiator`, `AHU` (centrale de traitement d'air), `CO2_Level_Sensor`, `Temperature_Sensor`…
- **Capteur / point de mesure** : ce qui produit une valeur (température, CO2, humidité, présence) à intervalles réguliers.
- **MQTT** : le « bureau de poste » des capteurs. Chaque capteur publie sa mesure sous une adresse (un *topic*), et ceux qui l'écoutent la reçoivent. *Ex. : `bt/ycampus/r1-salle-101/co2`.*
- **Base de séries temporelles / TimescaleDB** : une base de données (PostgreSQL) optimisée pour des mesures horodatées. On l'interroge en **SQL**.
- **SQL** : le langage pour poser des questions à une base de données. *Ex. : « donne-moi la dernière mesure de CO2 de chaque salle ».*
- **Anomalie** : une donnée qui signale un problème. Trois règles de base : **capteur muet** (plus de mesure depuis 10 min), **valeur figée** (aucune variation depuis 1 h), **valeur aberrante** (CO2 hors 350-5 000 ppm, température hors 5-40 °C).
- **Simulateur** : un programme qui fabrique des mesures réalistes quand on n'a pas de vrais capteurs.
- **Tableau de bord (Grafana)** : l'écran qui affiche les courbes et les alertes.
- **Jumeau numérique** : la maquette + les données en temps réel. *Ex. : la salle 101 devient rouge dans la vue 3D quand son CO2 dépasse 1 000 ppm.*
- **API** : la « porte d'entrée » qui permet à une application de demander des données au BOS de façon standard.
- **KPI** : un indicateur chiffré qu'on suit dans le temps (avancement du projet, ou confort d'une salle).
