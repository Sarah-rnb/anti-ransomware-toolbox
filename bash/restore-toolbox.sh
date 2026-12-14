#!/bin/bash

dir=".sh-toolbox"

arch="$dir/archives"

# a)
if [ ! -d ".sh-toolbox" ]; then
	echo "Erreur : dossier .sh-toolbox manquant"
	read -p "Voulez-vous créer le dossier .sh-toolbox ? (y/n) : " rep
	if [ "$rep" = "y" ]; then
		mkdir ".sh-toolbox"
		if [ $? -eq 0 ]; then
			echo "Dossier créé"
		else
			echo "Erreur : Impossible de créer le dossier"
			echo "Restauration annulée"
			exit 1
		fi
	else
		# On ne peut pas continuer sans un dossier .sh-toolbox
		echo "Restauration inerrompue"
		exit 1
	fi
fi

# b)
if [[ ! -f ".sh-toolbox/archives" || $(cat ".sh-toolbox/archives" | wc -l) -eq 0 ]]; then	echo "Erreur : fichier .sh-toolbox/archives manquant"
	read -p "Voulez-vous créer le fichier .sh-toolbox/archives avec la valeur 0 ? (y/n) : " rep
	if [ "$rep" = "y" ]; then
		echo 0 > ".sh-toolbox/archives"
		if [ $? -eq 0 ]; then
			echo "Fichier créé"
		else
			echo "Erreur : Impossible de créer le dossier"
			echo "Restauration inerrompue"
			exit 1
		fi
	else
		# On ne peut pas continuer sans un fichier archives
		echo "Restauration inerrompue"
		exit 1
	fi
fi

# c)
for f in "$dir"/*.tar.gz; do
	base=$(basename "$f")
	i=0
	ok=0
	while read ligne; do
		i=$((i+1))
		if [ "$i" -eq 1 ];then
			continue
		fi
		if [ -z "$ligne" ];then
			continue
		fi
		nom=$(echo "$ligne" | cut -d ":" -f1)
		if [[ "$base" == "$nom" ]]; then
			ok=1
		fi
	done < "$arch"
	if [ $ok -ne 1 ]; then
		echo "Le dossier .sh-toolbox contient le fichier $base non présent dans le fichier archives. "
		read -p "Voulez-vous ajotuer la ligne dans archives ? (y/n) : " rep
		if [ "$rep" = "y" ]; then
			# Ajouter la ligne
			echo "$base:$(date +"%Y%m%d-%H%M%S"):" >> $arch || {
				echo "Erreur lors de la mise à jour du fichier archives"
				exit 2
			}
		fi
		
	fi
done


# d)
i=0
echo -n "" > tmp
while read ligne; do
	i=$((i+1))
	if [ "$i" -eq 1 ];then
		continue
	fi
	if [ -z "$ligne" ];then
		continue
	fi
	nom=$(echo "$ligne" | cut -d ":" -f1)
	date=$(echo "$ligne" | cut -d ":" -f2)
	cle=$(echo "$ligne" | cut -d ":" -f3)
	if [ ! -f "$dir/$nom" ]; then 
		echo "L'archive $nom est listée mais n'est pas présente dans .sh-toolbox"
		read -p "Voulez-vous supprimer ce fichier de la liste ? (y/n) : " rep < /dev/tty # Comme l'entrée standard est utilisée pour parcourir le fichier, on force à récupérer l'entrée utilisateur en utilisant /dev/tty
		if [ "$rep" != "y" ]; then
			echo "$ligne" >> tmp # Si l'utilisateur ne veut pas la supprimer, on ajoute la ligne à tmp
		fi # Et du coup si l'utilisateur veut la supprimer, on ne fait rien, on n'ajoute pas la ligne à tmp
	else
		echo "$ligne" >> tmp # Si pas de problème, on ajoute la ligne à tmp
	fi

done < $arch
mv tmp $arch


# Incrémenter le compteur
reste="$(cat .sh-toolbox/archives)"
echo $(wc -l < .sh-toolbox/archives) > $arch
echo "$reste" >> $arch

echo "Restauration terminée"
exit 0
