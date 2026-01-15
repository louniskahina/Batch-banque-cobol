# BATCH-BANQUE – Mini projet COBOL

## Description

**BATCH-BANQUE** est un programme COBOL de type batch qui simule le traitement de mouvements bancaires à partir d’un fichier texte.
Il lit des opérations de **débit** et de **crédit**, calcule les totaux, gère les erreurs de saisie et affiche un récapitulatif en fin de traitement.

---

## Fonctionnalités

* Lecture d’un fichier d’entrée contenant des mouvements bancaires
* Validation des données (type d’opération et montant)
* Calcul des totaux :

  * Total des débits
  * Total des crédits
  * Solde final
* Gestion des erreurs :

  * Écriture des lignes invalides dans un fichier d’erreurs
* Comptage :

  * Nombre de lignes lues
  * Nombre d’erreurs détectées (qu'on peut afficher en ajoutant ces deux lignes dans la section END-PROGRAM :
    DISPLAY "Nombre de lignes lues    = " WS-COUNT-READ
    DISPLAY "Nombre d’erreurs détectées = " WS-COUNT-ERROR )
    

---

## Fichiers utilisés

### Fichier d’entrée : `mouvements.txt`

### Fichier de sortie erreurs : `erreurs.txt`

* Contient les lignes du fichier d’entrée non valides
* Chaque ligne erronée est écrite telle quelle

---

## Logique du programme

1. Ouverture des fichiers d’entrée et de sortie
2. Lecture séquentielle du fichier `mouvements.txt`
3. Pour chaque ligne :

   * Vérification du type (`D` ou `C`)
   * Vérification que le montant est numérique
   * Ajout du montant au total correspondant
   * Sinon, écriture dans le fichier `erreurs.txt`
4. Fermeture des fichiers
5. Calcul et affichage du solde final

---

## Technologies utilisées

* Langage : **COBOL**
* Compilateur : **GnuCOBOL (cobc)**
* Traitement : **Batch**
* Organisation des fichiers : **Line Sequential**

---

## Compilation et exécution

```bash
cobc -x BATCH-BANQUE.cbl
./BATCH-BANQUE
```

Les fichiers `mouvements.txt` et `erreurs.txt` doivent se trouver dans le même répertoire que l’exécutable.

---

## Auteur

* **Kahina Lounis**
* Date : 15 janvier 2026

---
