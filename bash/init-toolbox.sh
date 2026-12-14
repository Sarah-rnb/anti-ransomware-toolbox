#!/bin/bash

# Verification de l'existence du dossier 
if [ ! -d ".sh-toolbox" ];then
	mkdir .sh-toolbox

	if [ $? -eq 0 ];then # $? : le retour de la dernière commande executée 
		echo "Le dossier .sh-toolbox est créé avec succes"
	else
		echo "Erreur : impossible de créer le dossier .sh-toolbox"
		exit 1
	fi
fi

# Verification de l'existance du fichier .sh-toolbox/archives
if [ ! -f ".sh-toolbox/archives" ];then
	echo -n 0 > ".sh-toolbox/archives"
	if [ $? -eq 0 ];then
		echo "Le fichier .sh-toolbox/archives a été créé avec succes"
	else 
		echo "Erreur : impossible de créer le fichier .sh-toolbox/archives"
		exit 1
	fi
fi

# Verification de l'absence de fichiers/dossiers non prévus dans .sh-toolbox
nb=$(ls -A ".sh-toolbox" | wc -l)
if [ "$nb" -ne 1 ]; then
	echo "Erreur : le dossier .sh-toolbox contient des fichiers ou dossiers non prévus"
	exit 2
fi
exit 0