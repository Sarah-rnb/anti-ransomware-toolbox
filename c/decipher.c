#include <stdio.h>
#include <stdlib.h>
#include <string.h>

char table64[]="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";


int position64(char c, char* table64){
	for(int i = 0; i<64; i++){
		if(table64[i] == c){
			return i;
		}
	}
	return -1;
}

char vigenere_dechiffrement2(char c, char k, char* table64){
	int position_c = position64(c, table64);
	int position_k = position64(k, table64);

	//verifier que les caracteres existent en 64
	    if (position_c == -1 || position_k == -1) {
		return '\0';//caractrere special pour signaler cette erruer
		}
	return table64[(position_c - position_k + 64) % 64];
}

int cle_est_valide(char* cle, char* table64){
	int i = 0;
	 while(cle[i] != '\0' && cle[i] != '='){
		 if (position64(cle[i], table64) == -1) return 0; // caractère non Base64
		 i++;
	 }
	 return 1;
}


int main(int argc,char*argv[]){
	if(argc!= 3){
		printf("erreur:le programme prend 2 args en parametre");
		return 1;
	}
char* cle = argv[1];
char* file = argv[2];

FILE* f = fopen(file,"rb");//ouverture fichier chiffre
	if(f == NULL){
		fprintf(stderr, "impossible douvrir le fichier dentree.\n");
		return 1;
		}
	FILE* ftmp = fopen("temporary_file.txt","wb");//file temp pour texte a chiffrer
	if(ftmp == NULL){
		fprintf(stderr, "Erreur : impossible d'ouvrir le fichier temporaire.\n");
		fclose(f);//sinon deux fichiers a la fois seront ouberts
		return 1;
	}

       //verifier si cle est valide
 	if (!cle_est_valide(cle, table64)) {
 	fprintf(stderr, "Erreur : la clé contient un caractère non Base64.\n");
	fclose(f);
	fclose(ftmp);
	return 1;
	}
	 //calculer longueure de cle sans =
	int indice = 0;
	int len_cle = 0;
	while(cle[indice] != '\0' && cle[indice] != '='){
		len_cle++;
		indice++;
	}
	indice = 0;

	 //traitement carac par carac (dechiffrement)
	char caractere;
	int c;

	while((c = fgetc(f)) != EOF){
		if((char)c == '='){
			fputc('=', ftmp);
			continue;
		}
		if(position64((char)c,table64) == -1){
			break;
		}
		//dechiffrer un caractere base64 avec la cle
		caractere = vigenere_dechiffrement2((char)c,(cle[indice]),table64);
		fputc(caractere, ftmp);//ecrire caraxctere dechiffre
		indice = (indice + 1) % len_cle;//avancer vers prchain caractere dans la cle
	}
	fclose(f);
	fclose(ftmp);
	//remplacer lancien fichier par le nouveau
	if(remove(file) != 0){
		fprintf(stderr, "Erreur : impossible de supprimer l'ancien fichier.\n");
		return 1;
	}
	if(rename("temporary_file.txt", file) != 0){
		 fprintf(stderr, "Erreur : impossible de renommer le fichier temporaire.\n");
		return 1;
	}
	return 0;


}
