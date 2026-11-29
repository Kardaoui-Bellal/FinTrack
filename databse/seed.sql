USE db_budget_personnel;
SET NAMES utf8mb4;


SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE alertes;
TRUNCATE TABLE transactions;
TRUNCATE TABLE budgets;
TRUNCATE TABLE categories;
TRUNCATE TABLE comptes;
TRUNCATE TABLE utilisateur;
SET FOREIGN_KEY_CHECKS = 1;

SET @m0 = DATE_SUB(CURDATE(), INTERVAL DAYOFMONTH(CURDATE()) - 1 DAY);
SET @m1 = DATE_SUB(@m0, INTERVAL 1 MONTH);
SET @m2 = DATE_SUB(@m0, INTERVAL 2 MONTH);


INSERT INTO utilisateur (id, nom, email, mot_de_passe_hash, `role`, actif, date_creation) VALUES
(1, 'Administrateur FinTrack', 'admin@fintrack.ma',   'admin123', 'ADMIN', 1, DATE_SUB(NOW(), INTERVAL 120 DAY)),
(2, 'Yassine Amrani',          'yassine@fintrack.ma', 'user123',  'USER',  1, DATE_SUB(NOW(), INTERVAL 90 DAY)),
(3, 'Salma Benali',            'salma@fintrack.ma',   'user123',  'USER',  1, DATE_SUB(NOW(), INTERVAL 60 DAY));


INSERT INTO comptes (id, nom, solde_initial, solde, devise, utilisateur_id) VALUES
(1, 'Compte Courant Admin',            8000.00,  8000.00,  'MAD', 1),
(2, 'Compte Courant CIH',              12000.00, 12000.00, 'MAD', 2),
(3, 'Livret Épargne Attijariwafa',     30000.00, 30000.00, 'MAD', 2),
(4, 'Espèces',                         2500.00,  2500.00,  'MAD', 2),
(5, 'Compte Euro',                     800.00,   800.00,   'EUR', 2),
(6, 'Compte Courant BMCE',             9000.00,  9000.00,  'MAD', 3),
(7, 'Livret Épargne Banque Populaire', 20000.00, 20000.00, 'MAD', 3),
(8, 'Espèces',                         2500.00,  2500.00,  'MAD', 3),
(9, 'Compte Dollar',                   500.00,   500.00,   'USD', 3);


INSERT INTO categories (id, nom, `type`, couleur, utilisateur_id) VALUES
-- Admin
(1,  'Alimentation',          'DEPENSE', '#f97316', 1),
(2,  'Transport',             'DEPENSE', '#3b82f6', 1),
(3,  'Logement & Factures',   'DEPENSE', '#ef4444', 1),
(4,  'Loisirs & Santé',       'DEPENSE', '#a855f7', 1),
(5,  'Salaire',               'REVENU',  '#10b981', 1),
-- Yassine
(11, 'Alimentation',          'DEPENSE', '#f97316', 2),
(12, 'Transport',             'DEPENSE', '#3b82f6', 2),
(13, 'Logement & Factures',   'DEPENSE', '#ef4444', 2),
(14, 'Loisirs & Santé',       'DEPENSE', '#a855f7', 2),
(15, 'Salaire',               'REVENU',  '#10b981', 2),
(16, 'Freelance',             'REVENU',  '#14b8a6', 2),
(17, 'Études',                'DEPENSE', '#eab308', 2),
(18, 'Abonnements',           'DEPENSE', '#ec4899', 2),
(19, 'Sport',                 'DEPENSE', '#22c55e', 2),
(20, 'Intérêts & Primes',     'REVENU',  '#06b6d4', 2),
-- Salma
(21, 'Alimentation',          'DEPENSE', '#f97316', 3),
(22, 'Transport',             'DEPENSE', '#3b82f6', 3),
(23, 'Logement & Factures',   'DEPENSE', '#ef4444', 3),
(24, 'Loisirs & Santé',       'DEPENSE', '#a855f7', 3),
(25, 'Salaire',               'REVENU',  '#10b981', 3),
(26, 'Vente en ligne',        'REVENU',  '#14b8a6', 3),
(27, 'Shopping',              'DEPENSE', '#f43f5e', 3),
(28, 'Voyages',               'DEPENSE', '#0ea5e9', 3),
(29, 'Cadeaux',               'DEPENSE', '#d946ef', 3),
(30, 'Intérêts & Remboursements', 'REVENU', '#84cc16', 3);


DROP TEMPORARY TABLE IF EXISTS seed_tx;
CREATE TEMPORARY TABLE seed_tx (
  m TINYINT, j TINYINT, t VARCHAR(10), montant DECIMAL(12,2),
  descr VARCHAR(255), src VARCHAR(100), modep VARCHAR(20),
  compte BIGINT, cat BIGINT
) DEFAULT CHARSET = utf8mb4;

INSERT INTO seed_tx (m, j, t, montant, descr, src, modep, compte, cat) VALUES
-- ---------- ADMIN ----------
(0,0,'REVENU',6500.00,'Salaire du mois','Direction FinTrack',NULL,1,5),
(0,1,'DEPENSE',1800.00,'Loyer appartement',NULL,'VIREMENT',1,3),
(0,3,'DEPENSE',340.00,'Courses Marjane',NULL,'CARTE',1,1),
(0,5,'DEPENSE',90.00,'Carburant',NULL,'ESPECES',1,2),
(0,10,'DEPENSE',180.00,'Marché et primeur',NULL,'ESPECES',1,1),
(0,12,'DEPENSE',120.00,'Sortie cinéma',NULL,'CARTE',1,4),
(1,0,'REVENU',6500.00,'Salaire du mois','Direction FinTrack',NULL,1,5),
(1,2,'DEPENSE',1800.00,'Loyer appartement',NULL,'VIREMENT',1,3),
(1,6,'DEPENSE',410.00,'Courses Carrefour',NULL,'CARTE',1,1),
(1,14,'DEPENSE',130.00,'Carburant',NULL,'CARTE',1,2),

-- ---------- YASSINE : mois courant ----------
(0,0,'REVENU',9500.00,'Salaire du mois','Société TechNord',NULL,2,15),
(0,9,'REVENU',2200.00,'Projet site web client Atlas','Freelance',NULL,2,16),
(0,18,'REVENU',1300.00,'Maintenance application','Freelance',NULL,2,16),
(0,14,'REVENU',120.00,'Intérêts du livret','Attijariwafa banque',NULL,3,20),
(0,1,'DEPENSE',420.50,'Courses Marjane',NULL,'CARTE',2,11),
(0,6,'DEPENSE',310.00,'Courses Carrefour',NULL,'CARTE',2,11),
(0,10,'DEPENSE',185.00,'Marché hebdomadaire',NULL,'ESPECES',4,11),
(0,13,'DEPENSE',275.75,'Courses Acima',NULL,'CARTE',2,11),
(0,17,'DEPENSE',340.00,'Restaurant Dar Naji',NULL,'CARTE',2,11),
(0,21,'DEPENSE',118.25,'Boulangerie et primeur',NULL,'ESPECES',4,11),
(0,2,'DEPENSE',120.00,'Abonnement bus',NULL,'CARTE',2,12),
(0,12,'DEPENSE',45.00,'Taxi aéroport',NULL,'ESPECES',4,12),
(0,15,'DEPENSE',120.00,'Carburant',NULL,'CARTE',2,12),
(0,1,'DEPENSE',3000.00,'Loyer',NULL,'VIREMENT',2,13),
(0,5,'DEPENSE',450.00,'Facture électricité',NULL,'CARTE',2,13),
(0,7,'DEPENSE',299.00,'Internet fibre',NULL,'CARTE',2,13),
(0,4,'DEPENSE',120.00,'Cinéma',NULL,'ESPECES',4,14),
(0,11,'DEPENSE',185.50,'Pharmacie',NULL,'CARTE',2,14),
(0,19,'DEPENSE',225.00,'Dîner entre amis',NULL,'CARTE',2,14),
(0,3,'DEPENSE',340.00,'Livres techniques',NULL,'CARTE',2,17),
(0,3,'DEPENSE',65.00,'Netflix',NULL,'CARTE',2,18),
(0,3,'DEPENSE',50.00,'Spotify',NULL,'CARTE',2,18),
(0,5,'DEPENSE',50.00,'Hébergement web',NULL,'CARTE',2,18),
(0,2,'DEPENSE',250.00,'Abonnement salle de sport',NULL,'CARTE',2,19),

-- ---------- YASSINE : mois -1 ----------
(1,0,'REVENU',9500.00,'Salaire du mois','Société TechNord',NULL,2,15),
(1,12,'REVENU',1800.00,'Mission de développement','Freelance',NULL,2,16),
(1,20,'REVENU',2000.00,'Prime de performance','Société TechNord',NULL,2,20),
(1,14,'REVENU',118.00,'Intérêts du livret','Attijariwafa banque',NULL,3,20),
(1,2,'DEPENSE',480.00,'Courses Marjane',NULL,'CARTE',2,11),
(1,7,'DEPENSE',395.25,'Courses Carrefour',NULL,'CARTE',2,11),
(1,11,'DEPENSE',210.00,'Marché hebdomadaire',NULL,'ESPECES',4,11),
(1,16,'DEPENSE',290.00,'Restaurant',NULL,'CARTE',2,11),
(1,20,'DEPENSE',360.00,'Courses Acima',NULL,'CARTE',2,11),
(1,25,'DEPENSE',95.75,'Boulangerie',NULL,'ESPECES',4,11),
(1,3,'DEPENSE',120.00,'Abonnement bus',NULL,'CARTE',2,12),
(1,9,'DEPENSE',180.00,'Carburant',NULL,'CARTE',2,12),
(1,14,'DEPENSE',70.00,'Taxi',NULL,'ESPECES',4,12),
(1,22,'DEPENSE',150.00,'Carburant',NULL,'CARTE',2,12),
(1,1,'DEPENSE',3000.00,'Loyer',NULL,'VIREMENT',2,13),
(1,6,'DEPENSE',380.00,'Facture électricité',NULL,'CARTE',2,13),
(1,8,'DEPENSE',299.00,'Internet fibre',NULL,'CARTE',2,13),
(1,9,'DEPENSE',120.00,'Facture eau',NULL,'CARTE',2,13),
(1,5,'DEPENSE',100.00,'Cinéma',NULL,'ESPECES',4,14),
(1,13,'DEPENSE',150.00,'Consultation médecin',NULL,'ESPECES',4,14),
(1,18,'DEPENSE',130.00,'Café et sorties',NULL,'CARTE',2,14),
(1,10,'DEPENSE',180.00,'Formation en ligne',NULL,'CARTE',2,17),
(1,3,'DEPENSE',65.00,'Netflix',NULL,'CARTE',2,18),
(1,3,'DEPENSE',50.00,'Spotify',NULL,'CARTE',2,18),
(1,5,'DEPENSE',50.00,'Hébergement web',NULL,'CARTE',2,18),
(1,2,'DEPENSE',250.00,'Abonnement salle de sport',NULL,'CARTE',2,19),

-- ---------- YASSINE : mois -2 ----------
(2,0,'REVENU',9500.00,'Salaire du mois','Société TechNord',NULL,2,15),
(2,15,'REVENU',1500.00,'Projet freelance','Freelance',NULL,2,16),
(2,14,'REVENU',115.00,'Intérêts du livret','Attijariwafa banque',NULL,3,20),
(2,1,'DEPENSE',450.00,'Courses Marjane',NULL,'CARTE',2,11),
(2,8,'DEPENSE',330.00,'Courses Carrefour',NULL,'CARTE',2,11),
(2,14,'DEPENSE',220.00,'Marché hebdomadaire',NULL,'ESPECES',4,11),
(2,19,'DEPENSE',260.00,'Restaurant',NULL,'CARTE',2,11),
(2,24,'DEPENSE',240.00,'Courses Acima',NULL,'CARTE',2,11),
(2,2,'DEPENSE',120.00,'Abonnement bus',NULL,'CARTE',2,12),
(2,10,'DEPENSE',160.00,'Carburant',NULL,'CARTE',2,12),
(2,1,'DEPENSE',3000.00,'Loyer',NULL,'VIREMENT',2,13),
(2,6,'DEPENSE',410.00,'Facture électricité',NULL,'CARTE',2,13),
(2,7,'DEPENSE',299.00,'Internet fibre',NULL,'CARTE',2,13),
(2,6,'DEPENSE',90.00,'Cinéma',NULL,'ESPECES',4,14),
(2,16,'DEPENSE',180.00,'Restaurant entre amis',NULL,'CARTE',2,14),
(2,3,'DEPENSE',65.00,'Netflix',NULL,'CARTE',2,18),
(2,3,'DEPENSE',50.00,'Spotify',NULL,'CARTE',2,18),
(2,5,'DEPENSE',50.00,'Hébergement web',NULL,'CARTE',2,18),
(2,2,'DEPENSE',250.00,'Abonnement salle de sport',NULL,'CARTE',2,19),

-- ---------- SALMA : mois courant ----------
(0,0,'REVENU',7200.00,'Salaire du mois','Cabinet Conseil Agadir',NULL,6,25),
(0,8,'REVENU',950.00,'Vente articles en ligne','Boutique en ligne',NULL,6,26),
(0,11,'REVENU',350.00,'Remboursement mutuelle','Mutuelle',NULL,6,30),
(0,14,'REVENU',85.00,'Intérêts du livret','Banque Populaire',NULL,7,30),
(0,2,'DEPENSE',380.00,'Courses Marjane',NULL,'CARTE',6,21),
(0,7,'DEPENSE',150.00,'Marché',NULL,'ESPECES',8,21),
(0,12,'DEPENSE',295.40,'Courses Carrefour Market',NULL,'CARTE',6,21),
(0,16,'DEPENSE',210.00,'Restaurant',NULL,'CARTE',6,21),
(0,20,'DEPENSE',85.60,'Boulangerie',NULL,'ESPECES',8,21),
(0,3,'DEPENSE',100.00,'Abonnement tramway',NULL,'CARTE',6,22),
(0,9,'DEPENSE',60.00,'Taxi',NULL,'ESPECES',8,22),
(0,14,'DEPENSE',200.00,'Carburant',NULL,'CARTE',6,22),
(0,19,'DEPENSE',35.00,'Taxi',NULL,'ESPECES',8,22),
(0,1,'DEPENSE',2500.00,'Loyer',NULL,'VIREMENT',6,23),
(0,4,'DEPENSE',320.00,'Facture électricité',NULL,'CARTE',6,23),
(0,6,'DEPENSE',249.00,'Internet fibre',NULL,'CARTE',6,23),
(0,5,'DEPENSE',140.00,'Pharmacie',NULL,'CARTE',6,24),
(0,13,'DEPENSE',220.00,'Hammam et spa',NULL,'CARTE',6,24),
(0,8,'DEPENSE',650.00,'Vêtements',NULL,'CARTE',6,27),
(0,15,'DEPENSE',420.00,'Chaussures',NULL,'CARTE',6,27),
(0,10,'DEPENSE',900.00,'Réservation hôtel Essaouira',NULL,'VIREMENT',6,28),
(0,17,'DEPENSE',250.00,'Cadeau anniversaire',NULL,'ESPECES',8,29),

-- ---------- SALMA : mois -1 ----------
(1,0,'REVENU',7200.00,'Salaire du mois','Cabinet Conseil Agadir',NULL,6,25),
(1,10,'REVENU',900.00,'Vente articles en ligne','Boutique en ligne',NULL,6,26),
(1,23,'REVENU',650.00,'Vente articles en ligne','Boutique en ligne',NULL,6,26),
(1,14,'REVENU',85.00,'Intérêts du livret','Banque Populaire',NULL,7,30),
(1,3,'DEPENSE',410.00,'Courses Marjane',NULL,'CARTE',6,21),
(1,8,'DEPENSE',180.00,'Marché',NULL,'ESPECES',8,21),
(1,13,'DEPENSE',320.50,'Courses Carrefour Market',NULL,'CARTE',6,21),
(1,18,'DEPENSE',275.00,'Restaurant',NULL,'CARTE',6,21),
(1,24,'DEPENSE',120.00,'Boulangerie',NULL,'ESPECES',8,21),
(1,2,'DEPENSE',100.00,'Abonnement tramway',NULL,'CARTE',6,22),
(1,11,'DEPENSE',220.00,'Carburant',NULL,'CARTE',6,22),
(1,20,'DEPENSE',50.00,'Taxi',NULL,'ESPECES',8,22),
(1,1,'DEPENSE',2500.00,'Loyer',NULL,'VIREMENT',6,23),
(1,5,'DEPENSE',290.00,'Facture électricité',NULL,'CARTE',6,23),
(1,7,'DEPENSE',249.00,'Internet fibre',NULL,'CARTE',6,23),
(1,6,'DEPENSE',90.00,'Pharmacie',NULL,'CARTE',6,24),
(1,15,'DEPENSE',110.00,'Cinéma',NULL,'CARTE',6,24),
(1,21,'DEPENSE',200.00,'Consultation dentiste',NULL,'CARTE',6,24),
(1,9,'DEPENSE',300.00,'Vêtements',NULL,'CARTE',6,27),
(1,17,'DEPENSE',350.00,'Accessoires',NULL,'CARTE',6,27),

-- ---------- SALMA : mois -2 ----------
(2,0,'REVENU',7200.00,'Salaire du mois','Cabinet Conseil Agadir',NULL,6,25),
(2,14,'REVENU',1100.00,'Vente articles en ligne','Boutique en ligne',NULL,6,26),
(2,14,'REVENU',85.00,'Intérêts du livret','Banque Populaire',NULL,7,30),
(2,2,'DEPENSE',395.00,'Courses Marjane',NULL,'CARTE',6,21),
(2,9,'DEPENSE',160.00,'Marché',NULL,'ESPECES',8,21),
(2,15,'DEPENSE',305.00,'Courses Carrefour Market',NULL,'CARTE',6,21),
(2,22,'DEPENSE',210.00,'Restaurant',NULL,'CARTE',6,21),
(2,3,'DEPENSE',100.00,'Abonnement tramway',NULL,'CARTE',6,22),
(2,12,'DEPENSE',190.00,'Carburant',NULL,'CARTE',6,22),
(2,1,'DEPENSE',2500.00,'Loyer',NULL,'VIREMENT',6,23),
(2,4,'DEPENSE',310.00,'Facture électricité',NULL,'CARTE',6,23),
(2,6,'DEPENSE',249.00,'Internet fibre',NULL,'CARTE',6,23),
(2,7,'DEPENSE',130.00,'Pharmacie',NULL,'CARTE',6,24),
(2,19,'DEPENSE',260.00,'Spa et soins',NULL,'CARTE',6,24),
(2,12,'DEPENSE',300.00,'Cadeaux de fête',NULL,'ESPECES',8,29);

INSERT INTO transactions
  (type_transaction, montant, date_transaction, description, source, mode_paiement, compte_id, categorie_id)
SELECT t, montant,
       DATE_ADD(DATE_SUB(@m0, INTERVAL m MONTH), INTERVAL j DAY),
       descr, src, modep, compte, cat
FROM seed_tx
ORDER BY m DESC, j;

DROP TEMPORARY TABLE seed_tx;


INSERT INTO budgets (id, periode, plafond, seuil_alerte, categorie_id, utilisateur_id) VALUES
-- Admin (mois courant)
(1,  @m0, 1200.00, 80.00, 1, 1),
(2,  @m0,  400.00, 80.00, 2, 1),
-- Yassine, mois courant
(3,  @m0, 2000.00, 80.00, 11, 2),
(4,  @m0,  600.00, 80.00, 12, 2),
(5,  @m0, 4000.00, 90.00, 13, 2),
(6,  @m0,  500.00, 80.00, 14, 2),
(7,  @m0,  300.00, 80.00, 18, 2),
(8,  @m0,  400.00, 80.00, 19, 2),
-- Yassine, mois -1
(9,  @m1, 2000.00, 80.00, 11, 2),
(10, @m1,  500.00, 80.00, 12, 2),
(11, @m1,  600.00, 80.00, 14, 2),
-- Yassine, mois -2
(12, @m2, 1800.00, 80.00, 11, 2),
(13, @m2, 3800.00, 90.00, 13, 2),
(14, @m2,  500.00, 80.00, 14, 2),
-- Salma, mois courant
(15, @m0, 1500.00, 80.00, 21, 3),
(16, @m0,  400.00, 80.00, 22, 3),
(17, @m0, 3200.00, 85.00, 23, 3),
(18, @m0,  600.00, 80.00, 24, 3),
(19, @m0, 1000.00, 80.00, 27, 3),
(20, @m0, 1500.00, 80.00, 28, 3),
-- Salma, mois -1
(21, @m1, 1500.00, 80.00, 21, 3),
(22, @m1,  400.00, 80.00, 22, 3),
(23, @m1, 3200.00, 85.00, 23, 3),
(24, @m1,  600.00, 80.00, 24, 3),
(25, @m1, 1000.00, 80.00, 27, 3),
-- Salma, mois -2
(26, @m2, 1500.00, 80.00, 21, 3),
(27, @m2, 3200.00, 85.00, 23, 3);


INSERT INTO alertes (budget_id, `type`, message, date_creation, lue) VALUES
-- Yassine : non lues (mois courant)
(3,  'SEUIL',       'Alerte seuil : la catégorie Alimentation a consommé 82.48 % du plafond mensuel.',        TIMESTAMP(DATE_ADD(@m0, INTERVAL 21 DAY), '14:30:00'), 0),
(5,  'SEUIL',       'Alerte seuil : la catégorie Logement & Factures a consommé 93.73 % du plafond mensuel.', TIMESTAMP(DATE_ADD(@m0, INTERVAL 7 DAY),  '09:15:00'), 0),
(6,  'DEPASSEMENT', 'Dépassement : la catégorie Loisirs & Santé a consommé 106.10 % du plafond mensuel.',     TIMESTAMP(DATE_ADD(@m0, INTERVAL 19 DAY), '21:05:00'), 0),
-- Yassine : historiques (lues)
(9,  'SEUIL',       'Alerte seuil : la catégorie Alimentation a consommé 86.76 % du plafond mensuel.',        TIMESTAMP(DATE_ADD(@m1, INTERVAL 20 DAY), '18:40:00'), 1),
(10, 'DEPASSEMENT', 'Dépassement : la catégorie Transport a consommé 104.00 % du plafond mensuel.',          TIMESTAMP(DATE_ADD(@m1, INTERVAL 22 DAY), '12:10:00'), 1),
(12, 'SEUIL',       'Alerte seuil : la catégorie Alimentation a consommé 83.33 % du plafond mensuel.',        TIMESTAMP(DATE_ADD(@m2, INTERVAL 24 DAY), '16:20:00'), 1),
(13, 'SEUIL',       'Alerte seuil : la catégorie Logement & Factures a consommé 97.61 % du plafond mensuel.', TIMESTAMP(DATE_ADD(@m2, INTERVAL 7 DAY),  '10:00:00'), 1),
-- Salma : non lues (mois courant)
(16, 'SEUIL',       'Alerte seuil : la catégorie Transport a consommé 90.00 % du plafond mensuel.',           TIMESTAMP(DATE_ADD(@m0, INTERVAL 14 DAY), '08:45:00'), 0),
(17, 'SEUIL',       'Alerte seuil : la catégorie Logement & Factures a consommé 88.13 % du plafond mensuel.', TIMESTAMP(DATE_ADD(@m0, INTERVAL 4 DAY),  '11:30:00'), 0),
(19, 'DEPASSEMENT', 'Dépassement : la catégorie Shopping a consommé 107.00 % du plafond mensuel.',            TIMESTAMP(DATE_ADD(@m0, INTERVAL 15 DAY), '17:55:00'), 0),
-- Salma : historiques (lues)
(21, 'SEUIL',       'Alerte seuil : la catégorie Alimentation a consommé 87.03 % du plafond mensuel.',        TIMESTAMP(DATE_ADD(@m1, INTERVAL 24 DAY), '19:10:00'), 1),
(22, 'SEUIL',       'Alerte seuil : la catégorie Transport a consommé 80.00 % du plafond mensuel.',           TIMESTAMP(DATE_ADD(@m1, INTERVAL 11 DAY), '13:25:00'), 1),
(23, 'SEUIL',       'Alerte seuil : la catégorie Logement & Factures a consommé 87.19 % du plafond mensuel.', TIMESTAMP(DATE_ADD(@m1, INTERVAL 5 DAY),  '09:50:00'), 1),
(27, 'SEUIL',       'Alerte seuil : la catégorie Logement & Factures a consommé 87.81 % du plafond mensuel.', TIMESTAMP(DATE_ADD(@m2, INTERVAL 4 DAY),  '10:35:00'), 1);


UPDATE comptes c
SET c.solde = c.solde_initial
  + COALESCE((SELECT SUM(t.montant) FROM transactions t
              WHERE t.compte_id = c.id AND t.type_transaction = 'REVENU'), 0)
  - COALESCE((SELECT SUM(t.montant) FROM transactions t
              WHERE t.compte_id = c.id AND t.type_transaction = 'DEPENSE'), 0);

