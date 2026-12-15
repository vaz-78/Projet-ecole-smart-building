# Contrat d'interface — un seul nom par salle

**Pourquoi ce document existe** : la maquette, l'inventaire, les capteurs et la base de données parlent de la même salle. Si chacun la nomme à sa façon, la mesure du capteur ne retrouve plus sa salle dans la maquette. Ce contrat fixe **le** nom de chaque salle, pour tout le monde.

## Le code d'un espace (maquette et inventaire)

Format : `BT-YCAMPUS-<niveau>-<situation>[-<précision>]`

- `<niveau>` : `RDC`, `R+1` … `R+6`
- `<situation>` : `HALL`, `BUREAU`, `AMPHI`, `SANITAIRE`, `LT` (local technique), `SALLE`
- `<précision>` : le numéro de la salle

Exemple : `BT-YCAMPUS-R+1-SALLE-101`

Dans Revit : **Numéro** de la pièce = le code ; **Nom** = le nom lisible (`Salle 101`). À l'export IFC, le code se retrouve dans le *Name* de l'IfcSpace.

## Le même espace côté données (MQTT et base)

Le caractère `+` est interdit dans une adresse MQTT (c'est un joker). On applique donc une règle fixe de conversion :

1. tout en minuscules ;
2. on enlève le `+` ;
3. on enlève le préfixe `BT-` et le nom du bâtiment devient un niveau à part.

`BT-YCAMPUS-R+1-SALLE-101` → bâtiment `ycampus`, espace `r1-salle-101` → topic `bt/ycampus/r1-salle-101/co2`

Grandeurs (mêmes noms que le socle) : `temperature`, `humidity`, `co2`, `presence`. En base, chaque mesure est une ligne de la table `measurements` : `ts`, `building`, `space`, `point`, `value`, `unit`.

## Règle d'or

Personne n'invente un autre code. Un doute sur un code → question à Valentin, notée dans le journal.
