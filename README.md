Voici une proposition de fichier `README.md` structurée et professionnelle pour votre projet GitHub, basée sur les documents fournis.

---

# Commande Articulaire d'un Robot Manipulateur RP

Ce projet porte sur l'étude et la mise en œuvre de diverses stratégies de commande pour l'asservissement en position d'un robot manipulateur élémentaire à deux degrés de liberté de type **RP** (Rotoïde-Prismatique).

## 📌 Présentation du Projet

L'objectif principal est d'asservir les variables articulaires $q_1(t)$ (rotation) et $q_2(t)$ (translation) du robot pour qu'elles suivent des profils de consigne prédéfinis. Le projet explore l'impact des paramètres physiques (comme le rapport de réduction des moteurs) et compare des approches de commande linéaires et non linéaires.

## 🤖 Caractéristiques du Robot

Le robot est constitué de :

* 
**Liaison L1 (Rotoïde) :** Pivotant autour de l'axe vertical $z_0$, paramétrée par l'angle $q_1$.


* 
**Liaison L2 (Prismatique) :** Portée par le corps C1, paramétrée par la distance $q_2$ ($O_0O_3$).


* 
**Masse :** $m = 15$ kg localisée à l'extrémité (point $O_3$).


* 
**Modèle Dynamique :** Inclut les effets d'inertie, les forces de Coriolis, les efforts centrifuges et la gravitation.



## 🛠 Stratégies de Contrôle Implémentées

Le projet compare plusieurs lois de commande simulées sous **MATLAB/Simulink** :

1. 
**Commande PD (Proportionnelle Dérivée) :** Synthétisée à partir d'une approximation linéaire pour différents rapports de réduction ($r \in \{1/200, 1/30, 1\}$).


2. 
**Commande PID :** Utilisée pour améliorer la précision statique en présence de perturbations (comme la gravitation).


3. 
**Commande par Anticipation (Feedforward) :** Ajout d'un terme basé sur le modèle dynamique pour améliorer le suivi de trajectoire.


4. 
**Commande Non Linéaire par Découplage :** Utilisation d'une boucle interne linéarisante pour transformer le système en deux double-intégrateurs indépendants, complétée par un rebouclage externe PD.



## 📂 Structure du Dépôt

* 
`BE.pdf` : Énoncé complet et spécifications techniques du projet.


* `*.slxc` : Fichiers de cache Simulink pour les différents modèles de contrôle (PD, PID, Feedforward, Feedback).
* 
`sf_modele_dyn_inverse_RP.m` : Implémentation du modèle dynamique inverse du robot.


* 
`sf_retour_linearisant_*.m` : S-functions MATLAB pour la commande par découplage non linéaire.


* 
`sf_loi_avant_RP.m` : S-function pour la commande avec terme d'anticipation.



## 🚀 Utilisation

1. Ouvrir MATLAB et ajouter le dossier au chemin d'accès.
2. Lancer Simulink et ouvrir les modèles `.slx` (ou utiliser la bibliothèque `lib_robotRP`).


3. Exécuter les scripts de S-functions pour initialiser les paramètres du modèle dynamique.

---

*Projet réalisé dans le cadre des Travaux Pratiques 2ASRI - Université Toulouse III Paul Sabatier (UPSSITECH)*.
