SELECT * FROM livre WHERE id_categorie = 3 AND annee_parution > 2000 ORDER BY annee_parution ASC;
SELECT * FROM adherent WHERE email ILIKE 'm%';
SELECT * FROM emprunt WHERE date_emprunt BETWEEN '2026-10-01' AND '2026-10-31' ORDER BY date_emprunt;