# 📊 MarocSales-BI

## 📌 Présentation du projet

MarocSales-BI est un projet de Business Intelligence permettant d'analyser les performances commerciales à travers un processus ETL, un Data Warehouse et un tableau de bord interactif Power BI.

## 🎯 Objectifs

- Extraire, nettoyer et transformer les données commerciales.
- Construire un Data Warehouse sous SQL Server.
- Analyser les ventes et la rentabilité.
- Créer des indicateurs de performance (KPI).
- Faciliter la prise de décision.

## 🛠️ Technologies utilisées

- Python
- SQL Server
- SQL Server Management Studio (SSMS)
- Power BI Desktop
- DAX
- CSV
- Git & GitHub

## 🏗️ Architecture du projet

```text
Sources CSV
     |
     v
ETL Python
     |
     v
Données nettoyées
     |
     v
Data Warehouse - SQL Server
     |
     v
Power BI - Dashboard
```

## 📂 Structure du repository

| Dossier | Description |
|---------|-------------|
| ETL | Extraction, transformation et nettoyage |
| Sources | Données sources CSV |
| SQL | Création, chargement et analyse du Data Warehouse |
| PowerBI | Dashboard, mesures DAX et données transformées |
| Screenshots | Captures d'écran du projet |

## 📈 Indicateurs de performance

- Chiffre d'affaires
- Bénéfice
- Marge bénéficiaire (%)
- Quantité vendue
- Nombre de commandes
- Panier moyen
- Nombre de clients
- Croissance mensuelle des ventes

## 🗃️ Modélisation des données

Le Data Warehouse repose sur un schéma en étoile :

### Table de faits

- FactVentes

### Tables de dimensions

- DimProduit
- DimClient
- DimMagasin
- DimCanal
- DimTemps

## ⚙️ Exécution du projet

1. Cloner le repository.
2. Exécuter le script ETL :

```bash
python ETL/etl.py
```

3. Exécuter les scripts SQL dans l'ordre :

- SQL/01_schema.sql
- SQL/02_chargement.sql
- SQL/03_analyses.sql

4. Ouvrir le fichier MarocSales.pbix avec Power BI Desktop.
5. Configurer les connexions aux données si nécessaire.

## 📊 Résultats

Le processus ETL permet de valider les données, de détecter les anomalies et de générer les tables nécessaires à l'analyse décisionnelle.

Le dashboard Power BI permet de suivre les performances commerciales par produit, magasin, canal et période.

## 📸 Captures d'écran

Les captures d'écran du projet sont disponibles dans le dossier [Screenshots](Screenshots/).

## 📚 Documentation

- [Compte rendu du projet](Compte_rendu_MarocSales.docx)
- [Présentation PowerPoint](Presentation_MarocSales.pptx)

## 👨‍💻 Auteur

**Ahmed EL-BRANSI**

- Université Ibn Tofail
- Filière GLCC
- Projet académique Business Intelligence
- GitHub : [AhmedBransi](https://github.com/AhmedBransi)
