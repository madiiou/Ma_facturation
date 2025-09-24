CREATE TABLE souscriptions (
    id INT AUTO_INCREMENT PRIMARY KEY,     
    nom VARCHAR(255) NOT NULL,             
    nb_factures_jour INT NOT NULL,          
    nb_evenements_mois INT DEFAULT NULL,    
    nb_stock_max INT DEFAULT NULL,     
    nb_employes_max INT DEFAULT NULL       
);


INSERT INTO souscriptions (nom, montant, nb_factures_jour, nb_evenements_mois, nb_stock_max, nb_employes_max)
VALUES 
('Bronze', 100000, 5, NULL, NULL, NULL),       
('Silver', 250000, 10, NULL, NULL, NULL),      
('Gold', 450000, 2147483647, NULL, NULL, NULL); 


CREATE TABLE souscriptions_entreprises (
    id INT AUTO_INCREMENT PRIMARY KEY,  
    souscription_id INT NOT NULL,        
    entreprise_id INT NOT NULL,          
    date_debut DATETIME NOT NULL,        
    date_fin DATETIME NOT NULL,         
    status INT NOT NULL DEFAULT 0 CHECK (status IN (0, 1)) 
);


ALTER TABLE historisations
ADD COLUMN paiement_id INT;




-- cette instructions est primordiale est permet de lier le bon paimentent à la bonne historisations

UPDATE historisations h
SET paiement_id = (
    SELECT p.id
    FROM paiements p
    WHERE p.facture_id = h.facture_id
      AND p.date = h.date
)
WHERE EXISTS (
    SELECT 1
    FROM paiements p
    WHERE p.facture_id = h.facture_id
      AND p.date = h.date
);



CREATE TABLE historique_stocks (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    type_operation VARCHAR(50) NOT NULL,
    numero_action INT NOT NULL,
    produit_id INT DEFAULT NULL,
    stock INT DEFAULT NULL,
    stock_migration INT DEFAULT NULL,
    quantite_ancienne INT DEFAULT NULL,
    quantite_nouvelle INT DEFAULT NULL,
    prix INT DEFAULT NULL,
    realisateur_id INT NOT NULL,
    date_operation DATETIME DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE commentaires_facture (
    id INT AUTO_INCREMENT PRIMARY KEY, 
    facture_id INT NOT NULL,                       
    type_action VARCHAR(50) NOT NULL,               
    commentaire TEXT,                              
    date_action DATETIME DEFAULT CURRENT_TIMESTAMP, 
    utilisateur_id INT NOT NULL                   
);


CREATE TABLE entreprise_header_footer (
    id INT PRIMARY KEY AUTO_INCREMENT,  
    entreprise_id INT UNIQUE,  
    header TEXT DEFAULT 'Image',  
    footer TEXT DEFAULT 'Image',  
    is_activate INT DEFAULT 0  
);


CREATE TABLE transporteur (
    id INT AUTO_INCREMENT PRIMARY KEY,
    prenom VARCHAR(100) NOT NULL,
    nom VARCHAR(100) NOT NULL,
    contact VARCHAR(50) NOT NULL,
    facture_id INT NOT NULL,
    adresse TEXT NULL,
    date_creation DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE concepteur (
    id INT PRIMARY KEY AUTO_INCREMENT,
    identifiant VARCHAR(50) UNIQUE NOT NULL,
    nom VARCHAR(255) NOT NULL,
    telephone VARCHAR(20) NOT NULL,
    adresse TEXT NOT NULL,
    email VARCHAR(255),
    site_web VARCHAR(255),
    description TEXT
);

ALTER TABLE factures ADD COLUMN delivered_at DATETIME NULL;

ALTER TABLE `paiements`
ADD COLUMN `nouveau_type` VARCHAR(50) NULL AFTER `type`,
ADD COLUMN `nouveau_details` TEXT NULL AFTER `details`,
ADD COLUMN `updated_at` DATETIME NULL ON UPDATE CURRENT_TIMESTAMP AFTER `date`;

ALTER TABLE paiements ADD COLUMN nouveau_montant DOUBLE DEFAULT NULL;

ALTER TABLE paiements 
MODIFY COLUMN nouveau_details JSON DEFAULT ('"{}"');

ALTER TABLE factures 
ADD COLUMN is_deleted INT DEFAULT 0, 
ADD COLUMN deleted_at DATETIME DEFAULT NULL;




