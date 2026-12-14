#include<stdio.h>
#include <stdlib.h>
#include <string.h>

//on stock les caracteres de notre base dans un tableau de char
char table64[] = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";

//fonction qui prend un caractere et retourne sa position dans base64
int position64(char c, char* table64){ //on va declarer a chaque proto un pointeur vers la chaine a chiffrer
	for(int i = 0; i<64; i++){
		if(table64[i] == c){
			return i;
		}
	}
	return -1; //caractere inexistant en base64
}

//chiffrer car par car jusqua la fin du fichier , return car chiffre
char vigenere_chiffrement2(char c, char k, char* table64){
	int position_c = position64(c, table64);
	int position_k = position64(k, table64);

 //verifier que les caracteres existent en 64
            if (position_c == -1 || position_k == -1) {
                return '\0';//caractrere special pour signaler cette erruer
                }

	return table64[(position_c + position_k) % 64];
}
int cle_est_valide(char* cle, char* table64){
        int i = 0;
         while(cle[i] != '\0' && cle[i] != '='){
                 if (position64(cle[i], table64) == -1) return 0; // caractère non Base64
                 i++;
         }
         return 1;
}


int main(int argc, char* argv[]){
	 if(argc!= 3){
                printf("erreur:le programme prend 2 args en parametre");
                return 1;
        }

	char* cle = argv[1];
	char* file = argv[2];

	FILE* f = fopen(file,"rb");//lecture binaire pour tout type de fichiers
	if(f == NULL){
		fprintf(stderr,"Erreur, le fichier ne s'est pas ouvert !");
		return 1;
		}
	FILE* ftmp = fopen("temporary_file.txt","wb");//write binaire stocker temp les donnees chiff apres on va leur remplacer dans file original
	if(ftmp == NULL){
		fprintf(stderr,"Erreur, le fichier ne s'est pas ouvert !");
		return 1;
	}

//verifier si cle est valide
        if (!cle_est_valide(cle, table64)) {
        fprintf(stderr, "Erreur : la clé contient un caractère non Base64.\n");
        fclose(f);
        fclose(ftmp);
        return 1;
        }


 int indice = 0; //parcourir cle
 int len_cle = 0;//long sans =

//calculer longueur de cle 
 while(cle[indice] != '\0' && cle[indice] != '='){
 len_cle++;
 indice++;
 }

 indice = 0;// retour au debut pour chiffrer

int c; // pour stocker le caractère lu par fgetc
char caractere;// pour stocker le caractère chiffré

 while((c = fgetc(f)) != EOF){
		if((char)c == '='){
			fputc('=', ftmp);
			continue;
		}
		if(position64((char)c,table64) == -1){
			break;
		}
		caractere = vigenere_chiffrement2((char)c,(cle[indice]),table64);
		fputc(caractere, ftmp);
		indice = (indice + 1) % len_cle;
	}
	fclose(f);
	fclose(ftmp);
	//supprimer file
	if(remove(file) != 0){
		printf("Erreur, le fichier n'a pas été supprimer!");
		return 1;
	}
	//remplacer file par le ftemporaire
	if(rename("temporary_file.txt", file) != 0){
		printf("Erreur, le fichier n'a pas été renommé!");
		return 1;
	}
	return 0;
}
