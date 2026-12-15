# Démarrer avec Gemini dans Antigravity (Saoban)

Antigravity est l'éditeur de code de Google avec un agent Gemini intégré. Il lit automatiquement le fichier `AGENTS.md` du dépôt, qui lui dit qui il est et comment travailler avec toi. Durée : 15 minutes, une seule fois.

## 1. Les prérequis

- Un **compte GitHub** et l'**invitation acceptée** au dépôt `vaz-78/Projet-ecole-smart-building` (dans tes mails ou sur github.com, cloche en haut à droite).
- **Git** installé sur ton PC : https://git-scm.com/downloads (sous Windows, garde les options par défaut : elles installent aussi le « Git Credential Manager », qui gère la connexion à GitHub).
- Un compte Google (Gmail).

## 2. Installer Antigravity

1. Télécharge Antigravity sur **https://antigravity.google** et installe-le.
2. Au premier lancement, connecte-toi avec ton compte Google et choisis un thème.

## 3. Récupérer le dépôt

Dans le panneau de l'agent, écris :

> Clone le dépôt https://github.com/vaz-78/Projet-ecole-smart-building dans mon dossier Documents, puis ouvre ce dossier comme espace de travail.

L'agent va proposer de lancer `git clone` : accepte. Une fenêtre de connexion GitHub peut s'ouvrir dans le navigateur la première fois : connecte-toi.

Si l'agent n'y arrive pas : menu **File > Open Folder** après avoir lancé toi-même `git clone https://github.com/vaz-78/Projet-ecole-smart-building` dans un terminal, depuis `Documents`.

## 4. Le premier message

Une fois le dossier ouvert, écris à l'agent :

> Je suis Saoban, responsable du lot Données et IA de l'équipe Campus Twin. Lis AGENTS.md et suis ses consignes : fais-moi le point, puis prépare-moi pour la présentation de demain.

## 5. Ensuite, à chaque fois

- Ouvre le dossier dans Antigravity et parle à l'agent. Il fait `git pull` au début (pour voir ce que les autres ont fait) et dépose ton compte rendu avec `git push` à la fin.
- Si un push échoue (conflit, connexion), demande-lui « explique-moi l'erreur et corrige-la » ; en dernier recours, préviens Valentin.
- Tes fichiers SQL et notebooks vont dans `donnees/`.
