# Campus Twin — schéma d'architecture (v0, 16 déc. 2026)

*Brouillon de William (lot Inventaire). À relire avec Valentin.*

## 1. Les quatre couches en 30 secondes

Le même code de salle (`BT-YCAMPUS-R+1-SALLE-101`) traverse les quatre couches : c'est lui qui relie la mesure du capteur à la bonne salle dans la maquette.

```mermaid
flowchart LR
    subgraph C1["1. Maquette (Axelle)"]
        R["Revit"] --> I["IFC4<br/>IfcSpace.Name = code"]
    end
    subgraph C2["2. Modèle (William)"]
        INV["Inventaire<br/>code + classe Brick"] --> BR["Modèle Brick<br/>Room, CO2_Level_Sensor…"]
    end
    subgraph C3["3. Données (Saoban)"]
        CAP["Capteurs ou simulateur"] --> MQ["MQTT<br/>bt/ycampus/r1-salle-101/co2"] --> DB["TimescaleDB<br/>table measurements"]
    end
    subgraph C4["4. Usages (Valentin)"]
        U["Tableau de bord · vue 3D<br/>alertes · agent IA"]
    end
    I -- "même code de salle" --> INV
    BR -- "quel capteur, dans quelle salle" --> U
    DB -- "valeurs horodatées" --> U
    BR -. "code converti : minuscules, sans + ni BT-" .-> MQ
```

## 2. Ce que dit le modèle Brick pour une salle

Exemple de la salle 101. Les flèches sont les relations Brick : `hasPart` (contient), `hasLocation` (se trouve dans), `feeds` (alimente).

```mermaid
flowchart TB
    B["BT-YCAMPUS<br/><i>Building</i>"] -- hasPart --> F["BT-YCAMPUS-R+1<br/><i>Floor</i>"]
    F -- hasPart --> S["BT-YCAMPUS-R+1-SALLE-101<br/><i>Room</i>"]
    F -- hasPart --> LT["BT-YCAMPUS-R+1-LT-1<br/><i>Mechanical_Room</i>"]
    CO2["…-SALLE-101-CO2<br/><i>CO2_Level_Sensor</i>"] -- hasLocation --> S
    T["…-SALLE-101-TEMP<br/><i>Air_Temperature_Sensor</i>"] -- hasLocation --> S
    P["…-SALLE-101-PRES<br/><i>Occupancy_Sensor</i>"] -- hasLocation --> S
    RAD["…-SALLE-101-RAD<br/><i>Hot_Water_Radiator</i>"] -- hasLocation --> S
    CTA["…-LT-1-CTA<br/><i>AHU</i>"] -- hasLocation --> LT
    CTA -- feeds --> S
```

## Hypothèses de ce brouillon

- La liste des salles de l'étage R+1 est **supposée** : elle sera remplacée par les pièces réelles de la maquette d'Axelle.
- Les codes d'étage et d'équipements (`-CO2`, `-RAD`, `-CTA`…) ne sont pas définis par le contrat d'interface : ce sont des propositions.
- La présence d'une CTA et de radiateurs à eau chaude est supposée.
