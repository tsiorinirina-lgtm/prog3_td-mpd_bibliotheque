SELECT etat, code_barre, l.titre, c.libelle AS categorie FROM exemplaire e JOIN livre l ON e.id_livre=l.id_livre JOIN categorie c ON l.id_categorie=c.id_categorie WHERE etat='mauvais';

SELECT l.id_livre,cote,titre,annee_parution,langue,c.libelle AS categorie,(a.prenom ||' '|| a.nom) AS auteur FROM livre l JOIN categorie c ON l.id_categorie=c.id_categorie JOIN ecrire e ON l.id_livre=e.id_livre JOIN auteur a ON e.id_auteur=a.id_auteur WHERE (a.prenom ||' '|| a.nom) = 'Albert Camus';

SELECT date_emprunt, l.titre, date_retour, (a.nom ||' '||a.prenom) AS adherent FROM emprunt e JOIN adherent a ON e.id_adherent=aid_adherent JOIN exemplaire ex ON e.id_exemplaire=ex.id_exemplaire JOIN livre l ON ex.id_livre=l.id_livre WHERE (a.prenom ||' '||a.nom)='Lova Rasoanaivo' ORDER BY date_emprunt DESC;

SELECT f.id_adherent, (f.prenom||' '||f.nom) AS filleul, f.email, f.date_inscription, (p.prenom||' '||p.nom) AS parrain FROM adherent f JOIN adherent p ON f.id_parrain=p.id_adherent WHERE (p.prenom||' '||p.nom)='Andrianina Rakotomalala';

SELECT l.id_livre,l.cote,l.titre,l.annee_parution,l.langue FROM livre l LEFT JOIN exemplaire ex ON ex.id_livre=l.id_livre LEFT JOIN emprunt e ON e.id_exemplaire=ex.id_exemplaire WHERE ex.id_exemplaire IS NULL OR e.id_emprunt IS NULL;