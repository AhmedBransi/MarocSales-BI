USE MarocSalesDW;
GO
-- KPI globaux
SELECT SUM(MontantVente) CA,SUM(MontantVente-CoutTotal) Benefice,100.0*SUM(MontantVente-CoutTotal)/NULLIF(SUM(MontantVente),0) Marge,SUM(Quantite) Quantite,COUNT(DISTINCT CommandeID) Commandes,SUM(MontantVente)/NULLIF(COUNT(DISTINCT CommandeID),0) Panier,COUNT(DISTINCT ClientID) Clients FROM FactVentes;

-- CA mensuel
SELECT Annee,Mois,SUM(MontantVente) CA FROM FactVentes f JOIN DimTemps d ON f.DateID=d.DateID GROUP BY Annee,Mois ORDER BY Annee,Mois;

-- Croissance mensuelle
WITH m AS (SELECT Annee,Mois,SUM(MontantVente) CA FROM FactVentes f JOIN DimTemps d ON f.DateID=d.DateID GROUP BY Annee,Mois), p AS (SELECT *,LAG(CA) OVER(ORDER BY Annee,Mois) Prec FROM m) SELECT *,100.0*(CA-Prec)/NULLIF(Prec,0) Croissance FROM p ORDER BY Annee,Mois;

-- Categorie
SELECT Categorie,SUM(MontantVente) CA,SUM(MontantVente-CoutTotal) Benefice, SUM(Quantite) Quantite FROM FactVentes f JOIN DimProduit d ON f.ProduitID=d.ProduitID GROUP BY Categorie ORDER BY CA DESC;

-- Produit
SELECT Produit,SUM(MontantVente) CA,SUM(MontantVente-CoutTotal) Benefice, SUM(Quantite) Quantite FROM FactVentes f JOIN DimProduit d ON f.ProduitID=d.ProduitID GROUP BY Produit ORDER BY CA DESC;

-- Region
SELECT Region,SUM(MontantVente) CA,SUM(MontantVente-CoutTotal) Benefice, SUM(Quantite) Quantite FROM FactVentes f JOIN DimMagasin d ON f.MagasinID=d.MagasinID GROUP BY Region ORDER BY CA DESC;

-- Ville
SELECT Ville,SUM(MontantVente) CA,SUM(MontantVente-CoutTotal) Benefice, SUM(Quantite) Quantite FROM FactVentes f JOIN DimMagasin d ON f.MagasinID=d.MagasinID GROUP BY Ville ORDER BY CA DESC;

-- Segment
SELECT Segment,SUM(MontantVente) CA,SUM(MontantVente-CoutTotal) Benefice, SUM(Quantite) Quantite FROM FactVentes f JOIN DimClient d ON f.ClientID=d.ClientID GROUP BY Segment ORDER BY CA DESC;

-- Canal
SELECT Canal,SUM(MontantVente) CA,SUM(MontantVente-CoutTotal) Benefice, SUM(Quantite) Quantite FROM FactVentes f JOIN DimCanal d ON f.CanalID=d.CanalID GROUP BY Canal ORDER BY CA DESC;

-- Client
SELECT Client,SUM(MontantVente) CA,SUM(MontantVente-CoutTotal) Benefice, SUM(Quantite) Quantite FROM FactVentes f JOIN DimClient d ON f.ClientID=d.ClientID GROUP BY Client ORDER BY CA DESC;

-- Annee
SELECT Annee,SUM(MontantVente) CA,SUM(MontantVente-CoutTotal) Benefice, SUM(Quantite) Quantite FROM FactVentes f JOIN DimTemps d ON f.DateID=d.DateID GROUP BY Annee ORDER BY CA DESC;

-- Trimestre
SELECT Trimestre,SUM(MontantVente) CA,SUM(MontantVente-CoutTotal) Benefice, SUM(Quantite) Quantite FROM FactVentes f JOIN DimTemps d ON f.DateID=d.DateID GROUP BY Trimestre ORDER BY CA DESC;

-- Top 5 produits
SELECT TOP 5 Produit,SUM(MontantVente) CA FROM FactVentes f JOIN DimProduit d ON f.ProduitID=d.ProduitID GROUP BY Produit ORDER BY CA DESC;

-- Commandes par canal
SELECT Canal,COUNT(DISTINCT CommandeID) Commandes FROM FactVentes f JOIN DimCanal d ON f.CanalID=d.CanalID GROUP BY Canal;

-- Controle lignes
SELECT COUNT(*) Lignes,COUNT(DISTINCT LigneID) LignesUniques FROM FactVentes;