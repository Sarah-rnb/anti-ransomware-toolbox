# Boîte à outils anti-rançongiciel (Bash et C)

Projet universitaire (SAE, Licence 3 Informatique, Université de Picardie Jules Verne).

**Contexte** : un client a subi une attaque par rançongiciel (ransomware) : ses fichiers ont été chiffrés. L'objectif est d'analyser les dégâts à partir des archives fournies, puis de retrouver la clé de chiffrement pour restaurer les fichiers, sans payer la rançon.

## Contenu

| Dossier | Description |
|---|---|
| [`bash/`](bash) | 5 scripts Bash (`tar`, `find`, `stat`) : initialisation d'un répertoire de travail, import d'archives, liste des archives, restauration du répertoire de travail, et analyse d'une archive (dernière connexion de l'administrateur dans les logs SSH, liste des fichiers modifiés après l'attaque) |
| [`c/`](c) | 3 programmes en C : chiffrement (`cipher`), déchiffrement (`decipher`) et cryptanalyse / recherche de clé (`findkey`) du chiffre de Vigenère appliqué à des données encodées en base64. Compilation automatisée avec un `Makefile` |
| [`exemples/`](exemples) | Fichiers d'exemple chiffrés et déchiffrés |

## Compétences mises en œuvre

Scripts Bash · analyse de logs SSH · manipulation d'archives (`tar`) · programmation en C · cryptographie (chiffre de Vigenère, base64) · Makefile · Linux

## Utilisation rapide

```bash
# Partie Bash
cd bash
bash init-toolbox.sh
bash import-archive.sh mon_archive.tar.gz
bash check-archive.sh

# Partie C
cd ../c
make
./findkey fichier_clair_64.txt fichier_chiffre_64.txt
```

Le détail de chaque script et programme est dans les fichiers `README.md` de `bash/` et `c/`.

> Les archives de données du client fournies pour le sujet ne sont pas incluses dans ce dépôt.
