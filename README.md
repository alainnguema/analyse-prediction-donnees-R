# Analyse et prédiction de données

Ce projet contient des scripts R illustrant différentes méthodes d’**analyse de données** et de **visualisation multivariée**.  
Il peut servir de base pour des projets d’**aide à la décision**, de **segmentation de clientèle** ou de **suivi d’indicateurs** dans un contexte d’entreprise.

## Objectifs

- Explorer un jeu de données (ici : données d’étudiants, naissances, etc.).
- Produire des visualisations adaptées à l’analyse en entreprise :
  - Diagrammes en bâtons (simples, empilés, groupés)
  - Diagrammes en mosaïque
  - Histogrammes juxtaposés
  - Diagrammes en boîtes (boxplots)
  - Nuages de points (scatterplots)
  - Séries temporelles

## Structure du projet

- `Etudiants.R` : script principal avec plusieurs exemples graphiques en R.
- Fichiers de données (par ex. `QuestionnaireNEW.csv`, `naissances.txt`, etc.) utilisés pour illustrer les analyses.

## Prérequis

- **R** (version récente, ≥ 4.0 recommandé)
- Un IDE comme **RStudio** (recommandé)
- Les packages R de base suffisent pour la majorité des exemples (`graphics`, `stats`).

## Utilisation

1. Cloner le dépôt :

  
   git clone https://github.com/alainnguema/analyse-prediction-donnees-R.
   cd analyse-prediction-donnees-entreprises-R
   2. Ouvrir le projet dans R ou RStudio.

3. S’assurer que les fichiers de données (`QuestionnaireNEW.csv`, `naissances.txt`, etc.) se trouvent dans le **même dossier** que les scripts R, ou adapter les chemins dans les fonctions `read.csv` / `read.table`.

4. Exécuter les scripts R (par exemple `Etudiants.R`) pour générer les différentes visualisations.

## Adaptation pour une entreprise

Vous pouvez adapter ce projet pour vos propres données :

- Remplacer les fichiers CSV / TXT par vos données internes (ventes, clients, production, RH, etc.).
- Modifier les noms de variables et les étiquettes des graphiques.
- Ajouter des indicateurs métiers (KPI) et des modèles prédictifs (régressions, classifications, etc.).

## Licence

