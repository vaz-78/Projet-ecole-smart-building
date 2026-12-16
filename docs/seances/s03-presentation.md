# Séance 3 — mercredi 16 déc. 2026 : présentation orale du point d'étape

*Version 3 du 16 déc. matin : slide 10 remplacée (« Nos dépendances, nos replis ») et corrections de mise en page de William appliquées. L'orateur et la durée ne sont plus affichés sur les slides, seulement dans les notes.*

## Le format (fiche consigne Ynov)

- **10 minutes de présentation + 15 minutes de questions** du jury.
- **10 slides, 1 minute chacune.** Une minute, c'est environ 150 mots : il faut aller à l'essentiel.
- **Note collective, avec un malus si un membre paraît peu contributif.** Chacun doit donc parler, et surtout savoir répondre aux questions. Les 15 minutes de questions comptent plus que les 10 minutes d'oral.
- **Le jury n'est pas technicien.** Ton commercial : on vend un projet à un client (l'école), pas un cours d'informatique. Pas de jargon, des images, des chiffres.
- Le lien du diaporama est partagé par Valentin sur le Teams de l'équipe.

## Le déroulé, slide par slide

| # | Slide | Qui | Le message en une phrase |
|---|---|---|---|
| 1 | Accroche | Valentin | « Salle 204, on étouffe. Salle 206, chauffée pour personne. Le bâtiment ne le sait pas. » |
| 2 | Le besoin : notre client, l'école | Valentin | L'école pilote son bâtiment à l'aveugle, et le décret BACS va l'obliger à s'équiper. |
| 3 | La solution | **William** | Un jumeau numérique : le bâtiment qui voit, comprend et agit. |
| 4 | L'agent IA | **Saoban** | Une IA qui pilote le bâtiment et explique chaque décision ; objectif des séances 9-10, en simulation. |
| 5 | Objectifs mesurables | **Saoban** | Cinq objectifs vérifiables à l'oral final, chacun avec un chiffre cible. |
| 6 | L'équipe | **Axelle** | Quatre métiers, quatre missions, chacune testable seule. |
| 7 | Rétroplanning | **Axelle** | Onze séances, cinq jalons. |
| 8 | Preuves d'avancement | **William** | On ne part pas de rien : ce qui est déjà fait, et un prototype qui tourne. |
| 9 | Risques | Valentin | Quatre risques classés par gravité, chacun avec sa parade. |
| 10 | Nos dépendances, nos replis | Valentin | Quatre points où l'on dépend de l'école : pour chacun, notre démarche et notre solution de repli. Puis : « À vous. » |

## Ce que chacun dit et prépare

### William (BIM 2) — slides 3 et 8

**Slide 3, la solution (1 min).** Campus Twin, c'est le jumeau numérique du campus : une copie virtuelle du bâtiment, vivante. **Il voit**, grâce à des capteurs dans les salles (air, température, présence). **Il comprend**, parce que la maquette 3D sait où est chaque salle et chaque capteur. **Il agit** : il alerte, il affiche, et il pilote. Montrer l'image : quand l'air d'une salle devient mauvais, elle passe au rouge dans la maquette.

**Slide 8, les preuves (1 min).** On ne part pas de rien. En deux séances : une règle de nommage commune, pour que chaque salle porte le même nom partout. Puis les chiffres de chaque lot. Et surtout, un prototype tourne déjà jour et nuit : de vrais capteurs, une base de données, une maquette 3D qui change de couleur. C'est le projet personnel de Valentin, déclaré, qui sert de socle : notre projet est donc atteignable.

**À apporter** : les trois chiffres de la slide 8 (salles modélisées par Axelle, lignes de ton inventaire, requêtes de Saoban : demande-les aux autres ce matin), et ta charge en heures pour la slide 6.

### Saoban (Data/IA) — slides 4 et 5

**Slide 4, l'agent IA (1 min).** L'IA, tout le monde l'utilise pour écrire du texte. Nous, on la met aux commandes d'un bâtiment. Lire le journal de l'agent : à 2 h du matin, une salle vide est chauffée, il baisse la consigne et explique pourquoi ; à 7 h 30, il relance le chauffage parce qu'un cours commence ; à 10 h, il prévient l'enseignant que l'air est mauvais. Un exploitant virtuel qui ne dort jamais, et un humain qui voit tout et peut annuler. **Dire honnêtement** : c'est l'objectif des séances 9 et 10, d'abord en simulation.

**Slide 5, objectifs mesurables (1 min).** Des objectifs vérifiables, pas des promesses. À l'oral final : un étage entier modélisé (100 % des salles avec leur code) ; plus de 95 % des mesures bien reçues ; les trois pannes de capteur détectées seules (capteur muet, valeur figée, valeur absurde) ; un agent qui réduit d'au moins 30 % les heures de chauffage en salle vide, mesuré en simulation ; et n'importe qui comprend l'état d'une salle en moins de 5 secondes, testé sur des personnes extérieures.

**À apporter** : le nombre de requêtes et de règles qui tournent (pour la slide 8), ta charge en heures.

### Axelle (BIM 1) — slides 6 et 7

**Slide 6, l'équipe (1 min).** On est quatre, chacun fait son vrai métier. Axelle construit la maquette du bâtiment. William fait l'inventaire de tout ce qu'il y a dans les salles. Saoban gère les données et l'IA. Valentin est chef de projet et assemble. Donner la charge de chacun. Chaque mission produit un résultat testable seul : si quelqu'un est absent, les autres ne sont pas bloqués. La compétence manquante (développement web) est couverte par le prototype de Valentin.

**Slide 7, le rétroplanning (1 min).** Onze séances, une toutes les trois semaines. Cinq jalons, chacun avec un livrable :
- **J1, séance 5** : maquette et inventaire complets ;
- **J2, séance 7** : mesures reliées aux salles, 3D vivante ;
- **J3, séance 8** : alertes et tableau de bord ;
- **J4, séance 10** : agent IA en simulation ;
- **J5, oral final** : démo en direct.

Pour ne pas perdre le fil : un espace commun, un compte rendu à chaque séance, un assistant IA par membre. Les dates après la séance 3 sont estimées.

**À apporter** : la charge en heures des quatre membres (à collecter ce matin), le nombre de salles modélisées et nommées (pour la slide 8), la date de la séance 1 et de l'oral final si tu les as.

### Valentin — slides 1, 2, 9, 10

Accroche, besoin du client, risques, dépendances et replis. Il intègre les chiffres de chacun dans les slides.

**Pourquoi la slide 10 a changé** : le jury note, il ne finance rien. On ne lui demande donc pas de ressources : on lui montre qu'on a identifié nos dépendances envers l'école (données de la GTB, plans, pose de capteurs, validation de l'agent IA), qu'on mène nous-mêmes les démarches, et qu'on a un repli pour chacune. Phrase clé : « Quoi qu'il arrive, la démo finale aura lieu. »

## Les trous à remplir dans les slides (avant le passage)

| Slide | Ce qui manque | Qui le fournit |
|---|---|---|
| 3 | Capture ou vidéo de la vue 3D (salle qui passe au rouge) | Valentin |
| 6 | Charge en heures de chacun | chacun → Axelle |
| 7 | Date de la séance 1 et date de l'oral final | Valentin ou Axelle |
| 8 | Salles modélisées / lignes d'inventaire / requêtes qui tournent | Axelle / William / Saoban → William |

**Personne n'invente un chiffre.** Si un chiffre n'est pas sûr, on dit « environ » ou on dit ce qui reste à faire. Exemple : l'inventaire Brick n'est pas encore fait, c'est l'objectif du jalon J1.

## Les 15 minutes de questions : ce que le jury va probablement demander

Avec le malus « membre peu contributif », **chaque membre doit pouvoir répondre aux questions 1 à 5**, et aux questions de son lot. Idée de réponse entre parenthèses.

**Sur le projet (tout le monde)**
1. « Concrètement, ça sert à quoi pour l'école ? » (Voir salle par salle l'air, la température, l'occupation ; arrêter de chauffer des salles vides ; se mettre en conformité avec le décret BACS.)
2. « C'est quoi un jumeau numérique ? » (Une copie virtuelle du bâtiment, reliée aux capteurs, qui montre en direct ce qui s'y passe.)
3. « Qu'est-ce qui vous différencie d'une GTB classique ? » (La GTB pilote les équipements, mais chaque installateur nomme les données à sa façon. Nous, on décrit tout dans un modèle commun relié à la maquette, et on ajoute un agent IA qui explique ses décisions.)
4. « Vous avez accès aux données du campus ? » (Pas encore : la démarche auprès des services techniques est prévue avant la séance 4. En attendant, un simulateur produit des mesures réalistes : le projet reste démontrable.)
5. « Qui fait quoi, et qu'est-ce que toi tu as fait ? » (Sa mission en une phrase, et ce qu'il a déjà produit.)

**Sur l'agent IA (Saoban d'abord, mais tout le monde doit savoir le résumer)**
6. « L'IA peut-elle faire une bêtise ? » (Chaque action est visible et annulable par un technicien, et on commence en simulation, pas sur le vrai bâtiment.)
7. « Pourquoi -30 % ? D'où vient ce chiffre ? » (C'est une cible qu'on mesurera en simulation, en comparant avec et sans l'agent les heures de chauffage dans des salles vides.)
8. « L'IA, c'est ChatGPT ? » (Un modèle de langage qui lit l'état du bâtiment et propose ou applique une action, avec ses raisons ; le choix exact du modèle sera fait aux séances 9-10.)

**Sur la maquette et l'inventaire (Axelle, William)**
9. « Pourquoi un nom unique par salle est-il si important ? » (C'est ce qui relie la mesure du capteur à la bonne salle dans la maquette. Si le nom change en route, la donnée est perdue.)
10. « Comment savez-vous ce qu'il y a dans chaque salle ? » (L'inventaire : salles, équipements, capteurs, chacun décrit avec le vocabulaire international Brick.)

**Sur l'organisation (Valentin, Axelle)**
11. « Le projet repose sur Valentin ? » (Non : chaque mission est indépendante et testable seule. Le prototype de Valentin est un socle déclaré, l'équipe construit tout ce qui est propre au campus.)
12. « Comment vous gérez trois semaines entre deux séances ? » (Espace commun, comptes rendus, et un assistant IA par membre qui connaît le projet. C'est d'ailleurs comme ça qu'on a préparé cet oral.)

## Consigne pour l'assistant IA de chaque membre

Ce soir ou demain matin, avec ton membre :
1. Explique le projet en 5 phrases (`docs/projet.md`), puis demande-lui de te le réexpliquer **comme à un client non technicien**. Corrige.
2. Prends ses deux slides : explique chaque idée et pourquoi elle est là. Vérifie qu'il sait définir chaque mot (`docs/glossaire.md`).
3. Aide-le à rassembler ses chiffres (tableau des trous ci-dessus). S'il lui manque une info, note-la dans le journal pour Valentin.
4. **Répétition chronométrée** : demande-lui d'écrire ou de dicter ce qu'il dirait pour chaque slide. **1 minute maximum, environ 150 mots.** Retour franc : trop long, jargon, idée manquante, phrase d'ouverture faible.
5. **Simulation du jury** : pose-lui les questions 1 à 5, puis celles de son lot, **une à la fois**, comme un jury sceptique. Corrige chaque réponse. Insiste sur la question 5 : il doit savoir dire ce qu'il a personnellement fait.
6. Dépose le compte rendu dans `journal/` : ses chiffres, son temps de parole estimé, les questions où il reste fragile.
