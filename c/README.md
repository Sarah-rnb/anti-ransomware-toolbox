# Ensemble de programmes C pour chiffrer,dechiffrer et analyser des donnees avec vigenere et Base64.

## A retenir:
Tout les fichiers et la cle chiffrements doivent etre encodes en base64 avant chiffrement/dechiffrement via la commande:
base64 fichier_a_encoder > fichier_en_64
La cle est verifiee pour sassurer qu'elle ne contient que des caracteres valide de la table64
Un Makefile est fourni pour simplifier la compilation des trois programmes

##Contenu:
Ce projet contient exactement trois programmes en C permettant de chiffrer, dechiffrer et et retrouver la clé utilisee dans un chiffrement de type Vigenere applique sur des donnees encodees en Base64.

###cipher.c
programme de chiffrement ,prend en entree une cle de chiffrement et un  fichier clair encodees en Base64 et produit un fichier chiffre

####exemple d'execution : cle utilisee : CleSAE2025
make
cat fich_64.txt
Q2VjaSBlc3QgdW4gZXhlbXBsZSBkZSBmaWNoaWVyLCBhdSBmb3JtYXQgdGV4dGUuCg==
./cipher Q2xlU0FFMjAyNQ== fich_64.txt
cat fich_64.txt
gsGIuGGqoaQSqmIWK81ZgcNPZEO0pIyLuKStm5VkYSRXO3Vag8VQYJdwt8Gdx6ZzOD==
base64 chiffre.txt > chiffre_64.txt
cat chiffre_64.txt
gsGIuGGqoaQSqmIWK81ZgcNPZEO0pIyLuKStm5VkYSRXO3Vag8VQYJdwt8Gdx6ZzOA==
cat fich_64.txt
gsGIuGGqoaQSqmIWK81ZgcNPZEO0pIyLuKStm5VkYSRXO3Vag8VQYJdwt8Gdx6ZzOD==

###decipher.c
programme de dechiffrement ,prend en parametre une cle de dchiffrement et un fichier chiffre encodees en Base64 et produit le fichier dechiffre(clair)

####exemple d'execution :
cat chiffre_64.txt
gsGIuGGqoaQSqmIWK81ZgcNPZEO0pIyLuKStm5VkYSRXO3Vag8VQYJdwt8Gdx6ZzOA==
./decipher Q2xlU0FFMjAyNQ== chiffre_64.txt
 cat chiffre_64.txt
Q2VjaSBlc3QgdW4gZXhlbXBsZSBkZSBmaWNoaWVyLCBhdSBmb3JtYXQgdGV4dGUuCd==
base64 -d -w 0 chiffre_64.txt
Ceci est un exemple de fichier, au format texte.

###findkey.c
programme de recherche de la cle ,prend en parametre un fichier clair et son equivalent chiffre pour retrouver la cle utilisee

####exemple d'execution :
 base64 fich.txt > fich_64.txt
 base64 chiffre.txt > chiffre_64.txt
 ./findkey fich_64.txt chiffre_64.txt
 cat chiffre_64.txt
gsGIuGGqoaQSqmIWK81ZgcNPZEO0pIyLuKStm5VkYSRXO3Vag8VQYJdwt8Gdx6ZzOD==
./findkey fich_64.txt chiffre_64.txt
Q2xlU0FFMjAyNQ
14

###Makefile
automatisation de la compilation

avant toute utilisation veuillez compiler les programmes avec la commande : make
pour compilet un seul programme tapez: make nom_prog
pour nettoyer les executable tapez : make clean 
