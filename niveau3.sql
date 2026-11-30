-- 9. Auteurs ayant ecrit ou co-ecrit au moins deux livres
SELECT a.id_auteur, a.nom, a.prenom, COUNT(DISTINCT e.id_livre) AS nombre_livres
FROM auteur a
JOIN ecrire e ON e.id_auteur = a.id_auteur
GROUP BY a.id_auteur, a.nom, a.prenom
HAVING COUNT(DISTINCT e.id_livre) >= 2
ORDER BY nombre_livres DESC, a.nom, a.prenom;

-- 10. Les cinq livres les plus empruntes, tous exemplaires confondus
SELECT l.id_livre, l.titre, COUNT(e.id_emprunt) AS nombre_emprunts
FROM livre l
JOIN exemplaire ex ON ex.id_livre = l.id_livre
JOIN emprunt e ON e.id_exemplaire = ex.id_exemplaire
GROUP BY l.id_livre, l.titre
ORDER BY nombre_emprunts DESC, l.titre
LIMIT 5;

-- 11. Nombre d'emprunts rendus en retard par adherent
SELECT a.id_adherent, a.nom, a.prenom,
       COUNT(*) FILTER (
           WHERE e.date_retour > e.date_retour_prevue
       ) AS emprunts_en_retard
FROM adherent a
JOIN emprunt e ON e.id_adherent = a.id_adherent
GROUP BY a.id_adherent, a.nom, a.prenom
ORDER BY emprunts_en_retard DESC, a.nom, a.prenom;

-- 12. Nombre de filleuls par parrain
SELECT p.id_adherent AS id_parrain, p.nom, p.prenom,
       COUNT(f.id_adherent) AS nombre_filleuls
FROM adherent p
JOIN adherent f ON f.id_parrain = p.id_adherent
GROUP BY p.id_adherent, p.nom, p.prenom
ORDER BY nombre_filleuls DESC, p.nom, p.prenom;

-- 13. Duree moyenne des emprunts rendus par categorie, en jours
SELECT c.id_categorie, c.libelle,
       ROUND(AVG(e.date_retour - e.date_emprunt)::numeric, 1) AS duree_moyenne_jours
FROM categorie c
JOIN livre l ON l.id_categorie = c.id_categorie
JOIN exemplaire ex ON ex.id_livre = l.id_livre
JOIN emprunt e ON e.id_exemplaire = ex.id_exemplaire
WHERE e.date_retour IS NOT NULL
GROUP BY c.id_categorie, c.libelle
ORDER BY c.libelle;
