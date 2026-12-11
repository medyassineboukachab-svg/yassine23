#!/bin/bash
# Jeu : deviner le nombre de fichiers dans le répertoire actuel

# Fonction : retourne le nombre de fichiers (hors dossiers et fichiers cachés)
compter_fichiers() {
  ls -p | grep -v / | wc -l
}

nombre=$(compter_fichiers)

echo "Bienvenue dans le jeu des devinettes !"
echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

reponse=""
while [[ "$reponse" != "$nombre" ]]
do
  read -p "Entrez votre estimation : " reponse

  if ! [[ "$reponse" =~ ^[0-9]+$ ]]
  then
    echo "Veuillez entrer un nombre entier positif."
    reponse=""
  elif [[ $reponse -lt $nombre ]]
  then
    echo "Trop bas ! Essayez encore."
  elif [[ $reponse -gt $nombre ]]
  then
    echo "Trop haut ! Essayez encore."
  fi
done

echo "Félicitations ! Il y a bien $nombre fichiers dans ce répertoire."
