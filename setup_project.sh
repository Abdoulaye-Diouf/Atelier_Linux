#!/bin/bash
# ============================================
# setup_project.sh
# Automatise la création complète de l'environnement
# Linux pour le projet d'IA (Atelier Linux)
# ============================================

set -e   # arrête le script à la première erreur

# ------------------------------------------------
# 1. Demander le nom du projet
# ------------------------------------------------
read -p "Nom du projet : " PROJECT_NAME
BASE_DIR=~/$PROJECT_NAME

# ------------------------------------------------
# 2. Créer l'arborescence complète
# ------------------------------------------------
mkdir -p "$BASE_DIR"/{datasets/brut,datasets/clean,config,logs,scripts,models,backup,api,documentation,shared}
echo "Arborescence créée dans $BASE_DIR"

# ------------------------------------------------
# 3. Créer les fichiers de configuration
# ------------------------------------------------
cat > "$BASE_DIR/config/settings.conf" << EOF
PROJECT_NAME=$PROJECT_NAME
DATA_PATH=datasets/brut
MODEL_PATH=models
LOG_LEVEL=INFO
API_PORT=8000
AUTHOR=Equipe IA
EOF

cat > "$BASE_DIR/config/model.conf" << EOF
MODEL=RandomForest
N_ESTIMATORS=100
MAX_DEPTH=10
TEST_SIZE=0.2
RANDOM_STATE=42
EOF
echo "Fichiers de configuration créés"

# ------------------------------------------------
# 4. Créer les fichiers de données (datasets/brut)
# ------------------------------------------------
cat > "$BASE_DIR/datasets/brut/readme.txt" << EOF
Projet : IA de prédiction des achats

Ce dossier contient les données brutes destinées
à l'entraînement d'un modèle de Machine Learning.

Fichiers disponibles :

- train.csv
- test.csv
- clients.csv

Ne jamais modifier directement les fichiers originaux.

Les versions nettoyées devront être placées
dans datasets/clean.
EOF

cat > "$BASE_DIR/datasets/brut/train.csv" << EOF
id,age,revenu,ville,achat
1,25,350000,Dakar,Oui
2,42,720000,Thies,Non
3,31,500000,Saint-Louis,Oui
4,28,410000,Dakar,Oui
5,54,900000,Kaolack,Non
6,36,620000,Ziguinchor,Oui
7,29,470000,Thies,Oui
8,47,850000,Dakar,Non
9,39,650000,Louga,Oui
10,26,390000,Matam,Non
EOF

cat > "$BASE_DIR/datasets/brut/test.csv" << EOF
id,age,revenu,ville
11,30,520000,Dakar
12,41,710000,Thies
13,27,430000,Louga
14,50,910000,Saint-Louis
15,35,610000,Ziguinchor
EOF

cat > "$BASE_DIR/datasets/brut/clients.csv" << EOF
client,profession,anciennete
Ali,Ingenieur,5
Fatou,Comptable,3
Moussa,Professeur,8
Awa,Docteur,12
Cheikh,Informaticien,2
EOF
echo "Fichiers de données créés dans datasets/brut"

# ------------------------------------------------
# 5. Créer les logs (logs/)
# ------------------------------------------------
cat > "$BASE_DIR/logs/application.log" << EOF
2026-07-18 08:00:10 INFO Application démarrée
2026-07-18 08:00:15 INFO Chargement du dataset
2026-07-18 08:00:17 WARNING Valeurs manquantes détectées
2026-07-18 08:00:20 INFO Nettoyage terminé
2026-07-18 08:00:30 INFO Modèle prêt
EOF

cat > "$BASE_DIR/logs/training.log" << EOF
Epoch 1 : Loss = 0.82
Epoch 2 : Loss = 0.60
Epoch 3 : Loss = 0.45
Epoch 4 : Loss = 0.32
Epoch 5 : Loss = 0.28
Training terminé.
EOF
echo "Fichiers de logs créés"

# ------------------------------------------------
# 6. Créer les scripts Python (scripts/)
# ------------------------------------------------
cat > "$BASE_DIR/scripts/train.py" << 'EOF'
print("Chargement des données...")
print("Prétraitement...")
print("Entraînement du modèle...")
print("Sauvegarde du modèle...")
EOF

cat > "$BASE_DIR/scripts/preprocess.py" << 'EOF'
print("Lecture du fichier train.csv")
print("Suppression des valeurs manquantes")
print("Encodage des variables")
print("Normalisation")
print("Export terminé")
EOF

cat > "$BASE_DIR/scripts/print-pause.py" << 'EOF'
import time

for i in range(1000):
    print(i)
    time.sleep(1)
EOF
echo "Scripts Python créés (train.py, preprocess.py, print-pause.py)"

# ------------------------------------------------
# 7. Créer le fichier d'info du modèle (models/)
# ------------------------------------------------
cat > "$BASE_DIR/models/model_info.txt" << EOF
Nom du modèle : Random Forest

Version : 1.0

Date : $(date +%d/%m/%Y)

Accuracy : 94 %

Auteur : Equipe IA
EOF
echo "Fichier model_info.txt créé"

# ------------------------------------------------
# 8. Installer les outils nécessaires
# ------------------------------------------------
echo "Installation des outils..."
sudo apt update -qq
sudo apt install -y -qq git curl wget htop tree python3 python3-pip unzip

# ------------------------------------------------
# 9. Télécharger le dataset externe (iris.csv)
# ------------------------------------------------
DATASET_URL="https://raw.githubusercontent.com/mwaskom/seaborn-data/master/iris.csv"
wget -q "$DATASET_URL" -O "$BASE_DIR/datasets/brut/iris.csv"
echo "Dataset téléchargé"

# ------------------------------------------------
# 10. Compresser le projet (backup/)
# ------------------------------------------------
tar -czf "$BASE_DIR/backup/${PROJECT_NAME}.tar.gz" --exclude="$PROJECT_NAME/backup" -C ~ "$PROJECT_NAME"
echo "Archive créée"

# ------------------------------------------------
# 11. Afficher un résumé
# ------------------------------------------------
echo "=========================="
echo "Projet créé"
echo "Nom : $PROJECT_NAME"
echo "Arborescence : OK"
echo "Fichier de config : OK"
echo "Logiciels : OK"
echo "Datasets : OK"
echo "Archive : backup/${PROJECT_NAME}.tar.gz"
echo "Installation terminée."
echo "=========================="

# ------------------------------------------------
# 12. Rapport de vérification détaillé
# ------------------------------------------------
echo ""
echo "===== RAPPORT DE VÉRIFICATION ====="
echo "--- Arborescence complète ---"
tree "$BASE_DIR" 2>/dev/null || find "$BASE_DIR" -print

echo ""
echo "--- Fichiers créés dans datasets/brut ---"
ls -la "$BASE_DIR/datasets/brut"

echo ""
echo "--- Fichiers de configuration ---"
ls -la "$BASE_DIR/config"

echo ""
echo "--- Logs ---"
ls -la "$BASE_DIR/logs"

echo ""
echo "--- Scripts ---"
ls -la "$BASE_DIR/scripts"

echo ""
echo "--- Archive de sauvegarde ---"
ls -lh "$BASE_DIR/backup"

echo ""
echo "--- Nombre total de fichiers dans le projet ---"
find "$BASE_DIR" -type f | wc -l

echo "===== FIN DU RAPPORT ====="