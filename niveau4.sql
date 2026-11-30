-- 14. Adherents ayant actuellement plus d'un emprunt en cours
SELECT a.id_adherent, a.nom, a.prenom,
       COUNT(e.id_emprunt) AS emprunts_en_cours
FROM adherent a
JOIN emprunt e ON e.id_adherent = a.id_adherent
WHERE e.date_retour IS NULL
GROUP BY a.id_adherent, a.nom, a.prenom
HAVING COUNT(e.id_emprunt) > 1
ORDER BY emprunts_en_cours DESC, a.nom, a.prenom;

-- 15. Livres, exemplaires et emprunts par categorie
SELECT c.id_categorie, c.libelle,
       COUNT(DISTINCT l.id_livre) AS nombre_livres,
       COUNT(DISTINCT ex.id_exemplaire) AS nombre_exemplaires,
       COUNT(e.id_emprunt) AS nombre_emprunts
FROM categorie c
LEFT JOIN livre l ON l.id_categorie = c.id_categorie
LEFT JOIN exemplaire ex ON ex.id_livre = l.id_livre
LEFT JOIN emprunt e ON e.id_exemplaire = ex.id_exemplaire
GROUP BY c.id_categorie, c.libelle
ORDER BY c.id_categorie;
