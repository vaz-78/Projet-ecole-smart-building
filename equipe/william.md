# William Hinze — BIM

- GitHub : `Clipmyr`
- Assistant IA : Claude (Claude Code)
- **Lot : BIM 2 — Inventaire et modèle**

## Mission

Dresser la liste de ce que le BOS doit connaître (espaces, équipements, mesures), donner à chaque ligne sa classe Brick, et dessiner le schéma d'architecture pour que tout le monde, jury compris, le comprenne en 30 secondes. L'inventaire est la matière première du futur passage IFC vers Brick.

## Tâches en cours

1. **Présentation du 16 déc.** : slides 3 (la solution) et 8 (preuves d'avancement), voir `docs/seances/s03-presentation.md`. Collecter les chiffres de chaque lot pour la slide 8.
2. Inventaire : une ligne par espace ou équipement, colonnes `code`, `nom`, `étage`, `type`, `contenu dans`, `mesures prévues`, `classe Brick`. Les codes doivent être exactement ceux de la maquette d'Axelle. **Pas encore fait** : objectif de la séance 4.
3. Classes Brick à chercher sur https://brickschema.org (`Room`, `Floor`, `AHU`, `Radiator`, `CO2_Level_Sensor`…) ; en cas de doute, un « ? » et on tranche en équipe.
4. Déposer l'inventaire et le schéma dans `inventaire/`.

## Où il/elle en est

*(tenu à jour par son assistant à chaque compte rendu)*

- 15 déc. : dépôt commun ouvert. Première session avec l'assistant à faire avant la présentation du 16 déc.
- 16 déc. : relecture du diaporama, corrections et suggestions déposées dans `journal/2026-12-16_william_suggestions-presentation.md`.
- 16 déc. (fin de matinée) : répétition des slides 3 et 8 et simulation du jury (Q1-5, 9, 10) faites. Slides prêtes, chiffres de la slide 8 en attente d'Axelle et Saoban.
- 16 déc. (midi) : inventaire Brick v0 (42 lignes, salles supposées) et schéma d'architecture déposés dans `inventaire/`. En attente de la liste réelle des salles d'Axelle.

## Compris / à revoir

*(tenu à jour par son assistant)*

- Compris : différence maquette / jumeau numérique ; différence avec une GTB ; pourquoi un nom unique par salle ; rôle de l'inventaire et de Brick ; un capteur porte le code de sa salle pour y être relié.
- À revoir : conséquence d'un renommage de salle non reporté (la mesure devient orpheline, la 3D ne la colore plus) ; arguments économies d'énergie et décret BACS (Q1) ; on pilote les équipements, pas les capteurs (Q2) ; citer le simulateur (Q4) ; dire ce qu'il a personnellement fait (Q5).
