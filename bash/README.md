# Ensemble de scripts bash pour identifier les dégâts d'une attaque

## Le script init-toolbox.sh (exécution nécessaire avant toute autre chose)
Son utilisation permet d'initialiser le répertoire de travail. Cette étape est à effectuer avant d'utiliser les autres scripts  
Il n'attend aucun argument, il n'admet aucune option  
Exemple d'exécution :  
-> bash init-toolbox.sh  
Le dossier .sh-toolbox est créé avec succes  
Le fichier .sh-toolbox/archives a été créé avec succes  

## Le script import-archive.sh
Son utilisation permet d'ajouter une archive à traiter par les scripts  
Il attend en argument un ou plusieurs chemin(s) de fichier(s) archive à ajouter  
L'option -f, spécifiée avant tout autre argument, permet de forcer le remplacement d'une archive si elle existe déjà sans demander de confirmation à l'utilisateur  
Exemple d'exécution :  
-> bash import-archive.sh client1-20250901-1503.tar.gz  
Archive client1-20250901-1503.tar.gz ajoutée avec succès  

## Le script ls-toolbox.sh
Son utilisation permet de lister les fichiers archive que les scripts ont à traiter  
Il n'attend aucun argument, il n'admet aucune option  
Exemple d'exécution :  
-> bash ls-toolbox.sh  
client1-20250901-1503.tar.gz  |  20251205-142405  | clé inconnue  

## Le script restore-toolbox.sh
Son utilisation permet de réparer un répertoire de travail non conforme. Chaque réparation nécessite une confirmation de l'utilisateur  
Il n'attend aucun argument, il n'admet aucune option  
Exemple d'exécution :  
*le fichier client1-20250901-1503.tar.gz a été retiré de archives*  
-> bash restore-toolbox.sh  
Le dossier .sh-toolbox contient le fichier client1-20250901-1503.tar.gz non présent dans le fichier archives.  
Voulez-vous ajotuer la ligne dans archives ? (y/n) : y  
Restauration terminée  


## Le fichier check-archive.sh
Son utilisation permet d'identifier les fichiers impactés ou épargnés dans les archives fournies  
Il n'attend aucun argument, il n'admet aucune option, son utilisation est interactive  
Lors de son exécution, un choix de l'archive à traiter est proposé  
Le script affiche ensuite la liste des fichiers modifiés après la connexion, puis la liste des fichiers non modifiés qui portent le même nom et ont la même taille que chacun des fichiers modifiés et identifiés  
Exemple d'exécution :  
-> bash check-archive.sh  
Archives disponibles :  
1 client1-20250901-1503.tar.gz:20251205-142655:  
Merci d'entrer le numéro d'une archive : 1  
Dernière connexion de admin : Sep 03 16:43:14  
Fichiers modifiés :  
/tmp/tmp.fItB9vNzKe/data/9fe58b4882/data-31597.bin  
/tmp/tmp.fItB9vNzKe/data/9fe58b4882/data-2393.bin  
/tmp/tmp.fItB9vNzKe/data/9fe58b4882/data-16421.bin  
/tmp/tmp.fItB9vNzKe/data/9fe58b4882/data-23256.bin  
/tmp/tmp.fItB9vNzKe/data/9fe58b4882/data-13592.bin  
/tmp/tmp.fItB9vNzKe/data/9fe58b4882/data-5585.bin  
/tmp/tmp.fItB9vNzKe/data/9fe58b4882/data-20907.bin  
/tmp/tmp.fItB9vNzKe/data/9fe58b4882/data-31068.bin  
/tmp/tmp.fItB9vNzKe/data/9fe58b4882/data-13227.bin  
Fichiers identiques mais non modifies :
