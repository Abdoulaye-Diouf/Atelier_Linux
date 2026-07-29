# Atelier Linux — Préparation d'un environnement IA

Projet réalisé dans le cadre de la formation **Master 2 Business Intelligence** / **Orange Digital Center (ODC)**.

L'objectif est de préparer, à la main puis de manière automatisée, un environnement Linux complet destiné à un projet d'intelligence artificielle : organisation des données, gestion des utilisateurs et des permissions, installation des outils, récupération d'un dataset, gestion des processus, sauvegarde et automatisation.

## Contenu du dépôt

| Fichier / Dossier | Description |
|---|---|
| `setup_project.sh` | Script bash qui automatise la création complète de l'environnement (arborescence, configuration, installation des outils, téléchargement du dataset, sauvegarde). |
| `Rapport_Atelier_Linux.docx` | Rapport détaillé de l'atelier : commandes utilisées, options expliquées, commentaires et captures d'écran pour chaque question du sujet. |
| `Atelier-linux-p1ia.pdf` | Énoncé original de l'atelier. |

## Arborescence du projet généré

```
IA_Project/
├── api/
├── backup/
├── config/
│   ├── settings.conf
│   └── model.conf
├── datasets/
│   ├── brut/
│   │   ├── train.csv
│   │   ├── test.csv
│   │   ├── clients.csv
│   │   ├── readme.txt
│   │   └── iris.csv
│   └── clean/
├── documentation/
├── logs/
│   ├── application.log
│   └── training.log
├── models/
│   └── modele.txt
├── scripts/
│   ├── train.py
│   ├── preprocess.py
│   └── print-pause.py
└── shared/
```

## Ce qui a été mis en place

- **Organisation des données** : arborescence complète créée via `mkdir -p` et l'expansion d'accolades.
- **Manipulation de fichiers** : lecture, filtrage (`grep`), copie, renommage, suppression, recherche (`find`), concaténation de logs, archivage.
- **Utilisateurs et permissions** : création des comptes `alice`, `bob`, `charles`, `diane`, `eva` (et `frank`), création des groupes `data`, `models`, `api`, `mlops`, `interns`, attribution des propriétaires/groupes et des droits (`chmod`) sur chaque dossier selon le niveau de confidentialité requis.
- **Installation des outils** : `git`, `curl`, `wget`, `htop`, `tree`, `python3`, `python3-pip`, `unzip`.
- **Récupération d'un dataset** : téléchargement du jeu de données `iris.csv` depuis GitHub.
- **Gestion des processus** : lancement, observation (PID, CPU), arrêt et relance d'un script en arrière-plan/premier plan.
- **Sauvegarde** : archive compressée `projet_IA.tar.gz` et test de restauration en dehors du projet.
- **Automatisation** : script `setup_project.sh` regroupant toutes ces étapes en une seule exécution.

## Utilisation du script d'automatisation

```bash
chmod +x setup_project.sh
./setup_project.sh
```

Le script demande le nom du projet, puis crée automatiquement l'arborescence, le fichier de configuration, installe les outils nécessaires, télécharge le dataset et génère une archive de sauvegarde dans `backup/`.

## Prérequis

- Distribution Linux (testé sur Ubuntu, via VirtualBox)
- Accès `sudo`
- Connexion Internet (installation des paquets et téléchargement du dataset)

## Auteur

Abdoulaye Diouf — Master 2 BI, formation IA (Orange Digital Center)