-- =====================================================
-- PROJET : Analyse des ventes d'une entreprise de distribution
-- Auteur : Bogne Zidane Junior
-- Objectif : Identifier les principaux contributeurs au chiffre d'affaires
-- =====================================================


-- =====================================================
-- 1. CHIFFRE D'AFFAIRES TOTAL
-- =====================================================

SELECT
    SUM(montant) AS CA_total
FROM commandes;


-- =====================================================
-- 2. CHIFFRE D'AFFAIRES PAR CLIENT
-- =====================================================

SELECT
    c.nom AS client,
    c.ville,
    c.segment,
    SUM(co.montant) AS CA,
    COUNT(co.id_commande) AS nombre_commandes,
    AVG(co.montant) AS panier_moyen
FROM clients c
JOIN commandes co
    ON c.id_client = co.id_client
GROUP BY
    c.nom,
    c.ville,
    c.segment
ORDER BY CA DESC;


-- =====================================================
-- 3. TOP 3 DES CLIENTS PAR CHIFFRE D'AFFAIRES
-- =====================================================

SELECT
    c.nom AS client,
    SUM(co.montant) AS CA
FROM clients c
JOIN commandes co
    ON c.id_client = co.id_client
GROUP BY c.nom
ORDER BY CA DESC
LIMIT 3;


-- =====================================================
-- 4. CHIFFRE D'AFFAIRES PAR VILLE
-- =====================================================

SELECT
    c.ville,
    SUM(co.montant) AS CA
FROM clients c
JOIN commandes co
    ON c.id_client = co.id_client
GROUP BY c.ville
ORDER BY CA DESC;


-- =====================================================
-- 5. NOMBRE DE CLIENTS PAR VILLE
-- =====================================================

SELECT
    ville,
    COUNT(DISTINCT id_client) AS nombre_clients
FROM clients
GROUP BY ville
ORDER BY nombre_clients DESC;


-- =====================================================
-- 6. CA MOYEN PAR CLIENT DANS CHAQUE VILLE
-- =====================================================

SELECT
    c.ville,
    COUNT(DISTINCT c.id_client) AS nombre_clients,
    SUM(co.montant) AS CA,
    SUM(co.montant) / COUNT(DISTINCT c.id_client) AS CA_moyen_par_client
FROM clients c
JOIN commandes co
    ON c.id_client = co.id_client
GROUP BY c.ville
ORDER BY CA DESC;


-- =====================================================
-- 7. CLIENTS AYANT PLUS DE 2 COMMANDES
-- =====================================================

SELECT
    c.nom AS client,
    COUNT(co.id_commande) AS nombre_commandes,
    SUM(co.montant) AS CA
FROM clients c
JOIN commandes co
    ON c.id_client = co.id_client
GROUP BY c.nom
HAVING COUNT(co.id_commande) > 2
ORDER BY nombre_commandes DESC;


-- =====================================================
-- 8. EVOLUTION MENSUELLE DU CHIFFRE D'AFFAIRES
-- Compatible PostgreSQL
-- =====================================================

SELECT
    EXTRACT(MONTH FROM date_commande) AS mois,
    SUM(montant) AS CA
FROM commandes
GROUP BY EXTRACT(MONTH FROM date_commande)
ORDER BY mois;