#!/bin/bash

# Vérification de l'existance du dossier .sh-toolbox et du fichier archives

if [ ! -d ".sh-toolbox" ];then
        echo "Erreur : le dossier .sh-toolbox n'existe pas ou n'est pas au bon endroit"
        exit 1
fi

if [ ! -f ".sh-toolbox/archives" ]; then
        echo "Erreur : le fichier archives n'existe pas"
        exit 2
fi

# 1) Propose la liste des archives disponibles et permet d’en sélectionner une

# Affiche la liste numérotée des archives disponibles
echo "Archives disponibles :"
cat .sh-toolbox/archives | tail +2 | nl -w2 -d") "
# nl numérote toutes les lignes d’un fichier
# largeur = 2 ; séparateur = ") "

# Demande un choix à l'utilisateur
echo -n "Merci d'entrer le numéro d'une archive : "
read choix

# Récupère la ligne sélectionnée dans le fichier "archives"
ligne=$(cat .sh-toolbox/archives | head -n $(( $choix + 1 )) | tail -n 1)
# Vérifie que la ligne existe
if [ -z "$ligne" ]; then
        echo "Selection non valide"
        exit 6
fi

# 2) Décompresse l’archive dans un dossier temporaire

tmpdir=$(mktemp -d) # Crée un répertoire temporaire

nom=$(echo "$ligne" | cut -d ":" -f1) # Récupère le nom de l'archive

tar -xf "$nom" -C "$tmpdir" 2>/dev/null # Décompression de l’archive dans le dossier temporaire

# Vérification du succès de tar
if [ $? -ne 0 ]; then
   echo "Erreur lors de l'extraction de l'archive"
   exit 3
fi

# 3) Parcourt le fichier des logs

logfile="$tmpdir/var/log/auth.log"
datadir="$tmpdir/data"

# Vérifie que le fichier de logs existe
if [ ! -f "$logfile" ]; then
        echo "Fichier des logs manquant"
        exit 4
fi

# 4) Affiche la date et l’heure de la dernière connexion
# Récupère la dernière ligne contenant "session opened for user" et "admin"
derniere_connexion=$(grep "session opened for user " "$logfile" | grep admin | tail -n 1)

# Vérifie qu’on a bien trouvé quelque chose
if [ -z "$derniere_connexion" ]; then
        echo "Impossible de trouver la connexion de l'utilisateur admin"
        exit 4
fi

derniere_connexion_date=$(echo "$derniere_connexion" | awk '{print $1" "$2" "$3}') # Extrait la date lisible (ex: Jan 10 14:22:53)

derniere_connexion_ts=$(date -d "$derniere_connexion_date" +"%s")

echo "Dernière connexion de admin : $derniere_connexion_date"

# 5) Affiche la liste des fichiers modifiés après la connexion

# Vérifie que le dossier data existe
if [ ! -d "$datadir" ]; then
        echo "Erreur: dossier data inexistant"
        exit 5
fi

echo "Fichiers modifiés :"

# Liste tous les fichiers dans data
find "$datadir" -type f > "$tmpdir/all.txt"

# Fichier des fichiers modifiés
echo -n > "$tmpdir/modified.txt"

# Parcourt tous les fichiers
while read f; do
    ts_fichier=$(stat -c %Y "$f")   # timestamp du fichier
	if [ "$ts_fichier" -gt $derniere_connexion_ts ]; then
		echo "$f" >> "$tmpdir/modified.txt"
	fi
done < "$tmpdir/all.txt"

# Affiche la liste des fichiers modifiés
cat "$tmpdir/modified.txt"

# 6) Fichiers identiques (même nom + même taille) mais non modifiés

echo "Fichiers identiques mais non modifies :"

while read modfile; do

        base=$(basename "$modfile")     # Nom du fichier
        size=$(stat -c %s "$modfile")   # Taille du fichier en octets

        # Cherche les candidats : même nom + même taille
        find "$datadir" -type f -name "$base" -size ${size}c > "$tmpdir/cands.txt"

        # Parcourt les candidats
        while read cand; do
                ts_fichier=$(stat -c %Y "$cand")  # timestamp du candidat
                if [ "$ts_fichier" -le "$derniere_connexion_ts" ]; then
                        echo "$modfile --> $cand"
                fi
        done < "$tmpdir/cands.txt"

done < "$tmpdir/modified.txt"
exit 0