#!/bin/bash

if [ ! -d ".sh-toolbox" ];then
	echo "Erreur : le dossier .sh-toolbox n'existe pas ou n'est pas au bon endroit"
	exit 1
fi

if [ ! -f ".sh-toolbox/archives" ]; then
	echo "Erreur : le fichier archives n'existe pas"
	exit 2
fi


for f in ".sh-toolbox"/*.tar.gz; do # On parcourt le dossier
	base=$(basename "$f")
	i=0 # Ce i sert à compter à quelle ligne on en est dans le parcours du fichier
	ok=0
	while read ligne; do # On parcourt le fichier archives
		i=$((i+1)) # On incrémente le i qui compte à quelle ligne du fichier on est
		if [ "$i" -eq 1 ];then # Si c'est la première ligne c'est le compteur, pas une ligne pour une archive
			continue
		fi
		nom=$(echo "$ligne" | cut -d ":" -f1)
		if [[ "$base" == "$nom" ]]; then
			ok=1
		fi
	done < ".sh-toolbox/archives"
	if [ $ok -ne 1 ]; then
		echo "Attention : le dossier .sh-toolbox contient le fichier $base non présent dans le fichier archives"
		exit 3
	fi
done


i=0
while read ligne; do
	i=$((i+1))
	if [ "$i" -eq 1 ];then
		continue
	fi
	nom=$(echo "$ligne" | cut -d ":" -f1)
	date=$(echo "$ligne" | cut -d ":" -f2)
	cle=$(echo "$ligne" | cut -d ":" -f3)
	if [ ! -f ".sh-toolbox/$nom" ]; then 
			echo "Erreur : $nom est listé mais n'est pas présent dans .sh-toolbox"
			exit 3
	fi
	if [ -z "$cle" ]; then
			echo "$nom  |  $date  | clé inconnue"
		else
			echo "$nom  |  $date  | clé connue"
	fi

done < ".sh-toolbox/archives"



exit 0