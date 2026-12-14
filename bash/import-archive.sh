#!/bin/bash

# Vérifier que le dossier existe
if [ ! -d ".sh-toolbox" ]; then
    echo "Erreur : le dossier .sh-toolbox n'existe pas"
    exit 1
fi

# Vérifier l'argument
if [ -z "$1" ]; then #$1 = le premier argument (ici le chemin du premier fichier)
    echo "Erreur : aucun argument (chemin fichier archive)"
    exit 2
fi

# Évite les problèmes avec les noms contenant des espaces
IFS=

for archive in $@
do
	if [ "$archive" != "-f" ]; then # Si l'argument est l'option -f pour forcer, on ne le traite pas comme un nom d'archive
		# Vérifier que l'archive existe
		if [ ! -f "$archive" ]; then
			echo "Erreur : archive $archive introuvable"
			exit 2
		fi

		# Récupérer juste le nom du fichier
		nom_archive=$(basename "$archive")

		# Si le fichier existe déjà et sans l'option -f
		if [[ -f ".sh-toolbox/$nom_archive" && $1 != "-f" ]]; then # Si on a l'option -f pour forcer, on ne demande même pas, on continue et on ecrase
			echo -n "Le fichier archive $archive existe déjà, écraser ? (y/n) : "
			read reponse
			if [ $reponse != "y" ]; then
				echo "Copie annulée"
				exit 0  # Copie annulée -> code 0
			fi
		fi

		# Copier
		cp "$archive" ".sh-toolbox/" || { 
			echo "Erreur : copie impossible"
			exit 3
		}

		# Mettre à jour archives
		if [[ ! -f ".sh-toolbox/archives" || $(cat ".sh-toolbox/archives" | wc -l) -eq 0 ]]; then
			echo -n 0 > ".sh-toolbox/archives"
		fi

		# Incrémenter le compteur
		n=$(head -n1 ".sh-toolbox/archives") # On récupère la valeur actuelle du compteur (à la première ligne)
		reste="$(tail -n +2 .sh-toolbox/archives)" # On récupère le reste du fichier (à partir de la deuxième ligne)
		echo $((n+1)) > ".sh-toolbox/archives" # On calcule la nouvelle valeur du compteur, et on l'envoie dans le fichier (ça supprime le reste du fichier temporairement)
		echo "$reste" >> ".sh-toolbox/archives" # On remet le reste du fichier qui avait été supprimé

		# Ajouter la ligne
		echo "$nom_archive:$(date +"%Y%m%d-%H%M%S"):" >> ".sh-toolbox/archives" || {
			echo "Erreur lors de la mise à jour du fichier archives"
			exit 4
		}
		sed -i '/^$/d' .sh-toolbox/archives # Pour éviter d'avoir une ligne vide
		echo "Archive $archive ajoutée avec succès"
	fi
done
exit 0