<?php
namespace WWEngine\Model\ModelAPP\Tools;
use WWEngine\Model\ModelAPP\ActionAPPAbstract;

class ActionAPP extends ActionAPPAbstract
{

     //requettes de selection
     public function selectionProduct_WW($myarray)
     { 
         $requete = 'SELECT p.*
                     FROM produits AS p
                     JOIN stocks AS s ON p.stock_id = s.id
                     WHERE s.entreprise_id = "'.$myarray['WW_entreprise_id'].'"
                     and p.quantite
                    ORDER BY p.id DESC LIMIT 50'; 
     
         return $this->executeSelect($requete);
     } 

     public function testRecuperation_WW($myarray)
     { 
         $requete = 'SELECT *
                     FROM produits '; 
     
         return $this->executeSelect($requete);
     } 


     public function selectAllProduct_WW($myarray)
     { 
         $requete = 'SELECT p.*
                     FROM produits AS p
                     JOIN stocks AS s ON p.stock_id = s.id
                     WHERE s.entreprise_id = "'.$myarray['WW_entreprise_id'].'" AND p.quantite >0
                    ORDER BY p.id DESC'; 
     
         return $this->executeSelect($requete);
     } 
     

    public function SelectionProduitMethode_WW($myarray)
    { 
     $requette = 'SELECT 
        p.id AS produit_id,
        p.designation AS produit_designation,
        mf.id AS methode_fournitures_id,
        mf.methode AS methode_fourniture,
        mp.id AS methode_produit_id,
        mp.prix AS methode_produit_prix,
        s.entreprise_id AS stocks_entreprise_id,
        FLOOR(p.quantite / mp.coefficient) AS quantity_restante

        FROM produits AS p
        JOIN methode_produits AS mp ON p.id = mp.produit_id
        JOIN methode_fournitures AS mf ON mp.methode_id = mf.id
        JOIN stocks AS s ON p.stock_id = s.id
        WHERE s.entreprise_id= "'.$myarray['WW_entreprise_id'].'" AND p.quantite > 0' ;
  

      return $this->executeSelect($requette);
    }


    public function selectionDevise_WW($myarray)
    { 
         $requete = "SELECT id,devise from devises";

         return $this->executeSelect($requete);
    } 
  
    public function selectionCategorie_WW($myarray)
    { 
         $requete = "SELECT id,nom from categories";

         return $this->executeSelect($requete);
    } 

    public function selectionTypeEntreprise_WW($myarray)
    { 
         $requete = "SELECT * from type_entreprises";

         return $this->executeSelect($requete);
    } 

    public function selectionCategorieEntreprise_WW($myarray)
    { 
         $requete = 'SELECT DISTINCT c.id, c.nom
                    FROM categories AS c
                    JOIN produits AS p ON c.id = p.categorie_id
                    JOIN stocks AS s ON p.stock_id = s.id
                    WHERE s.entreprise_id = "'.$myarray['WW_entreprise_id'].'" ';
    
         return $this->executeSelect($requete);
    }
     
    public function selectionFacture_WW($myarray)
     { 
          $dateTimeNow = date('Y-m-d H:i:s');
          $entrepriseId = (int)$myarray['WW_entreprise_id'];
          $index = max(1, (int)$myarray['WW_index']); 
          $isOnMobile = (int)$myarray['WW_is_on_mobile']; 
    
          // Définir la limite en fonction de isOnMobile
          $limit = $isOnMobile ? ($index * 50) : 50;
          $offset = $isOnMobile ? 0 : ($index - 1) * 50; // Pas de décalage pour mobile, toujours depuis 0

          $requete = "SELECT f.*, e.nom AS entreprise_nom, e.logo AS entreprise_logo,
                         e.addresse AS entreprise_addresse, e.contact AS entreprise_contact,
                         c.telephone AS client_telephone,
                         c.prenom AS client_prenom, c.nom AS client_nom, p.reste_payer,
                         CASE 
                              WHEN f.delivered_at IS NULL THEN -1 
                              ELSE DATEDIFF('$dateTimeNow', f.delivered_at) 
                              END AS jours_depuis_livraison
          
                    FROM factures AS f
                    LEFT JOIN paiements AS p ON f.id = p.facture_id
                    LEFT JOIN entreprises AS e ON f.entreprise_id = e.id
                    LEFT JOIN clients AS c ON f.client_id = c.id
                    WHERE f.entreprise_id = $entrepriseId
                    AND f.etat = 0  
                    AND f.on_event = 0 
                    AND f.is_deleted = 0
                    AND (p.facture_id, p.id) IN (SELECT facture_id, MAX(id) FROM paiements GROUP BY facture_id)
                    GROUP BY p.facture_id 
                    ORDER BY f.id DESC
                    LIMIT $limit OFFSET $offset"; 
  
          return $this->executeSelect($requete);
     }

    
    

    
     public function selectionFactureRegler_WW($myarray)
     { 
          $dateTimeNow = date('Y-m-d H:i:s');
          $entrepriseId = (int)$myarray['WW_entreprise_id'];
          $index = (int)$myarray['WW_index'];
          $limit = 50;
          $offset = ($index - 1) * $limit;

          $requete = "SELECT f.*, e.nom AS entreprise_nom, e.logo AS entreprise_logo, 
               e.addresse AS entreprise_addresse, e.contact AS entreprise_contact,
               c.prenom AS client_prenom, c.nom AS client_nom, c.telephone AS client_telephone,
               CASE 
                    WHEN f.delivered_at IS NULL THEN -1 
                    ELSE DATEDIFF('$dateTimeNow', f.delivered_at) 
               END AS jours_depuis_livraison
          
          FROM factures AS f
          LEFT JOIN entreprises AS e ON f.entreprise_id = e.id
          LEFT JOIN clients AS c ON f.client_id = c.id
          WHERE f.etat = 1 
          AND f.on_event = 0 
          AND f.is_deleted = 0 
          AND f.entreprise_id = $entrepriseId
          ORDER BY f.id DESC
          LIMIT $limit OFFSET $offset";

          return $this->executeSelect($requete);
}

    
    


public function selectionFactureUser_WW($myarray)
{ 
    $dateTimeNow = date('Y-m-d H:i:s');

    $index = (int)$myarray['WW_index'];
    $limit = 50;
    $offset = ($index - 1) * $limit;

 
    $reqSelect = 'SELECT id FROM clients WHERE telephone = "'.$myarray['WW_user_id'].'" ';
    $resultat = $this->executeSelect($reqSelect);
    $data = json_decode($resultat, true); 
    $id = isset($data[0]['id']) ? $data[0]['id'] : 0;

    $requete = "SELECT DISTINCT f.*, e.nom AS entreprise_nom, e.logo AS entreprise_logo,
            e.addresse AS entreprise_addresse, e.contact AS entreprise_contact,
            c.telephone AS client_telephone, c.prenom AS client_prenom, c.nom AS client_nom, 
            p.reste_payer,
            CASE 
                WHEN f.delivered_at IS NULL THEN -1 
                ELSE DATEDIFF('$dateTimeNow', f.delivered_at) 
            END AS jours_depuis_livraison
        
    FROM factures AS f
    INNER JOIN paiements AS p ON f.id = p.facture_id
    LEFT JOIN entreprises AS e ON f.entreprise_id = e.id
    LEFT JOIN clients AS c ON f.client_id = c.id
    WHERE f.etat = 0 
    AND f.on_event = 0  
    AND f.is_deleted = 0  
    AND f.client_id = $id 
    AND (p.facture_id, p.id) IN (SELECT facture_id, MAX(id) FROM paiements GROUP BY facture_id)
    GROUP BY p.facture_id
    ORDER BY f.id DESC
    LIMIT $limit OFFSET $offset";

    return $this->executeSelect($requete);
}


    
public function selectionFactureReglerUser_WW($myarray)
{ 
    $dateTimeNow = date('Y-m-d H:i:s');

    $index = (int)$myarray['WW_index'];
    $limit = 50;
    $offset = ($index - 1) * $limit;

    $reqgetClientID = 'SELECT id FROM clients WHERE telephone = "'.$myarray['WW_user_id'].'" ';
    $resultat = $this->executeSelect($reqgetClientID);
    $data = json_decode($resultat, true); 
    $id = isset($data[0]['id']) ? $data[0]['id'] : 0;

    $requete = "SELECT f.*, e.nom AS entreprise_nom, e.logo AS entreprise_logo,
            e.addresse AS entreprise_addresse, e.contact AS entreprise_contact,
            c.prenom AS client_prenom, c.nom AS client_nom, c.telephone AS client_telephone,
            CASE 
                WHEN f.delivered_at IS NULL THEN -1 
                ELSE DATEDIFF('$dateTimeNow', f.delivered_at) 
            END AS jours_depuis_livraison
    
    FROM factures AS f
    LEFT JOIN entreprises AS e ON f.entreprise_id = e.id
    LEFT JOIN clients AS c ON f.client_id = c.id
    WHERE f.etat = 1 
    AND f.on_event = 0  
    AND f.is_deleted = 0  
    AND f.client_id = $id
    ORDER BY f.id DESC
    LIMIT $limit OFFSET $offset";

    return $this->executeSelect($requete);
}


     
    

    
    public function selectionFactureClient_WW($myarray)
    { 
     $requete = 'SELECT clients.*
     FROM clients
     LEFT JOIN factures ON clients.id = factures.client_id
     WHERE factures.client_id = "'.$myarray['WW_facture_id'].'"';


     return $this->executeSelect($requete);
    } 

    public function selectionFactureDetails_WW($myarray)
    { 
      $requete = 'SELECT 
       p.designation AS designation_produit,
       p.id AS produit_id,
       p.devise AS produit_devise,
       mf.methode AS methode_fourniture,
       mpc.prix AS prix,
       mpc.quantite AS quantite,
       mpc.totale AS totale,
       mpc.id AS id,
       mp.coefficient AS coefficient,
       mp.id AS methode_produit_id
      FROM 
       produits AS p
      INNER JOIN 
       methode_produits AS mp ON p.id = mp.produit_id
      INNER JOIN 
       methode_produit_commandes AS mpc ON mp.id = mpc.methode_produit_id
      LEFT JOIN 
       methode_fournitures AS mf ON mp.methode_id = mf.id 
       WHERE  mpc.commande_id="'.$myarray['WW_facture_id'].'" ';
       
      return $this->executeSelect($requete);  
    } 

    public function selectionFactureDetailsForProductNotInStock_WW($myarray)
    { 
      $requete = 'SELECT * FROM produit_hors_stock
      WHERE  commande_id="'.$myarray['WW_facture_id'].'" ';
      return $this->executeSelect($requete);  
    } 



    public function selectionFactureBenefices_WW($myarray)
    { 
      $requete = 'SELECT 
       p.designation AS designation_produit,
       p.devise AS produit_devise,
       mf.methode AS methode_fourniture,
       mpc.prix AS prix,
       mpc.quantite AS quantite,
       mpc.benefice AS benefice,
       mpc.id AS id
      FROM 
       produits AS p
      INNER JOIN 
       methode_produits AS mp ON p.id = mp.produit_id
      INNER JOIN 
       methode_produit_commandes AS mpc ON mp.id = mpc.methode_produit_id
      LEFT JOIN 
       methode_fournitures AS mf ON mp.methode_id = mf.id 
       WHERE  mpc.commande_id="'.$myarray['WW_facture_id'].'" ';
       
      return $this->executeSelect($requete);  
    } 
    
    public function selectionEvenement_WW($myarray){
     $requete = "SELECT evenements.*,
                 entreprises.nom AS nom_entreprise,entreprises.logo AS logo_entreprise
                 FROM evenements
                 JOIN entreprises ON evenements.entreprise_id = entreprises.id
                 WHERE evenements.is_hide = 0
                 ORDER BY evenements.date DESC LIMIT 20";
 
     return $this->executeSelect($requete);
     }

     public function selectAllEvent_WW($myarray){
          $requete = "SELECT evenements.id, evenements.entreprise_id, evenements.date, 
                      evenements.titre, entreprises.nom AS nom_entreprise,entreprises.logo AS logo_entreprise
                      FROM evenements
                      JOIN entreprises ON evenements.entreprise_id = entreprises.id
                      ORDER BY evenements.date DESC";
      
          return $this->executeSelect($requete);
          }

     public function selectionEvenementEntreprise_WW($myarray){
          $requete = 'SELECT evenements.*,
                      entreprises.nom AS nom_entreprise,entreprises.logo AS logo_entreprise
                      FROM evenements
                      JOIN entreprises ON evenements.entreprise_id = entreprises.id 
                      WHERE evenements.entreprise_id="'.$myarray['WW_entreprise_id'].'" 
                      ORDER BY evenements.date DESC';
      
          return $this->executeSelect($requete);
          }

          public function loginUser_WW($myarray){
               $requete = 'SELECT users.*, 
                                  COALESCE(entreprise_users.entreprise_id, 0) AS entreprise_id, 
                                  COALESCE(entreprises.nom, "none") AS entreprise_nom,
                                  COALESCE(entreprises.logo, "none") AS entreprise_logo,
                                  COALESCE(entreprises.contact, "none") AS entreprise_contact
                           FROM users
                           LEFT JOIN entreprise_users ON users.id = entreprise_users.user_id
                           LEFT JOIN entreprises ON entreprise_users.entreprise_id = entreprises.id
                           WHERE users.telephone="'.$myarray['WW_telephone'].'" 
                                 AND users.password="'.$myarray['WW_password'].'"
                                 AND users.is_deleted = 0';
           
               return $this->executeSelect($requete);
           }
           

     public function secondStepLoginUser_WW($myarray){
          $requete = 'SELECT users.*, 
                             COALESCE(entreprise_users.entreprise_id, 0) AS entreprise_id, 
                             COALESCE(entreprises.nom, "none") AS entreprise_nom,
                             COALESCE(entreprises.logo, "none") AS entreprise_logo,
                             COALESCE(entreprises.contact, "none") AS entreprise_contact
                      FROM users
                      LEFT JOIN entreprise_users ON users.id = entreprise_users.user_id
                      LEFT JOIN entreprises ON entreprise_users.entreprise_id = entreprises.id
                      WHERE users.telephone="'.$myarray['WW_telephone'].'" 
                            AND users.password="'.$myarray['WW_password'].'"
                            AND users.is_deleted = 0';
      
          return $this->executeSelect($requete);
     }

     public function selectionStocs_WW($myarray){

          $requette='SELECT * FROM stocks WHERE entreprise_id="'.$myarray['WW_entreprise_id'].'" ';
          return $this->executeSelect($requette);

     }

     public function selectionEmployesEntreprise_WW($myarray){
          $requette = 'SELECT users.id, users.nom, 
          users.prenom, users.telephone, 
          users.addresse, users.type_user_id, users.image
          FROM users
          JOIN entreprise_users ON users.id = entreprise_users.user_id
          WHERE entreprise_users.entreprise_id = "'.$myarray['WW_entreprise_id'].'"
          AND entreprise_users.status = "vendeur"';
          
          return $this->executeSelect($requette);
      }

      public function selectionClientEntreprise_WW($myarray){
          $requete = 'SELECT DISTINCT c.*, 
                              ec.id AS entreprise_client_id,
                              COALESCE(SUM(p.reste_payer), 0) AS montant_du
                       FROM clients c
                       JOIN entreprise_clients ec ON c.id = ec.client_id
                       LEFT JOIN factures f ON c.id = f.client_id AND f.entreprise_id = ec.entreprise_id
                       LEFT JOIN paiements p ON p.facture_id = f.id
                       WHERE ec.entreprise_id = "'.$myarray['WW_entreprise_id'].'"
                       AND p.id = (SELECT MAX(p2.id) FROM paiements p2 WHERE p2.facture_id = f.id) 
                       GROUP BY c.id';
      
          return $this->executeSelect($requete);
      }
      

      public function selectionProductStock_WW($myarray){
          $requette = 'SELECT produits.*
          FROM produits
          JOIN stocks ON produits.stock_id = stocks.id
          WHERE stocks.id = "'.$myarray['WW_stock_id'].'"
          ORDER BY produits.id DESC';
          
          return $this->executeSelect($requette);
      }

      public function selectionCategorieStock_WW($myarray){
          $requette = 'SELECT DISTINCT categories.*
          FROM categories
          JOIN produits ON categories.id = produits.categorie_id
          JOIN stocks ON produits.stock_id = stocks.id
          WHERE stocks.id = "'.$myarray['WW_stock_id'].'" ';
          
          return $this->executeSelect($requette);
      }
      

      public function selectionEventProduct_WW($myarray) {
          $requette = 'SELECT Distinct p.* ,
                       mf.id AS methode_fournitures_id,
                       mf.methode AS methode_fourniture,
                       mp.id AS methode_produit_id,
                       mp.prix AS methode_produit_prix,
                       mp.coefficient AS methode_produit_coefficient
                    
                       FROM produits AS p
                       JOIN produit_evenements AS pe ON p.id = pe.produit_id
                       JOIN methode_produits AS mp ON p.id = mp.produit_id
                       JOIN methode_fournitures AS mf ON mp.methode_id = mf.id
                    
                       WHERE pe.evenement_id = "'.$myarray['WW_event_id'].'"';
      
          return $this->executeSelect($requette);
      }

      public function selectTotalQuantityCommandeForEvent_WW($myarray) {
          $requette = 'SELECT
            p.id,
            p.designation,
            p.image,
            p.description,
            COALESCE(SUM(CASE WHEN mf.methode = "unité" THEN mpc.quantite ELSE 0 END), 0) AS total_unite,
            COALESCE(SUM(CASE WHEN mf.methode = "douzaine" THEN mpc.quantite ELSE 0 END), 0) AS total_douzaine,
            COALESCE(SUM(CASE WHEN mf.methode = "carton" THEN mpc.quantite ELSE 0 END), 0) AS total_carton
            FROM
               factures AS f
            JOIN
               methode_produit_commandes AS mpc ON f.commande_id = mpc.commande_id
            JOIN
               methode_produits AS mp ON mpc.methode_produit_id = mp.id
            JOIN
               produits AS p ON mp.produit_id = p.id
            JOIN
               methode_fournitures AS mf ON mp.methode_id = mf.id
            WHERE f.on_event = "'.$myarray['WW_event_id'].'"
            GROUP BY
                 p.id,
                 p.designation,
                 p.image,
                 p.description';
      
          return $this->executeSelect($requette);
      }

      public function getEventToShow_WW($myarray) {

     
          $requette = 'SELECT * FROM evenements WHERE id = "'.$myarray['WW_event_id'].'" ';
     
          return $this->executeSelect($requette);
      }
      

      public function selectionFactureEvents_WW($myarray)
     { 
          $dateTimeNow = date('Y-m-d H:i:s');

          $requete = 'SELECT f.*, e.nom AS entreprise_nom, e.logo AS entreprise_logo,
               e.addresse AS entreprise_addresse, e.contact AS entreprise_contact,
               c.telephone AS client_telephone, c.prenom AS client_prenom, c.nom AS client_nom, 
               p.reste_payer,
               CASE 
                    WHEN f.delivered_at IS NULL THEN -1 
                    ELSE DATEDIFF("'.$dateTimeNow.'", f.delivered_at) 
               END AS jours_depuis_livraison
        
               FROM factures AS f
               LEFT JOIN paiements AS p ON f.id = p.facture_id
               LEFT JOIN entreprises AS e ON f.entreprise_id = e.id
               LEFT JOIN clients AS c ON f.client_id = c.id
               WHERE f.entreprise_id = "'.$myarray['WW_entreprise_id'].'"
               AND f.on_event != 0
               AND (p.facture_id, p.id) IN (SELECT facture_id, MAX(id) FROM paiements GROUP BY facture_id)
               GROUP BY p.facture_id 
               ORDER BY f.id DESC';

          return $this->executeSelect($requete);
     }

      

     public function selectionFactureUserForEvent_WW($myarray)
     { 
         $reqgetClientID = 'SELECT id from clients where telephone="'.$myarray['WW_user_id'].'" ';
         $resultat = $this->executeSelect($reqgetClientID);
         $data = json_decode($resultat, true); 
     
         if (isset($data[0]['id'])) {
             $id = $data[0]['id'];
         } else {
             $id = 0;
         }
     
         $dateTimeNow = date('Y-m-d H:i:s');
     
         $requete = 'SELECT f.*, e.nom AS entreprise_nom, e.logo AS entreprise_logo,
                     e.addresse AS entreprise_addresse, e.contact AS entreprise_contact,
                     c.prenom AS client_prenom, c.nom AS client_nom,
                     c.telephone AS client_telephone, p.reste_payer,
                     CASE 
                         WHEN f.delivered_at IS NULL THEN -1 
                         ELSE DATEDIFF("'.$dateTimeNow.'", f.delivered_at) 
                     END AS jours_depuis_livraison
                 FROM factures AS f
                 LEFT JOIN paiements AS p ON f.id = p.facture_id
                 LEFT JOIN entreprises AS e ON f.entreprise_id = e.id
                 LEFT JOIN clients AS c ON f.client_id = c.id
                 WHERE f.client_id="'.$id.'" 
                 AND f.on_event != 0  
                 AND (p.facture_id, p.id) IN (SELECT facture_id, MAX(id) FROM paiements GROUP BY facture_id)
                 GROUP BY p.facture_id 
                 ORDER BY f.id DESC';
     
         return $this->executeSelect($requete);
     }
     

     public function selectionFactureLastHistorisation_WW($myarray)
     {
          $requete = 'SELECT 
                    h.date, 
                    h.statut, 
                    h.commentaire, 
                    h.montant, 
                    u.id AS user_id, 
                    u.nom, 
                    u.prenom, 
                    u.image, 
                    p.type AS paiement_type, 
                    p.details AS paiement_details,
                    p.id AS paiement_id,
                    p.nouveau_type,   
                    p.nouveau_details, 
                    p.updated_at,
                    p.nouveau_montant  
               FROM 
                    historisations AS h
               JOIN 
                    users AS u ON h.user_id = u.id
               LEFT JOIN 
                    factures AS f ON h.facture_id = f.id
               LEFT JOIN paiements AS p ON h.paiement_id = p.id
               WHERE 
                    h.facture_id = "'.$myarray['WW_facture_id'].'"
               ORDER BY 
                    h.id DESC
               LIMIT 1';

          return $this->executeSelect($requete);
     }
         



     public function selectionFactureAlltHistorisation_WW($myarray)
     {
               $requete = 'SELECT DISTINCT
                    h.date, 
                    h.statut, 
                    h.commentaire, 
                    h.montant, 
                    u.id AS user_id, 
                    u.nom, 
                    u.prenom, 
                    u.image, 
                    p.type AS paiement_type, 
                    p.details AS paiement_details,
                    p.id AS paiement_id,
                    p.nouveau_type,   
                    p.nouveau_details, 
                    p.updated_at,
                    p.nouveau_montant 
                FROM 
                    historisations AS h
                JOIN 
                    users AS u ON h.user_id = u.id
                LEFT JOIN 
                    factures AS f ON h.facture_id = f.id
                LEFT JOIN paiements AS p ON h.paiement_id = p.id
                WHERE 
                    h.facture_id = "'.$myarray['WW_facture_id'].'"
                GROUP BY 
                    h.date, h.statut, h.commentaire, h.montant, 
                    u.id, u.nom, u.prenom, u.image, 
                    p.type, p.details
                ORDER BY 
                    h.id DESC';

               return $this->executeSelect($requete);
     }




     public function selectionEntreprise_WW($myarray)
     { 
        $requete='SELECT * FROM entreprises
        WHERE id = "'.$myarray['WW_entreprise_id'].'" 
         ';

       return $this->executeSelect($requete);
        
     }

     public function selectHistoriquePaiements_WW($myarray) {
          $requette = 'SELECT * FROM paiements 
                       WHERE facture_id = "'.$myarray['WW_facture_id'].'" 
                       AND montant_payer > 0 
                       ORDER BY id DESC'; // Trie par ordre décroissant sur l'ID
          return $this->executeSelect($requette);
     }


      


     //Les réquettes de selection de la version 2 
     // Editer une entreprise
     public function checkIsUserExist_WW($myarray)
     { 
         
          $telephone = $myarray['WW_telephone'];
          $requette = "SELECT * FROM users
                       WHERE telephone = '$telephone' ";
    
          return $this->executeSelect($requette);
     }

     public function selectAllSouscriptions_WW($myarray)
     { 
          $requette = "SELECT * FROM souscriptions ";
          return $this->executeSelect($requette);
     }

     public function selectEntrepriseLastSouscription_WW($myarray)
     { 
          $entrepriseId = $myarray['WW_entreprise_id'];
          $requette = "SELECT 
                         s.*, 
                         se.date_debut, 
                         se.date_fin, 
                         se.status
                       FROM 
                         souscriptions AS s
                        JOIN 
                         souscriptions_entreprises AS se
                       ON 
                         s.id = se.souscription_id
                       WHERE 
                         se.entreprise_id = $entrepriseId
                       ORDER BY 
                         se.id DESC
                       LIMIT 1";
          return $this->executeSelect($requette);
     }

     public function nombreFactureJour_WW($myarray)
     {
          $entrepriseId = $myarray['WW_entreprise_id'];

          $requette = " SELECT COUNT(id) AS nb_factures_aujourdhui, CURDATE() AS date_du_jour
                        FROM factures
                        WHERE entreprise_id = $entrepriseId
                        AND DATE(date_creation) = CURDATE() ";

         return $this->executeSelect($requette);
     }

     public function selectHistoriquesProduit_WW($myarray)
     {
          $produitId = $myarray['WW_produit_id'];

          $requette = "SELECT hs.*, u.prenom, u.nom 
                       FROM historique_stocks hs
                       JOIN users u ON hs.realisateur_id = u.id
                       WHERE hs.produit_id = $produitId";

         return $this->executeSelect($requette);
     }

     public function SelectEmployePlusProlifique_WW($myarray)
     {
          $entrepriseId = (int)$myarray['WW_entreprise_id'];
          
          $requette = " SELECT  u.id, u.prenom, u.nom, 
                         COUNT(h.facture_id) AS nombre_factures,
                         SUM(CASE WHEN f.is_delivred = 1 THEN 1 ELSE 0 END) AS factures_livrees
                        FROM historisations AS h
                        JOIN users AS u ON h.user_id = u.id
                        JOIN factures AS f ON h.facture_id = f.id
                        WHERE  h.statut = 1 AND f.entreprise_id = $entrepriseId
                        GROUP BY  u.id
                        ORDER BY nombre_factures DESC
                        LIMIT 1";

          return $this->executeSelect($requette);
     }

     public function selectClientPlusFidele_WW($myarray)
     {
   
          $entrepriseId = (int)$myarray['WW_entreprise_id'];
    
          $requette = "SELECT c.id, c.prenom, c.nom,COUNT(f.id) AS nombre_factures,
                            SUM(CASE WHEN f.etat = 1 THEN 1 ELSE 0 END) AS factures_soldees
                       FROM factures AS f
                       JOIN clients AS c ON f.client_id = c.id
                       WHERE f.entreprise_id = $entrepriseId
                       GROUP BY c.id
                       ORDER BY nombre_factures DESC
                       LIMIT 1";  


          return $this->executeSelect($requette);
     }


     public function selectProduitsVendusParStock_WW($myarray)
     {
    
          $entrepriseId = (int)$myarray['WW_entreprise_id'];
    
          $requette = "SELECT s.nom AS stock_nom, s.id AS stock_id,
                        SUM(mp.coefficient * mpc.quantite) AS nombre_produits_vendus
                 FROM factures f
                 JOIN commandes c ON f.commande_id = c.id
                 JOIN methode_produit_commandes mpc ON c.id = mpc.commande_id
                 JOIN methode_produits mp ON mpc.methode_produit_id = mp.id
                 JOIN produits p ON mp.produit_id = p.id
                 JOIN stocks s ON p.stock_id = s.id
                 WHERE f.entreprise_id = $entrepriseId
                 GROUP BY s.nom, s.id
                 ORDER BY nombre_produits_vendus DESC";

          return $this->executeSelect($requette);
     }

     public function selectTopTroisProduitsVendus_WW($myarray)
     {
          $entrepriseId = (int)$myarray['WW_entreprise_id'];

          $requette = "SELECT 
            p.id AS produit_id,
            p.designation AS produit_nom,
            SUM(mp.coefficient * mpc.quantite) AS total_ventes_ponderees
          FROM factures f
          JOIN commandes c ON f.commande_id = c.id
          JOIN methode_produit_commandes mpc ON c.id = mpc.commande_id
          JOIN methode_produits mp ON mpc.methode_produit_id = mp.id
          JOIN produits p ON mp.produit_id = p.id
          WHERE f.entreprise_id = $entrepriseId
          GROUP BY p.id
          ORDER BY total_ventes_ponderees DESC
          LIMIT 3";

          return $this->executeSelect($requette);
     }

     public function selectTotalVentesEtBenefices_WW($myarray)
     {
          $entrepriseId = (int)$myarray['WW_entreprise_id'];

          $requette = "SELECT 
            SUM(f.total) AS total_ventes,
            SUM(mpc.benefice) AS total_benefices
          FROM factures f
          JOIN commandes c ON f.commande_id = c.id
          JOIN methode_produit_commandes mpc ON c.id = mpc.commande_id
          WHERE f.entreprise_id = $entrepriseId";

          return $this->executeSelect($requette);
     }

     public function selectRepartitionPaiements_WW($myarray)
     {
          $entrepriseId = (int)$myarray['WW_entreprise_id'];

          $requette = "SELECT 
            p.type AS mode_paiement,
            SUM(p.montant_payer) AS total_paiements
          FROM paiements p
          JOIN factures f ON p.facture_id = f.id
          WHERE  f.entreprise_id = $entrepriseId
          GROUP BY p.type
          ORDER BY  total_paiements DESC ";

          return $this->executeSelect($requette);
     }

     public function selectEvolutionVentesParJour_WW($myarray)
     {
          $entrepriseId = (int)$myarray['WW_entreprise_id'];
          $mois = date('Y-m'); 

          $requette = "SELECT 
            DATE(p.date) AS jour, 
            SUM(p.montant_payer) AS total_ventes,
            DAY(LAST_DAY(p.date)) AS nombre_jours_dans_mois
          FROM paiements p
          JOIN factures f ON p.facture_id = f.id
          WHERE f.entreprise_id = $entrepriseId
            AND DATE_FORMAT(p.date, '%Y-%m') = '$mois'
          GROUP BY DATE(p.date)
          ORDER BY jour ";

   
     return $this->executeSelect($requette);
     }

     public function selectFactureCommentaires_WW($myarray)
     {
          $factureId = (int)$myarray['WW_facture_id'];
         

          $requette = "SELECT  cf.*, u.prenom, u.nom      
                         FROM commentaires_facture cf
                         JOIN  users u ON cf.utilisateur_id = u.id
                         WHERE facture_id= $factureId";

          return $this->executeSelect($requette);
     }

     public function selectEntrepriseHeaderFooter_WW($myarray)
     {
          $entrepriseId = (int)$myarray['WW_entreprise_id'];
         

          $requette = "SELECT * FROM entreprise_header_footer
                         WHERE entreprise_id= $entrepriseId";

          return $this->executeSelect($requette);
     }

     public function countNumberProductCommanded_WW($myarray)
     {
          $produitId = (int)$myarray['WW_produit_id'];
         

          $requette = "SELECT  p.id AS produit_id, p.designation AS produit_nom,
                               COUNT(mpc.id) AS nombre_commandes
                         FROM  methode_produit_commandes mpc
                         JOIN methode_produits mp ON mpc.methode_produit_id = mp.id
                         JOIN produits p ON mp.produit_id = p.id
                         WHERE p.id= $produitId
                         GROUP BY  p.id, p.designation
                         ORDER BY  nombre_commandes DESC
                          ";

          return $this->executeSelect($requette);
     }

     public function selectFactureTransporteur_WW($myarray)
     {
          $factureId = (int)$myarray['WW_facture_id'];
         
          $requette = "SELECT  * FROM transporteur 
                       WHERE facture_id= $factureId
                       ORDER BY id DESC
                       LIMIT 1 ";

          return $this->executeSelect($requette);
     }

     public function selectConcepteur_WW($myarray)
     {
           $requette = "SELECT  * FROM concepteur";

          return $this->executeSelect($requette);
     }

     public function selectFactureLivreEtNonLivre_WW($myarray)
     {
          $entrepriseId = (int)$myarray['WW_entreprise_id'];
       

          $requette = "SELECT 
                         SUM(CASE WHEN is_delivred = 1 THEN 1 ELSE 0 END) AS factures_livrees,
                         SUM(CASE WHEN is_delivred = 0 THEN 1 ELSE 0 END) AS factures_non_livrees
                      FROM factures 
                      WHERE entreprise_id = $entrepriseId";

   
          return $this->executeSelect($requette);
     }

     public function selectionFactureSupprimeEntreprise_WW($myarray)
     { 
          $dateTimeNow = date('Y-m-d H:i:s');

          $requete = 'SELECT f.*, e.nom AS entreprise_nom, e.logo AS entreprise_logo,
               e.addresse AS entreprise_addresse, e.contact AS entreprise_contact,
               c.telephone AS client_telephone, c.prenom AS client_prenom, c.nom AS client_nom, 
               p.reste_payer,
               CASE 
                    WHEN f.delivered_at IS NULL THEN -1 
                    ELSE DATEDIFF("'.$dateTimeNow.'", f.delivered_at) 
               END AS jours_depuis_livraison
        
               FROM factures AS f
               LEFT JOIN paiements AS p ON f.id = p.facture_id
               LEFT JOIN entreprises AS e ON f.entreprise_id = e.id
               LEFT JOIN clients AS c ON f.client_id = c.id
               WHERE f.entreprise_id = "'.$myarray['WW_entreprise_id'].'"
               AND f.is_deleted = 1
               AND (p.facture_id, p.id) IN (SELECT facture_id, MAX(id) FROM paiements GROUP BY facture_id)
               GROUP BY p.facture_id 
               ORDER BY f.id DESC';

          return $this->executeSelect($requete);
     }

     public function selectPaginationLength_WW($myarray)
     {
          $entrepriseId = (int)$myarray['WW_entreprise_id'];
          $etat =(int) $myarray['WW_etat'];
          $telephone = $myarray['WW_telephone'];
          $requette;


          if($entrepriseId != 0 ){
               $requette = "SELECT CEIL(COUNT(*) / 50) AS total_pages FROM factures
                       WHERE entreprise_id = $entrepriseId AND etat = $etat";
          }
          else{
               $reqSelect = 'SELECT id FROM clients WHERE telephone = "'.$myarray['WW_telephone'].'" ';
               $resultat = $this->executeSelect($reqSelect);
               $data = json_decode($resultat, true); 
     
               $id = isset($data[0]['id']) ? $data[0]['id'] : 0;
               

               $requette = "SELECT CEIL(COUNT(*) / 50) AS total_pages FROM factures
                       WHERE client_id = $id AND etat = $etat ";
          }

         

         return $this->executeSelect($requette);
     }

     public function searchFactureOnDb_WW($myarray)
     { 
          $entrepriseId = (int)$myarray['WW_entreprise_id'];
          $searchText = strtolower(trim($myarray['WW_search_text'])); 
          $etat = (int)$myarray['WW_etat'];
          $userPhone = trim($myarray['WW_user_phone']); 

          $reqSelect = 'SELECT id FROM clients WHERE telephone = "'.$myarray['WW_user_phone'].'" ';
          $resultat = $this->executeSelect($reqSelect);
          $data = json_decode($resultat, true); 
          $id = isset($data[0]['id']) ? $data[0]['id'] : 0;

          $conditionFiltre = ($entrepriseId > 0) ? "f.entreprise_id = $entrepriseId" : "f.client_id = $id";

          $requete = "SELECT f.*, e.nom AS entreprise_nom, e.logo AS entreprise_logo,
                              e.addresse AS entreprise_addresse, e.contact AS entreprise_contact,
                              c.prenom AS client_prenom, c.nom AS client_nom, c.telephone AS client_telephone,
                              CONCAT(c.prenom, ' ', c.nom) AS client_nom_complet
                         FROM factures AS f
                         LEFT JOIN entreprises AS e ON f.entreprise_id = e.id
                         LEFT JOIN clients AS c ON f.client_id = c.id
                         WHERE $conditionFiltre
                         AND f.etat = $etat
                         AND (
                              LOWER(f.numero) LIKE LOWER('%$searchText%') 
                              OR LOWER(e.nom) LIKE LOWER('%$searchText%')
                              OR LOWER(c.telephone) LIKE LOWER('%$searchText%')
                              OR LOWER(CONCAT(c.prenom, ' ', c.nom)) LIKE LOWER('%$searchText%')
                         )
                         ORDER BY f.id DESC ";

          return $this->executeSelect($requete);
     }










     ///////// les deux fonctions problematiques

     public function selectQuantiteLivreeParProduit_WW($myarray)
     {
         $produitId = (int)$myarray['WW_produit_id'];
     
         $requette = "SELECT 
                         p.id AS produit_id,
                         -- Vérifier si le stockage est en carton ou en pièce
                         (SELECT MAX(mp2.methode_id) FROM methode_produits mp2 WHERE mp2.produit_id = p.id) AS type_stockage,
                         
                         -- Quantité livrée en unités (pièces + douzaines converties)
                         SUM(
                             CASE 
                                 WHEN mp.methode_id = 5 THEN mpc.quantite * 12  -- Douzaine -> convertie en unité
                                 WHEN mp.methode_id = 6 THEN 0  -- Ignorer les cartons pour l'affichage en unité
                                 ELSE mpc.quantite  -- Unité
                             END
                         ) AS quantite_livree_unite,
     
                         -- Quantité livrée en cartons (uniquement si le produit est stocké en carton)
                         SUM(
                             CASE 
                                 WHEN mp.methode_id = 6 THEN mpc.quantite  -- Si c'est un carton, on comptabilise
                                 ELSE 0 
                             END
                         ) AS quantite_livree_carton
     
                     FROM methode_produit_commandes mpc
                     JOIN methode_produits mp ON mpc.methode_produit_id = mp.id
                     JOIN produits p ON mp.produit_id = p.id
                     JOIN factures f ON mpc.commande_id = f.commande_id
                     WHERE f.is_delivred = 1 
                     AND p.id = $produitId
                     GROUP BY p.id";
     
         return $this->executeSelect($requette);
     }
     
     public function selectQuantiteNonLivreeParProduit_WW($myarray)
     {
         $produitId = (int)$myarray['WW_produit_id'];
     
         $requette = "SELECT 
                         p.id AS produit_id,
                         -- Vérifier si le stockage est en carton ou en pièce
                         (SELECT MAX(mp2.methode_id) FROM methode_produits mp2 WHERE mp2.produit_id = p.id) AS type_stockage,
                         
                         -- Quantité non livrée en unités (pièces + douzaines converties)
                         SUM(
                             CASE 
                                 WHEN mp.methode_id = 5 THEN mpc.quantite * 12  -- Douzaine -> convertie en unité
                                 WHEN mp.methode_id = 6 THEN 0  -- Ignorer les cartons pour l'affichage en unité
                                 ELSE mpc.quantite  -- Unité
                             END
                         ) AS quantite_livree_unite,
     
                         -- Quantité non livrée en cartons (uniquement si le produit est stocké en carton)
                         SUM(
                             CASE 
                                 WHEN mp.methode_id = 6 THEN mpc.quantite  -- Si c'est un carton, on comptabilise
                                 ELSE 0 
                             END
                         ) AS quantite_livree_carton
     
                     FROM methode_produit_commandes mpc
                     JOIN methode_produits mp ON mpc.methode_produit_id = mp.id
                     JOIN produits p ON mp.produit_id = p.id
                     JOIN factures f ON mpc.commande_id = f.commande_id
                     WHERE f.is_delivred = 0
                     AND p.id = $produitId
                     GROUP BY p.id";
     
         return $this->executeSelect($requette);
     }

      // Editer une entreprise
      public function checkIsEntrepriseNumber_WW($myarray)
      { 
          
           $telephone = $myarray['WW_telephone'];
           $requette = "SELECT CASE
                         WHEN (EXISTS (SELECT 1 FROM entreprises WHERE contact = '$telephone')
                         AND NOT EXISTS (SELECT 1 FROM users WHERE telephone = '$telephone'))
                         THEN 'refuser'
                    ELSE 'passer'
                    END AS resultat_login";
     
           return $this->executeSelect($requette);
      }

      

     
      

    //requette d'insertion et de modifications 
    ///**************************************** */
    
    public function insertionProduct_WW($myarray) {
     $quantite;
     $qpt;
     if ($myarray['WW_qpt'] == "zero") {
          $quantite = $myarray['WW_quantite'];
          $qpt=0;
      } else {
          $quantite = $myarray['WW_quantite'] * $myarray['WW_qpt'];
          $qpt=$myarray['WW_qpt'] ;
      }
   
    
    $requete = 'INSERT INTO produits SET categorie_id = "'.$myarray['WW_categorieID'].'",
      stock_id = "'.$myarray['WW_stockID'].'", 
      quantite = "'.$quantite.'", 
      designation ="'.$myarray['WW_designation'] .'",
      description="'.$myarray['WW_description'].'",
      prix="'.$myarray['WW_prix'].'" ,
      devise="'.$myarray['WW_devise'].'" ,
      image="'.$myarray['WW_image'].'",
      prix_achat= "'.$myarray['WW_prix_achat'].'",
      qte_carton= "'.$qpt.'" ';
     
     
     $this->execute($requete);
      
     $reqSelect= "SELECT id FROM produits
     ORDER BY id DESC
     LIMIT 1";
     $resultat=$this->executeSelect($reqSelect);
     $data = json_decode($resultat, true); 
     $id = $data[0]['id'];

     if($quantite==$myarray['WW_quantite']){
          $req1= ' INSERT INTO methode_produits SET methode_id= "4" ,
          produit_id="'.$id.'",coefficient="1",
          prix="'.$myarray['WW_prix'].'",
          benefice="'.$myarray['WW_prix_achat'].'" ';
     
          $req2= ' INSERT INTO methode_produits SET methode_id= "5" ,
          produit_id="'.$id.'",coefficient="12",
          prix="'.$myarray['WW_prix'] * 12 .'",
          benefice="'.($myarray['WW_prix_achat'] * 12).'"';

          $this->execute($req1);
          $this->execute($req2);
     }
     else {
       
        $req1= ' INSERT INTO methode_produits SET methode_id= "4" ,
          produit_id="'.$id.'",coefficient="1",
          prix="'.(int)($myarray['WW_prix'] / $myarray['WW_qpt']).'",
          benefice="'.(int)($myarray['WW_prix_achat'] / $myarray['WW_qpt']).'"';
     
           
          $req2= ' INSERT INTO methode_produits SET methode_id= "5" ,
          produit_id="'.$id.'",coefficient="12",
          prix="'.(int)(($myarray['WW_prix'] / $myarray['WW_qpt']) * 12).'",
          benefice="'.(int)(($myarray['WW_prix_achat'] / $myarray['WW_qpt']) * 12).'"';
     
          $req3= ' INSERT INTO methode_produits SET methode_id= "6" ,
          produit_id="'.$id.'",coefficient="'.$myarray['WW_qpt'].'",
          prix="'.$myarray['WW_prix'].'",
          benefice="'.$myarray['WW_prix_achat'].'"';
     
           $this->execute($req1);
           $this->execute($req2);
           $this->execute($req3); 
     }
    
          
         
     }

     public function insertionFacture_WW($myarray){
      
         
          $date=date('Y-m-d');
          $req1 ='INSERT INTO commandes SET 
          totale="'.$myarray['WW_totale'].'"
          ,date="'.$date.'" ';
           $this->execute($req1);

           $commentaire= $myarray['WW_commentaire'];

           if (empty($commentaire)) {
              $commentaire=null;
           } else {
               $commentaire= $myarray['WW_commentaire'];
           }

          $reqSelect= 'SELECT id FROM clients WHERE telephone = "'.$myarray['WW_telephone'].'" ';
          $resultat=$this->executeSelect($reqSelect);
          $data = json_decode($resultat, true); 
          $client_id = 0;
          if (empty($data)) {
               $client_id = 0;
           } else {
               $client_id = $data[0]['id'];
           }
         
          
          $reqSelect2= "SELECT id FROM commandes
          ORDER BY id DESC
          LIMIT 1";
          $resultat2=$this->executeSelect($reqSelect2);
          $data2 = json_decode($resultat2, true); 
          $commande_id = $data2[0]['id'];

          $longueur = 2; // La longueur de la chaîne souhaitée
          $octetsAleatoires1 = random_bytes($longueur);
          $chaineAleatoire1 = bin2hex($octetsAleatoires1);

          $octetsAleatoires2 = random_bytes($longueur);
          $chaineAleatoire2 = bin2hex($octetsAleatoires2);


          $test=$chaineAleatoire1 . " - " . $chaineAleatoire2 ;
          $chaineAleatoire=strtoupper($test);
          $determineEtat;
          switch (true) {
               case $myarray['WW_montant']=="none":
                    $determineEtat=0;
                   break;
           
               case $myarray['WW_totale']==$myarray['WW_montant']:
                    $determineEtat=1;
                   break;
           
               default:
                   $determineEtat=0;
                   break;
           }
         

          if ($client_id != 0) {
              $reqFacture='INSERT INTO factures SET 
              client_id="'.$client_id.'",
              commande_id="'.$commande_id.'",
              dernier_paiement="'.$date.'",
              total="'.$myarray['WW_totale'].'",
              etat="'.$determineEtat.'",
              numero="'.$chaineAleatoire.'" ,
              entreprise_id="'.$myarray['WW_entreprise_id'].'" ,
              commentaire="'.$commentaire.'" ';

                $this->execute($reqFacture);

                $reqSelectEntrepriseClient= 'SELECT id FROM entreprise_clients 
                WHERE client_id="'.$client_id.'" AND
               entreprise_id="'.$myarray['WW_entreprise_id'].'"';
              $resultat2=$this->executeSelect($reqSelectEntrepriseClient);
              $eteClientData = json_decode($resultat2, true); 
              $entrepriseClient = 0;
              if (empty($eteClientData)) {
                    $entrepriseClient = 0;
               } else {
                    $entrepriseClient = $data[0]['id'];
               }

               if($entrepriseClient==0){
                    $reqEtClient='INSERT INTO entreprise_clients SET client_id="'.$client_id.'" ,
                    entreprise_id="'.$myarray['WW_entreprise_id'].'" ';
     
                    $this->execute($reqEtClient);
               }
               
           } 
           else {
              $reqClient='INSERT INTO clients SET prenom= "'.$myarray['WW_prenom'].'" ,
              nom= "'.$myarray['WW_nom'].'" ,
              telephone= "'.$myarray['WW_telephone'].'" ,
              addresse= "'.$myarray['WW_addresse'].'" ';
              $this->execute($reqClient);

              $reqSelect2= 'SELECT id FROM clients ORDER BY id DESC LIMIT 1';
              $resultat2=$this->executeSelect($reqSelect2);
              $data2 = json_decode($resultat2, true); 
              $client_id2 = $data2[0]['id'];

              $reqFacture2='INSERT INTO factures SET 
              client_id="'.$client_id2.'",
              commande_id="'.$commande_id.'",
              dernier_paiement="'.$date.'",
              total="'.$myarray['WW_totale'].'",
              etat="'.$determineEtat.'",
              numero="'.$chaineAleatoire.'",
              entreprise_id="'.$myarray['WW_entreprise_id'].'",
              commentaire="'.$commentaire.'" ';

               $this->execute($reqFacture2);

              $reqEtClient2='INSERT INTO entreprise_clients SET client_id="'.$client_id2.'" ,
               entreprise_id="'.$myarray['WW_entreprise_id'].'"';
               
               $this->execute($reqEtClient2);
          }
          $reqSelectIdFacture = 'SELECT id FROM factures ORDER BY id DESC LIMIT 1';
           $resultSelectIdFacture = $this->executeSelect($reqSelectIdFacture);
           $dataFactureId = json_decode($resultSelectIdFacture, true);
           $facture_id = $dataFactureId[0]['id'];

          $montant_payer = $myarray['WW_montant'] == "none" ? 0 : $myarray['WW_montant'];
          $reste=$montant_payer == 0 ? $myarray['WW_totale']:$myarray['WW_totale']- $montant_payer;
          $type = $myarray['WW_type'];
          $details = json_encode($myarray['WW_details']);

          $dateTimeNow = date('Y-m-d H:i:s');

          $reqPaiements = "INSERT INTO paiements SET facture_id=$facture_id, 
           montant_payer=$montant_payer, 
           type='$type', details='$details',
           reste_payer=$reste,
           date='$dateTimeNow' ";
           $this->execute($reqPaiements);

           $reqSelectPaiementId= 'SELECT id FROM paiements ORDER BY id DESC LIMIT 1';
              $resultatGetPaiementId=$this->executeSelect($reqSelectPaiementId);
              $dataGetPaiementId = json_decode($resultatGetPaiementId, true); 
              $paiementId = $dataGetPaiementId[0]['id'];


           $reqInsertHistorisations = 'INSERT INTO historisations SET facture_id="'.$facture_id.'",
            user_id="'.$myarray['WW_user_id'].'",
           statut="1" ,
           commentaire="Création" ,
           montant= "'.$montant_payer.'",
           date= "'.$dateTimeNow.'"  ,
           paiement_id= "'.$paiementId.'"';

          $this->execute($reqInsertHistorisations);
     }

     public function insertionMethodeCommande_WW($myarray)
     {
          $commande_id=(int)$myarray['WW_commande_id'];
         
          if($commande_id <= 0){
               $reqSelect = 'SELECT id FROM commandes ORDER BY id DESC LIMIT 1';
               $resultat = $this->executeSelect($reqSelect);
               $data = json_decode($resultat, true);
               $commande_id = $data[0]['id'];
          }
       
         $reqSelectPrice = 'SELECT benefice FROM methode_produits WHERE id = "'. $myarray['WW_methode_produit_id'] .'" ';
         $result = $this->executeSelect($reqSelectPrice);
         $dataPrice = json_decode($result, true);
         $price = $dataPrice[0]['benefice'];

         $benefice=  $myarray['WW_totale'] - ($myarray['WW_quantite']* $price);
     
         $requette = 'INSERT INTO methode_produit_commandes SET commande_id="' . $commande_id . '",
               methode_produit_id="' . $myarray['WW_methode_produit_id'] . '",
               prix="' . $myarray['WW_prix'] . '" ,
               quantite="' . $myarray['WW_quantite'] . '" ,
               totale="' . $myarray['WW_totale'] . '",
               benefice="'.$benefice.'" ';
               
     
         $insertResult = $this->execute($requette);
     
         // Récupérer l'id du produit associé à la methode_produit_id
         $selectProductQuery = 'SELECT produit_id FROM methode_produits WHERE id = "' . $myarray['WW_methode_produit_id'] . '"';
         $result = $this->executeSelect($selectProductQuery);
         $productData = json_decode($result, true);
         $product_id = $productData[0]['produit_id'];
     
         // Récupérer le coefficient associé à la methode_produit_id
         $selectCoefficientQuery = 'SELECT coefficient FROM methode_produits WHERE id = "' . $myarray['WW_methode_produit_id'] . '"';
         $resultCoefficient = $this->executeSelect($selectCoefficientQuery);
         $coefficientData = json_decode($resultCoefficient, true);
         $coefficient = $coefficientData[0]['coefficient'];
     
         // Mettre à jour la quantité du produit en tenant compte du coefficient
         $updateProductQuery = 'UPDATE produits SET quantite = quantite - ' . ($coefficient * $myarray['WW_quantite']) . ' WHERE id = "' . $product_id . '"';
     
         // Exécuter la mise à jour de la quantité
         $updateResult = $this->execute($updateProductQuery);
     
        
         return $insertResult;
     }

     public function updateMethodeCommande_WW($myarray)
     {
          $commande_id=(int)$myarray['WW_commande_id'];
          $id=(int)$myarray['WW_id'];
         
         $reqSelectPrice = 'SELECT benefice FROM methode_produits WHERE id = "'. $myarray['WW_methode_produit_id'] .'" ';
         $result = $this->executeSelect($reqSelectPrice);
         $dataPrice = json_decode($result, true);
         $price = $dataPrice[0]['benefice'];

         $benefice=  $myarray['WW_totale'] - ($myarray['WW_quantite']* $price);
     
         $requette = 'UPDATE methode_produit_commandes SET 
               methode_produit_id="' . $myarray['WW_methode_produit_id'] . '",
               prix="' . $myarray['WW_prix'] . '" ,
               quantite="' . $myarray['WW_quantite'] . '" ,
               totale="' . $myarray['WW_totale'] . '",
               benefice="'.$benefice.'" ';
               
     
         $insertResult = $this->execute($requette);
     
         // Récupérer l'id du produit associé à la methode_produit_id
         $selectProductQuery = 'SELECT produit_id FROM methode_produits WHERE id = "' . $myarray['WW_methode_produit_id'] . '"';
         $result = $this->executeSelect($selectProductQuery);
         $productData = json_decode($result, true);
         $product_id = $productData[0]['produit_id'];
     
         // Récupérer le coefficient associé à la methode_produit_id
         $selectCoefficientQuery = 'SELECT coefficient FROM methode_produits WHERE id = "' . $myarray['WW_methode_produit_id'] . '"';
         $resultCoefficient = $this->executeSelect($selectCoefficientQuery);
         $coefficientData = json_decode($resultCoefficient, true);
         $coefficient = $coefficientData[0]['coefficient'];
     
         // Mettre à jour la quantité du produit en tenant compte du coefficient
         $updateProductQuery = 'UPDATE produits SET quantite = quantite - ' . ($coefficient * $myarray['WW_quantite']) . ' WHERE id = "' . $product_id . '"';
     
         // Exécuter la mise à jour de la quantité
         $updateResult = $this->execute($updateProductQuery);
         return $insertResult;
     }

     public function insertionMehodeProduitNotInStock_WW($myarray)
     {
          $commande_id=(int)$myarray['WW_commande_id'];

         
          if($commande_id <= 0){
               $reqSelect = 'SELECT id FROM commandes ORDER BY id DESC LIMIT 1';
               $resultat = $this->executeSelect($reqSelect);
               $data = json_decode($resultat, true);
               $commande_id = $data[0]['id'];
          }
         $requette = 'INSERT INTO produit_hors_stock SET commande_id="' . $commande_id . '",
               designation="' . $myarray['WW_designation'] . '",
               methode="' . $myarray['WW_methode'] . '" ,
               prix="' . $myarray['WW_prix'] . '" ,
               quantite="' . $myarray['WW_quantite'] . '",
               totale="'.$myarray['WW_totale'].'",
               devise ="'.$myarray['WW_devise'].'" ';

        return  $this->execute($requette);
     }

     public function updateMehodeProduitNotInStock_WW($myarray)
     {
          $commande_id=(int)$myarray['WW_commande_id'];
          $id=(int)$myarray['WW_id'];
         
         $requette = 'UPDATE  produit_hors_stock SET 
               designation="' . $myarray['WW_designation'] . '",
               methode="' . $myarray['WW_methode'] . '" ,
               prix="' . $myarray['WW_prix'] . '" ,
               quantite="' . $myarray['WW_quantite'] . '",
               totale="'.$myarray['WW_totale'].'" ';

        return  $this->execute($requette);
     }
     
     

   

     public function insertionUser_WW($myarray)
     {
          $requette=' INSERT INTO users SET prenom="'.$myarray['WW_prenom'].'" ,
          nom="'.$myarray['WW_nom'].'" ,
          telephone="'.$myarray['WW_telephone'].'" ,
          addresse="'.$myarray['WW_addresse'].'" ,
          password="'.$myarray['WW_password'].'" ,
          image="'.$myarray['WW_image'].'" ,
          type_user_id="1" ';

          $reqClient=' INSERT INTO clients SET prenom="'.$myarray['WW_prenom'].'" ,
          nom="'.$myarray['WW_nom'].'" ,
          telephone="'.$myarray['WW_telephone'].'" ,
          addresse="'.$myarray['WW_addresse'].'" ';
           
          $this->execute($reqClient);
          
          return $this->execute($requette);
     }

     public function lastStepLogin_WW($myarray)
     {
          $requette=' UPDATE  users SET prenom="'.$myarray['WW_prenom'].'" ,
          nom="'.$myarray['WW_nom'].'" ,
          addresse="'.$myarray['WW_addresse'].'" ,
          image="'.$myarray['WW_image'].'" 
          WHERE telephone = "'.$myarray['WW_telephone'].'" 
          AND is_deleted=0';
          $this->execute($requette);

          $reqClient=' INSERT INTO clients SET prenom="'.$myarray['WW_prenom'].'" ,
          nom="'.$myarray['WW_nom'].'" ,
          telephone="'.$myarray['WW_telephone'].'" ,
          addresse="'.$myarray['WW_addresse'].'" ';
           
          $this->execute($reqClient);

          $returnRequest = 'SELECT users.*, 
                             COALESCE(entreprise_users.entreprise_id, 0) AS entreprise_id, 
                             COALESCE(entreprises.nom, "none") AS entreprise_nom,
                             COALESCE(entreprises.logo, "none") AS entreprise_logo,
                             COALESCE(entreprises.contact, "none") AS entreprise_contact
                      FROM users
                      LEFT JOIN entreprise_users ON users.id = entreprise_users.user_id
                      LEFT JOIN entreprises ON entreprise_users.entreprise_id = entreprises.id
                      WHERE users.telephone="'.$myarray['WW_telephone'].'" 
                      AND is_deleted=0';
      
          return $this->executeSelect($returnRequest);
          
          
     }

     public function newLoginUser_WW($myarray)
    {
    $reqSelect = 'SELECT password FROM users 
    WHERE telephone ="'.$myarray['WW_telephone'].'" 
    AND is_deleted=0 ';
    $resultat = $this->executeSelect($reqSelect);
    $data = json_decode($resultat, true);
    $user_password = isset($data[0]['password']) ? $data[0]['password'] : null;

    if ($user_password !== null) {
        $nombreAleatoire = rand(100000, 999999);

        $firstRequest = 'UPDATE users SET password="'.$nombreAleatoire.'" 
                         WHERE telephone ="'.$myarray['WW_telephone'].'" ';
        $this->execute($firstRequest);

        $firstSelectRequest = 'SELECT telephone, password, 
        prenom from users WHERE telephone ="'.$myarray['WW_telephone'].'"
        AND is_deleted=0 ';
        return  $this->executeSelect($firstSelectRequest);
    } else {
        $nombreAleatoire = rand(100000, 999999);

        $secondRequest = ' INSERT INTO users SET telephone="'.$myarray['WW_telephone'].'" ,
                          password="'.$nombreAleatoire.'" ,
                          type_user_id="1" ';
        $this->execute($secondRequest);

        $secondSelectRequest = 'SELECT telephone, password  from users 
        WHERE telephone ="'.$myarray['WW_telephone'].'" 
        AND is_deleted=0';
        return  $this->executeSelect($secondSelectRequest);
    }
   }


   public function addUserIfAcountDelete_WW($myarray)
    {
        
        $nombreAleatoire = rand(100000, 999999);

        $secondRequest = ' INSERT INTO users SET telephone="'.$myarray['WW_telephone'].'" ,
                          password="'.$nombreAleatoire.'" ,
                          type_user_id="1" ';
        $this->execute($secondRequest);

        $secondSelectRequest = 'SELECT telephone, password  from users 
        WHERE telephone ="'.$myarray['WW_telephone'].'" 
        AND is_deleted=0';
        return  $this->executeSelect($secondSelectRequest);
    
   }

   


     public function createEntreprise_WW($myarray)
     {
         
          $requette=' INSERT INTO entreprises SET nom="'.$myarray['WW_nom_entreprise'].'" ,
          manager="'.$myarray['WW_user_id'].'" ,
          type_entreprise_id="'.$myarray['WW_type_id'].'" ,
          addresse="'.$myarray['WW_addresse'].'" ,
          contact="'.$myarray['WW_contact'].'" ,
          logo="'.$myarray['WW_logo'].'"';
          $this->execute($requette);

          $reqUpdateUser = 'UPDATE users SET type_user_id="3" WHERE id="'.$myarray['WW_user_id'].'"';
          $this->execute($reqUpdateUser);

          $reqGetEntrepriseId = 'SELECT id FROM entreprises ORDER BY id DESC LIMIT 1 ';
          
          $resultGetId = $this->executeSelect($reqGetEntrepriseId);
          $data = json_decode($resultGetId, true);
          $id = $data[0]['id'];

          $requeteEntrepriseUser = 'INSERT INTO entreprise_users SET 
          entreprise_id="'.$id.'",
          user_id="'.$myarray['WW_user_id'].'",
          status="manager"';
          $this->execute($requeteEntrepriseUser);

          $requetteInsertEntreprise='INSERT INTO stocks SET nom="stock principal",
          entreprise_id="'.$id.'"';
          $this->execute($requetteInsertEntreprise);

          $reqHeaderFooter='INSERT INTO entrepreise_header_footer SET
          entreprise_id="'.$id.'"';
          $this->execute($reqHeaderFooter);
          
     }

     
     public function addUser_WW($myarray)
     {
          $nombreAleatoire = rand(1000000, 9999999);

          $requette=' INSERT INTO users SET nom="'.$myarray['WW_nom'].'" ,
          prenom="'.$myarray['WW_prenom'].'" ,
          telephone="'.$myarray['WW_telephone'].'" ,
          addresse="'.$myarray['WW_addresse'].'" ,
          password="123456789" ,
          image="'.$myarray['WW_image'].'" ,
          type_user_id="2" ';
          $this->execute($requette);

          $requeteClient='INSERT INTO clients SET nom="'.$myarray['WW_nom'].'" ,
          prenom="'.$myarray['WW_prenom'].'" ,
          telephone="'.$myarray['WW_telephone'].'" ,
          addresse="'.$myarray['WW_addresse'].'" ';
          $this->execute($requeteClient);


          $reqSelect2= 'SELECT id FROM users ORDER BY id DESC LIMIT 1';
          $resultat2=$this->executeSelect($reqSelect2);
          $data2 = json_decode($resultat2, true); 
          $id = $data2[0]['id'];
          

          $requeteEntrepriseUser = 'INSERT INTO entreprise_users SET 
          entreprise_id="'.$myarray['WW_entreprise_id'].'",
          user_id="'.$id.'",
          status="vendeur"';
          $this->execute($requeteEntrepriseUser);
          
     
     }

     public function updateOneClient_WW($myarray)
     {
          $requeteClient='UPDATE  clients SET nom="'.$myarray['WW_nom'].'" ,
          prenom="'.$myarray['WW_prenom'].'" ,
          telephone="'.$myarray['WW_telephone'].'" ,
          addresse="'.$myarray['WW_addresse'].'" 
          WHERE id="'.$myarray['WW_client_id'].'" ';

          return $this->execute($requeteClient);
     }


     public function createEvent_WW($myarray)
     {

          $requette = 'INSERT INTO evenements SET 
          entreprise_id="'.$myarray['WW_entreprise_id'].'",
          titre="'.$myarray['WW_titre'].'",
          date="'.$myarray['WW_date'].'" ';

          return $this->execute($requette);
      
     }

     public function createStock_WW($myarray)
     {
          $requette = 'INSERT INTO stocks SET 
          entreprise_id="'.$myarray['WW_entreprise_id'].'",
          nom="'.$myarray['WW_nom'].'" ';

          return $this->execute($requette);
      
     }

     public function updateEvent_WW($myarray)
     {
          $requette = 'UPDATE  evenements SET 
          titre="'.$myarray['WW_titre'].'",
          date= "'.$myarray['WW_date'].'" 
          WHERE id= "'.$myarray['WW_event_id'].'" ';

          return $this->execute($requette);
      
     }

     public function deleteEvent_WW($myarray)
     {
          $requette = 'DELETE FROM  evenements  
           WHERE id= "'.$myarray['WW_event_id'].'" ';

          return $this->execute($requette);
      
     }

     public function hideEvent_WW($myarray)
     {
          $requette = 'UPDATE evenements SET is_hide= "'.$myarray['WW_is_hide'].'"
           WHERE id= "'.$myarray['WW_event_id'].'" ';

          return $this->execute($requette);
      
     }

     public function deletingClientForEntreprise_WW($myarray)
     {
          $requette = 'DELETE FROM  entreprise_clients  
          WHERE id= "'.$myarray['WW_entreprise_client_id'].'" '; 
          
         return $this->execute($requette);
     }

     public function deleteEmploye_WW($myarray)
     {
          $requette = 'DELETE FROM  users  
          WHERE id= "'.$myarray['WW_employe_id'].'" ';
          
          $req2 = 'DELETE FROM  entreprise_users  
          WHERE user_id= "'.$myarray['WW_employe_id'].'" '; 
          $this->execute($req2);

         return $this->execute($requette);
     }

     public function deleteStock_WW($myarray)
     {
          $requette = 'UPDATE produits SET stock_id= "'.$myarray['WW_migrated_id'].'"
          WHERE stock_id= "'.$myarray['WW_deleted_id'].'" ';
          $this->execute($requette); 

           $req2 = 'DELETE FROM  stocks  
           WHERE id= "'.$myarray['WW_deleted_id'].'"'; 
          

           return $this->execute($req2);
     }

     public function updateStock_WW($myarray)
     {
          $requette = 'UPDATE stocks SET nom= "'.$myarray['WW_new_name'].'"
          WHERE id= "'.$myarray['WW_update_id'].'" ';
       
            return $this->execute($requette);
     }

     public function deleteFacture_WW($myarray)
     {
          $requette = 'DELETE FROM factures WHERE id=  "'.$myarray['WW_facture_id'].'" ';

          $reqCommande=  'DELETE FROM commandes WHERE id=  "'.$myarray['WW_commande_id'].'" ';
          $this->execute($reqCommande);

          $reqMethodeProduitCommande=  'DELETE FROM methode_produit_commandes WHERE 
               commande_id=  "'.$myarray['WW_commande_id'].'" ';
          $this->execute($reqMethodeProduitCommande);

            return $this->execute($requette);
     }

     public function restoreFacture_WW($myarray)
     {
          $requette = 'UPDATE factures SET is_deleted = 0 
           WHERE id=  "'.$myarray['WW_facture_id'].'" ';
          return $this->execute($requette);
     }

     public function deleteproduit_WW($myarray)
     {
          $requette = 'DELETE FROM produits WHERE id=  "'.$myarray['WW_produit_id'].'" ';

          $req2 = 'DELETE FROM methode_produits WHERE produit_id=  "'.$myarray['WW_produit_id'].'" ';
          $this->execute($req2);
          
          return $this->execute($requette);
     }

     public function updateProduit_WW($myarray)
     {
          $quantite;
          $qpt;
          if ($myarray['WW_qpt'] == "zero") {
               $quantite = $myarray['WW_quantite'];
               $qpt=0;
           } else {
               $quantite = $myarray['WW_quantite'] * $myarray['WW_qpt'];
               $qpt=$myarray['WW_qpt'] ;
           }
        
         
         $requete = 'UPDATE  produits SET categorie_id = "'.$myarray['WW_categorieID'].'",
           stock_id = "'.$myarray['WW_stockID'].'", 
           quantite = "'.$quantite.'", 
           designation ="'.$myarray['WW_designation'] .'",
           description="'.$myarray['WW_description'].'",
           prix="'.$myarray['WW_prix'].'" ,
           devise="'.$myarray['WW_devise'].'" ,
           image="'.$myarray['WW_image'].'",
           prix_achat= "'.$myarray['WW_prix_achat'].'",
           qte_carton= "'.$qpt.'" 
           WHERE id= "'.$myarray['WW_produit_id'].'" ';
          
          if($quantite==$myarray['WW_quantite']){
               $req1= ' UPDATE  methode_produits SET coefficient="1",
               prix="'.$myarray['WW_prix'].'",
               benefice="'.$myarray['WW_prix_achat'].'" 
               WHERE produit_id="'.$myarray['WW_produit_id'].'" AND methode_id= "4" ';
          
               $req2= ' UPDATE methode_produits SET coefficient="12",
               prix="'.$myarray['WW_prix'] * 12 .'",
               benefice="'.($myarray['WW_prix_achat'] * 12).'" 
               WHERE produit_id="'.$myarray['WW_produit_id'].'" AND methode_id= "5" ';

               $req3= ' DELETE FROM methode_produits
                WHERE produit_id="'.$myarray['WW_produit_id'].'" AND methode_id= "6" ';
               
     
               $this->execute($req1);
               $this->execute($req2);
               $this->execute($req3);
          }
          else {
            
             $req1= ' UPDATE methode_produits SET coefficient="1",
               prix="'.(int)($myarray['WW_prix'] / $myarray['WW_qpt']).'",
               benefice="'.(int)($myarray['WW_prix_achat'] / $myarray['WW_qpt']).'" 
               WHERE produit_id="'.$myarray['WW_produit_id'].'" AND methode_id= "4" ';
          
                
               $req2= ' UPDATE methode_produits SET coefficient="12",
               prix="'.(int)(($myarray['WW_prix'] / $myarray['WW_qpt']) * 12).'",
               benefice="'.(int)(($myarray['WW_prix_achat'] / $myarray['WW_qpt']) * 12).'" 
               WHERE produit_id="'.$myarray['WW_produit_id'].'" AND methode_id= "5" ';
          
               $req3= ' UPDATE methode_produits SET coefficient="'.$myarray['WW_qpt'].'",
               prix="'.$myarray['WW_prix'].'",
               benefice="'.$myarray['WW_prix_achat'].'" 
               WHERE produit_id="'.$myarray['WW_produit_id'].'" AND methode_id= "6" ' ;
          
                $this->execute($req1);
                $this->execute($req2);
                $this->execute($req3); 
          }

          return $this->execute($requete);
         
     }

     public function updateUser_WW($myarray)
     {
          $requette = 'UPDATE users SET prenom= "'.$myarray['WW_prenom'].'",
          nom= "'.$myarray['WW_nom'].'", addresse= "'.$myarray['WW_addresse'].'" ,
          image= "'.$myarray['WW_image'].'" 
          WHERE id= "'.$myarray['WW_user_id'].'" ';

          $reqClientNumber= 'SELECT telephone FROM users
          WHERE id= "'.$myarray['WW_user_id'].'"';
          $result=$this->executeSelect($reqClientNumber);
          $dataEvent = json_decode($result, true); 
          $telephone= $dataEvent[0]['telephone'];

          $reqClient = 'UPDATE clients SET prenom= "'.$myarray['WW_prenom'].'",
            nom= "'.$myarray['WW_nom'].'", addresse= "'.$myarray['WW_addresse'].'" 
            WHERE telephone= "'.$telephone.'" ';
          

             $this->execute($reqClient);
       
            return $this->execute($requette);
     }

     public function changeNumber_WW($myarray)
     {
          $requette = 'UPDATE users SET telephone= "'.$myarray['WW_telephone'].'"
           WHERE id= "'.$myarray['WW_user_id'].'" ';
       
            return $this->execute($requette);
     }

   
        public function addProduitForEvent_WW($myarray) {
         
          $reqEvent= "SELECT id FROM evenements
          ORDER BY id DESC
          LIMIT 1";
          $resultEvent=$this->executeSelect($reqEvent);
          $dataEvent = json_decode($resultEvent, true); 
          $id_event= $dataEvent[0]['id'];

        $requeteEventProduit = 'INSERT INTO produit_evenements SET produit_id = "'.$myarray['WW_produit_id'].'",
          evenement_id = "'.$id_event.'" ';
          return $this->execute($requeteEventProduit);
                   
        } 

     public function insertionMethodeCommandeEvent_WW($myarray)
     {
         $reqSelect = 'SELECT id FROM commandes ORDER BY id DESC LIMIT 1';
         $resultat = $this->executeSelect($reqSelect);
         $data = json_decode($resultat, true);
         $commande_id = $data[0]['id'];

         $reqSelectPrice = 'SELECT benefice FROM methode_produits WHERE id = "'. $myarray['WW_methode_produit_id'] .'" ';
         $result = $this->executeSelect($reqSelectPrice);
         $dataPrice = json_decode($result, true);
         $price = $dataPrice[0]['benefice'];

         $benefice= $myarray['WW_totale'] - ($myarray['WW_quantite']* $price);
     
         $requette = 'INSERT INTO methode_produit_commandes SET commande_id="' . $commande_id . '",
               methode_produit_id="' . $myarray['WW_methode_produit_id'] . '",
               prix="' . $myarray['WW_prix'] . '" ,
               quantite="' . $myarray['WW_quantite'] . '" ,
               totale="' . $myarray['WW_totale'] . '",
               benefice = "'.$benefice. '"';
     
         $insertResult = $this->execute($requette);
     
         // Récupérer l'id du produit associé à la methode_produit_id
         $selectProductQuery = 'SELECT produit_id FROM methode_produits WHERE id = "' . $myarray['WW_methode_produit_id'] . '"';
         $result = $this->executeSelect($selectProductQuery);
         $productData = json_decode($result, true);
         $product_id = $productData[0]['produit_id'];
     
         // Récupérer le coefficient associé à la methode_produit_id
         $selectCoefficientQuery = 'SELECT coefficient FROM methode_produits WHERE id = "' . $myarray['WW_methode_produit_id'] . '"';
         $resultCoefficient = $this->executeSelect($selectCoefficientQuery);
         $coefficientData = json_decode($resultCoefficient, true);
         $coefficient = $coefficientData[0]['coefficient'];
     
         return $insertResult;
     }


     public function insertionFactureEvent_WW($myarray){
          $date=date('Y-m-d');
          $req1 ='INSERT INTO commandes SET 
          totale="'.$myarray['WW_totale'].'"
          ,date="'.$date.'" ';

           $this->execute($req1);
           
          $commentaire="Facture créée à partir d'un événement";
          $reqSelect= 'SELECT id FROM clients WHERE telephone = "'.$myarray['WW_telephone'].'" ';
         
          $resultat=$this->executeSelect($reqSelect);
          $data = json_decode($resultat, true); 
          $client_id = $data[0]['id'];

          $reqSelect2= "SELECT id FROM commandes
          ORDER BY id DESC
          LIMIT 1";
          $resultat2=$this->executeSelect($reqSelect2);
          $data2 = json_decode($resultat2, true); 
          $commande_id = $data2[0]['id'];

          $longueur = 2; // La longueur de la chaîne souhaitée
          $octetsAleatoires1 = random_bytes($longueur);
          $chaineAleatoire1 = bin2hex($octetsAleatoires1);

          $octetsAleatoires2 = random_bytes($longueur);
          $chaineAleatoire2 = bin2hex($octetsAleatoires2);

          $test=$chaineAleatoire1 . " - " . $chaineAleatoire2 ;
          $chaineAleatoire=strtoupper($test);
          $determineEtat;
          switch (true) {
               case $myarray['WW_montant']=="none":
                    $determineEtat=0;
                   break;
           
               case $myarray['WW_totale']==$myarray['WW_montant']:
                    $determineEtat=1;
                   break;
           
               default:
                   $determineEtat=0;
                   break;
           }
         
          if ($client_id != null) {
              $reqFacture='INSERT INTO factures SET 
              client_id="'.$client_id.'",
              commande_id="'.$commande_id.'",
              dernier_paiement="'.$date.'",
              total="'.$myarray['WW_totale'].'",
              etat="'.$determineEtat.'",
              numero="'.$chaineAleatoire.'" ,
              entreprise_id="'.$myarray['WW_entreprise_id'].'",
              on_event="'.$myarray['WW_event_id'].'" ,
              commentaire ="'.$commentaire.'"  ';

                $this->execute($reqFacture);

                $reqSelectEntrepriseClient= 'SELECT id FROM entreprise_clients 
                WHERE client_id="'.$client_id.'" AND
               entreprise_id="'.$myarray['WW_entreprise_id'].'"';
              $resultat2=$this->executeSelect($reqSelectEntrepriseClient);
              $eteClientData = json_decode($resultat2, true); 
              $entrepriseClient = 0;
              if (empty($eteClientData)) {
                    $entrepriseClient = 0;
               } else {
                    $entrepriseClient = $data[0]['id'];
               }

               if($entrepriseClient==0){
                    $reqEtClient='INSERT INTO entreprise_clients SET client_id="'.$client_id.'" ,
                    entreprise_id="'.$myarray['WW_entreprise_id'].'" ';
     
                    $this->execute($reqEtClient);
               } 

           } 
           else {
              $reqClient='INSERT INTO clients SET prenom= "'.$myarray['WW_prenom'].'" ,
              nom= "'.$myarray['WW_nom'].'" ,
              telephone= "'.$myarray['WW_telephone'].'" ,
              addresse= "'.$myarray['WW_addresse'].'" ';
              $this->execute($reqClient);

              $reqSelect2= 'SELECT id FROM clients ORDER BY id DESC LIMIT 1';
              $resultat2=$this->executeSelect($reqSelect2);
              $data2 = json_decode($resultat2, true); 
              $client_id2 = $data2[0]['id'];

              $reqFacture2='INSERT INTO factures SET 
              client_id="'.$client_id2.'",
              commande_id="'.$commande_id.'",
              dernier_paiement="'.$date.'",
              total="'.$myarray['WW_totale'].'",
              etat="'.$determineEtat.'",
              numero="'.$chaineAleatoire.'",
              entreprise_id="'.$myarray['WW_entreprise_id'].'" ,
              on_event="'.$myarray['WW_event_id'].'",
              commentaire ="'.$commentaire.'"  ';

               $this->execute($reqFacture2);

              $reqEtClient2='INSERT INTO entreprise_clients SET client_id="'.$client_id2.'" ,
               entreprise_id="'.$myarray['WW_entreprise_id'].'"';
               
               $this->execute($reqEtClient2);
          }

           $reqSelectIdFacture = 'SELECT id FROM factures ORDER BY id DESC LIMIT 1';
           $resultSelectIdFacture = $this->executeSelect($reqSelectIdFacture);
           $dataFactureId = json_decode($resultSelectIdFacture, true);
           $factureId = $dataFactureId[0]['id'];

          $details = json_encode("{}") ;
          $reste=$myarray['WW_totale'];
          $dateTimeNow = date('Y-m-d H:i:s');

          $reqInsertPaiements = "INSERT INTO paiements SET facture_id=$factureId,
          montant_payer=0,
          details='$details',
          reste_payer=$reste,
          date='$dateTimeNow' ";
          $this->execute($reqInsertPaiements);

          $entrepriseId=(int)$myarray['WW_entreprise_id'];

          $reqSelectManagerId = "SELECT manager FROM entreprises 
          WHERE id=$entrepriseId
          ORDER BY id DESC LIMIT 1";
          $resultSelectManager = $this->executeSelect($reqSelectManagerId);
          $dataManagerId = json_decode($resultSelectManager, true);
          $managerId = $dataManagerId[0]['manager'];

          $reqSelectPaiementId= 'SELECT id FROM paiements ORDER BY id DESC LIMIT 1';
          $resultatGetPaiementId=$this->executeSelect($reqSelectPaiementId);
          $dataGetPaiementId = json_decode($resultatGetPaiementId, true); 
          $paiementId = $dataGetPaiementId[0]['id'];

          $reqInsertHistorisations = "INSERT INTO historisations 
          SET facture_id=$factureId,
            user_id=$managerId,
           statut=1 ,
           commentaire='Création' ,
           montant=0,
           date='$dateTimeNow' ,
           paiement_id=$paiementId ";

          $this->execute($reqInsertHistorisations);
     
     }

     public function updateProduitListForEventFacture_WW($myarray) {

          $reqSelect = 'SELECT methode_produit_id FROM methode_produit_commandes WHERE id= "'.$myarray['WW_commande_id'].'" ';
          $resultat = $this->executeSelect($reqSelect);
          $data = json_decode($resultat, true);
          $id = $data[0]['methode_produit_id'];

         $reqSelectPrice = 'SELECT benefice FROM methode_produits WHERE id = "'.$id.'" ';
         $result = $this->executeSelect($reqSelectPrice);
         $dataPrice = json_decode($result, true);
         $price = $dataPrice[0]['benefice'];

         $benefice= $myarray['WW_total'] - ($myarray['WW_quantite']* $price) ;

       $requette = 'UPDATE  methode_produit_commandes SET prix = "'.$myarray['WW_prix'].'",
          totale = "'.$myarray['WW_total'].'" , quantite = "'.$myarray['WW_quantite'].'",
          benefice="'. $benefice.'"
          WHERE id= "'.$myarray['WW_commande_id'].'" ';
          return $this->execute($requette);
                   
     }

     public function updateTotaleForFactureEvent_WW($myarray) {
          
          $requette = 'UPDATE  factures SET total = "'.$myarray['WW_total'].'"
                    WHERE id= "'.$myarray['WW_facture_id'].'" ';
          return $this->execute($requette);
                      
     }

     public function validateAdjustedFacture_WW($myarray) {
         
          $factureId=(int)$myarray['WW_facture_id'];
          $userId=(int)$myarray['WW_user_id'];
          $totale=(int)$myarray['WW_totale'];
          $details = json_encode("{}") ;
          $dateTimeNow = date('Y-m-d H:i:s');

            $reqInsertIntoPaiements = "INSERT INTO paiements SET facture_id=$factureId,
            montant_payer=0,
            details='$details',
            reste_payer=$totale,
            date='$dateTimeNow' ";
            
            $this->execute($reqInsertIntoPaiements);
          
          $reqSelectPaiementId= 'SELECT id FROM paiements ORDER BY id DESC LIMIT 1';
          $resultatGetPaiementId=$this->executeSelect($reqSelectPaiementId);
          $dataGetPaiementId = json_decode($resultatGetPaiementId, true); 
          $paiementId = $dataGetPaiementId[0]['id'];

          $reqInsertHistorisations = "INSERT INTO historisations 
          SET facture_id=$factureId,
          user_id=$userId,
           statut=4 ,
          commentaire='Validation' ,
          montant= 0,
          date='$dateTimeNow' ,
          paiement_id= $paiementId ";

          $this->execute($reqInsertHistorisations);
  

         $requette = 'UPDATE  factures SET on_event = 0
            WHERE id= "'.$myarray['WW_facture_id'].'" ';
             return $this->execute($requette);
     }

     public function adjusteFactureOnly_WW($myarray) {
         
          $factureId=(int)$myarray['WW_facture_id'];
          $userId=(int)$myarray['WW_user_id'];
          $totale=(int)$myarray['WW_totale'];
          $details = json_encode("{}") ;
          $dateTimeNow = date('Y-m-d H:i:s');

            $reqInsertIntoPaiements = "INSERT INTO paiements SET facture_id=$factureId,
            montant_payer=0,
            details='$details',
            reste_payer=$totale,
            date='$dateTimeNow' ";
            $this->execute($reqInsertIntoPaiements);

            $reqSelectPaiementId= 'SELECT id FROM paiements ORDER BY id DESC LIMIT 1';
            $resultatGetPaiementId=$this->executeSelect($reqSelectPaiementId);
            $dataGetPaiementId = json_decode($resultatGetPaiementId, true); 
            $paiementId = $dataGetPaiementId[0]['id'];

            $reqInsertHistorisations = "INSERT INTO historisations 
            SET facture_id=$factureId,
            user_id=$userId,
            statut=3 ,
            commentaire='Ajustement' ,
            montant= 0 ,
            date='$dateTimeNow',
            paiement_id=$paiementId ";

            return $this->execute($reqInsertHistorisations);
     }


     public function deleteUserAcount_WW($myarray)
     {
          $requette = 'UPDATE users SET is_deleted=1
          WHERE id= "'.$myarray['WW_user_id'].'" ';
       
            return $this->execute($requette);
     }

     public function deliverFacture_WW($myarray)
     {
          $dateTimeNow = date('Y-m-d H:i:s');
          
          $reqSelectRestePayer = 'SELECT reste_payer FROM paiements 
                                   WHERE facture_id="'.$myarray['WW_facture_id'].'"
                                   ORDER BY id DESC LIMIT 1';
          $resultRestePayer = $this->executeSelect($reqSelectRestePayer);
          $dataRestePayer = json_decode($resultRestePayer, true);
          $restePayer = $dataRestePayer[0]['reste_payer'];

          $details = json_encode("{}") ;
          $factureId=(int)$myarray['WW_facture_id'];

          $reqInsertIntoPaiements = "INSERT INTO paiements SET facture_id=$factureId,
          montant_payer=0,
          details='$details',
          reste_payer=$restePayer,
          date='$dateTimeNow' ";
          
           $this->execute($reqInsertIntoPaiements);

           $reqSelectPaiementId= 'SELECT id FROM paiements ORDER BY id DESC LIMIT 1';
           $resultatGetPaiementId=$this->executeSelect($reqSelectPaiementId);
           $dataGetPaiementId = json_decode($resultatGetPaiementId, true); 
           $paiementId = $dataGetPaiementId[0]['id'];

           $requetteHistorisations = 'INSERT INTO historisations SET 
          facture_id="'.$myarray['WW_facture_id'].'",
          user_id="'.$myarray['WW_user_id'].'",
          statut=5,
          commentaire="Livraison",
          montant=0,
          date="'.$dateTimeNow.'" ,
          paiement_id="'.$paiementId.'"';
          
          $this->execute($requetteHistorisations);

          $requette = 'UPDATE factures SET is_delivred=1,
          delivered_at = "'.$dateTimeNow.'" 
          WHERE id= "'.$myarray['WW_facture_id'].'" ';
       
            return $this->execute($requette);
     }

     public function cancelFacture_WW($myarray)
     {
          $dateTimeNow = date('Y-m-d H:i:s');

          $reqSelectRestePayer = 'SELECT reste_payer FROM paiements 
                                   WHERE facture_id="'.$myarray['WW_facture_id'].'"
                                   ORDER BY id DESC LIMIT 1';
          $resultRestePayer = $this->executeSelect($reqSelectRestePayer);
          $dataRestePayer = json_decode($resultRestePayer, true);
          $restePayer = $dataRestePayer[0]['reste_payer'];

          $details = json_encode("{}") ;
          $factureId=(int)$myarray['WW_facture_id'];

          $reqInsertIntoPaiements = "INSERT INTO paiements SET facture_id=$factureId,
          montant_payer=0,
          details='$details',
          reste_payer=$restePayer,
          date='$dateTimeNow' ";
          
          $this->execute($reqInsertIntoPaiements);

          $reqSelectPaiementId= 'SELECT id FROM paiements ORDER BY id DESC LIMIT 1';
          $resultatGetPaiementId=$this->executeSelect($reqSelectPaiementId);
          $dataGetPaiementId = json_decode($resultatGetPaiementId, true); 
          $paiementId = $dataGetPaiementId[0]['id'];

          $requetteHistorisations = 'INSERT INTO historisations SET 
          facture_id="'.$myarray['WW_facture_id'].'",
          user_id="'.$myarray['WW_user_id'].'",
          statut=6,
          commentaire="Annulation",
          montant=0,
          date= "'.$dateTimeNow.'" ,
          paiement_id="'.$paiementId.'"';
          
          $this->execute($requetteHistorisations);

          $requette = 'UPDATE factures SET is_canceled=1
          WHERE id= "'.$myarray['WW_facture_id'].'" ';
       
          return $this->execute($requette);
     }

     public function updateProduitQuantityAfterCancel_WW($myarray)
     { 
          $quantity = (int)$myarray['WW_quantity'];
          $coefficient = (int)$myarray['WW_coefficient'];
          $qc = $quantity * $coefficient;
    
          $requette = 'UPDATE produits SET 
               quantite = quantite + ' . $qc . ' 
               WHERE id = "' . (int)$myarray['WW_produit_id'] . '"';
    
          return $this->execute($requette);
     }


     //////////les réquettes de la version 2 de l'application ***********//////
     // Editer une entreprise
     public function editEntreprise_WW($myarray)
     { 
          $entrepriseId = (int)$myarray['WW_entreprise_id'];
          $typeEntrepriseId = (int)$myarray['WW_type_entreprise_id'];
          $nom = $myarray['WW_nom'];
          $adresse = $myarray['WW_adresse'];
          $contact = $myarray['WW_contact'];
          $image = $myarray['WW_image'];

          $requette = "UPDATE entreprises SET 
                       nom='$nom',addresse='$adresse',
                       logo='$image',
                       type_entreprise_id=$typeEntrepriseId,
                       contact='$contact' 
                       WHERE id=$entrepriseId ";
    
          return $this->execute($requette);
     }

     public function addPaiement_WW($myarray)
     { 
          $totale = (int)$myarray['WW_totale'];
          $type = $myarray['WW_type'];
          $details =json_encode($myarray['WW_details']);
          $montant = (int)$myarray['WW_montant'];
          $factureId =(int)$myarray['WW_facture_id'];
      

          if($factureId==0){
           $reqSelectIdFacture = 'SELECT id FROM factures ORDER BY id DESC LIMIT 1';
           $resultSelectIdFacture = $this->executeSelect($reqSelectIdFacture);
           $dataFactureId = json_decode($resultSelectIdFacture, true);
           $factureId = $dataFactureId[0]['id'];
          }
          
          $reste=$totale-$montant;
     
          if($reste==0){
               $reqUpdateEtatFacture="UPDATE factures set etat = 1
                                    WHERE id=$factureId";
                $this->execute($reqUpdateEtatFacture);
          }
         
          $dateTimeNow = date('Y-m-d H:i:s');
       
          $requette = "INSERT INTO paiements SET facture_id=$factureId,
          montant_payer=$montant,
          type='$type',
          details='$details',
          reste_payer=$reste,
          date='$dateTimeNow' ";
            $this->execute($requette);

          $reqSelectPaiementId= 'SELECT id FROM paiements ORDER BY id DESC LIMIT 1';
          $resultatGetPaiementId=$this->executeSelect($reqSelectPaiementId);
          $dataGetPaiementId = json_decode($resultatGetPaiementId, true); 
          $paiementId = $dataGetPaiementId[0]['id'];

          $reqInsertHistorisations = 'INSERT INTO historisations SET facture_id="'.$factureId.'",
                    user_id="'.$myarray['WW_user_id'].'",
                    statut="2" ,
                    commentaire="Paiement" ,
                    montant= "'.$montant.'",
                    date="'.$dateTimeNow.'",
                    paiement_id= "'.$paiementId.'"';

           return $this->execute($reqInsertHistorisations);
        
     }

     public function updateFacture_WW($myarray)
     { 
          $totale = (int)$myarray['WW_totale'];
          $type = $myarray['WW_type'];
          $details =json_encode($myarray['WW_details']);
          $montant = (int)$myarray['WW_montant'];
          $factureId =(int)$myarray['WW_facture_id'];
          $montantDejaPayer =(int)$myarray['WW_montant_deja_payer'];

          $reqQuetteTotalePaiements= "SELECT SUM(montant_payer) AS total_paiements
                                 FROM paiements WHERE facture_id = $factureId";
        
          $resultTotalPaiement=$this->executeSelect($reqQuetteTotalePaiements);
          $dataGetTotalPaiement = json_decode($resultTotalPaiement, true); 
          $montantDejaPayer = $dataGetTotalPaiement[0]['total_paiements'];

          $reste=$totale-$montantDejaPayer;
     
          
               $reqUpdateEtatFacture="UPDATE factures set total = $totale
                                    WHERE id=$factureId";
                $this->execute($reqUpdateEtatFacture);
          
         
          $dateTimeNow = date('Y-m-d H:i:s');

          $requette = "INSERT INTO paiements SET facture_id=$factureId,
          montant_payer=0,
          type='$type',
          details='$details',
          reste_payer=$reste,
          date='$dateTimeNow' ";

          $this->execute($requette);

          $reqSelectPaiementId= 'SELECT id FROM paiements ORDER BY id DESC LIMIT 1';
          $resultatGetPaiementId=$this->executeSelect($reqSelectPaiementId);
          $dataGetPaiementId = json_decode($resultatGetPaiementId, true); 
          $paiementId = $dataGetPaiementId[0]['id'];

          $reqInsertHistorisations = 'INSERT INTO historisations SET facture_id="'.$factureId.'",
                    user_id="'.$myarray['WW_user_id'].'",
                    statut="7" ,
                    commentaire="Modification" ,
                    montant= "0",
                    date="'.$dateTimeNow.'",
                    paiement_id= "'.$paiementId.'"';

           return $this->execute($reqInsertHistorisations);
          
         
     }

     public function souscrire_WW($myarray)
     { 
        
          $souscriptionId = (int)$myarray['WW_souscription_id'];
          $entrepriseID =(int)$myarray['WW_entreprise_id'];

          
          $dateTimeNow = date('Y-m-d H:i:s');
          $dateTimeNextYear = date('Y-m-d H:i:s', strtotime('+1 year'));
       

          $requette = "INSERT INTO souscriptions_entreprises SET 
          entreprise_id=$entrepriseID,
          souscription_id=$souscriptionId,
          date_debut='$dateTimeNow',
          date_fin='$dateTimeNextYear' ";
          

          return $this->execute($requette);
     }


     public function addHistoriqueStock_WW($myarray)
     { 
        
          $realisateurId = (int)$myarray['WW_realisateur_id'];
          $quantite =(int)$myarray['WW_quantite'];
          $nouvelleQuantite =(int)$myarray['WW_nouvelle_quantite'];
          $prix =(int)$myarray['WW_prix'];
          $stock =(int)$myarray['WW_stock'];
          $stockMigration =(int)$myarray['WW_stock_migration'];
          $numeroAction =(int)$myarray['WW_numero_action'];
          $produitId = (int)$myarray['WW_produit_id'];

          if($numeroAction === 1){
               $reqSelectProduitID= 'SELECT id FROM produits ORDER BY id DESC LIMIT 1';
               $resultatGetProduitId=$this->executeSelect($reqSelectProduitID);
               $dataGetProduitId = json_decode($resultatGetProduitId, true); 

               $produitId = $dataGetProduitId[0]['id'];
          }
         
          $type_operation = "Ajout";
          switch ($numeroAction) {
               case 1:
                    $type_operation= "Ajout";
               break;

               case 2:
                    $type_operation= "Modification";
               break;

               case 3:
                    $type_operation= "Supression Stock";
               break;

               case 4:
                    $type_operation= "Facturation";
               break;

               case 5:
                    $type_operation= "Supression produit";
               break;
               default:
                    $type_operation= "Ajout";
               break;
          }

          $requette = "INSERT INTO historique_stocks SET 
          type_operation='$type_operation',
          numero_action=$numeroAction,
          produit_id=$produitId,
          stock=$stock,
          stock_migration=$stockMigration,
          quantite_ancienne=$quantite,
          quantite_nouvelle=$nouvelleQuantite,
          prix=$prix,
          realisateur_id=$realisateurId";

          return $this->execute($requette);
     }


     public function addCommentaireForFacture_WW($myarray)
     { 
        
          $factureId = (int)$myarray['WW_facture_id'];
          $typeActionNumber =(int)$myarray['WW_type_action'];
          $commentaire =$myarray['WW_commentaire'];
          $userId =(int)$myarray['WW_user_id'];
         

          if($factureId === 0){
               $reqGetFactureID= 'SELECT id FROM factures ORDER BY id DESC LIMIT 1';
               $resultGetFactureId=$this->executeSelect($reqGetFactureID);
               $dataGetFactureId = json_decode($resultGetFactureId, true); 

               $factureId = $dataGetFactureId[0]['id'];
          }
         
          $typeAction = "Création";
          switch ($typeActionNumber) {
               case 1:
                    $typeAction= "Création";
               break;

               case 2:
                    $typeAction= "Annulation";
               break;

               case 3:
                    $typeAction= "Modification";
               break;

               default:
                    $typeAction= "Création";
               break;
          }

          $requette = "INSERT INTO commentaires_facture SET 
          facture_id=$factureId,
          type_action='$typeAction',
          commentaire='$commentaire',
          utilisateur_id=$userId ";

          return $this->execute($requette);
     }

     public function applyHeaderFooterModification_WW($myarray)
     { 
        
          $id = (int)$myarray['WW_id'];
          $headerImage =$myarray['WW_header_image'];
          $footerImage =$myarray['WW_footer_image'];

          $requette = "UPDATE  entreprise_header_footer SET 
                         header='$headerImage',
                         footer='$footerImage'
                       WHERE id = $id ";
          

          return $this->execute($requette);
     }

     public function activateHeaderFooter_WW($myarray)
     { 
        
          $id = (int)$myarray['WW_id'];
          $isActivate = (int)$myarray['WW_is_activate'];

       
          $requette = "UPDATE  entreprise_header_footer SET 
                          is_activate= $isActivate
                       WHERE id = $id ";
          

          return $this->execute($requette);
     }


     public function addFactureLivreur_WW($myarray)
     { 
        
          $factureId = (int)$myarray['WW_facture_id'];
          $prenom = $myarray['WW_prenom'];
          $nom = $myarray['WW_nom'];
          $contact = $myarray['WW_contact'];
          $adresse = $myarray['WW_adresse'];

       
          $requette = "INSERT INTO transporteur SET 
                          prenom= '$prenom',
                          nom= '$nom',
                          contact= '$contact',
                          facture_id= $factureId,
                          adresse= '$adresse' ";
          

          return $this->execute($requette);
     }

     public function updateFactureLivreur_WW($myarray)
     { 
        
          $transporteurId = (int)$myarray['WW_transporteur_id'];
          $prenom = $myarray['WW_prenom'];
          $nom = $myarray['WW_nom'];
          $contact = $myarray['WW_contact'];
          $adresse = $myarray['WW_adresse'];

       
          $requette = "UPDATE   transporteur SET 
                          prenom= '$prenom',
                          nom= '$nom',
                          contact= '$contact',
                          adresse= '$adresse' 
                          WHERE id = $transporteurId ";
          

          return $this->execute($requette);
     }


     public function updatePaiement_WW($myarray)
     { 
          $ancienMontant = (int)$myarray['WW_ancien_montant'];
          $nouveauMontant = (int)$myarray['WW_nouveau_montant'];
          $nouveauDetails = json_encode($myarray['WW_nouveau_details']);
          $nouveauType = $myarray['WW_nouveau_type'];
          $factureId =(int)$myarray['WW_facture_id'];
          $reste =(int)$myarray['WW_reste'];
          $id =(int)$myarray['WW_paiement_id'];

          $diff = $nouveauMontant - $ancienMontant;

          if ($diff > 0) {
               $reste += $diff; 
          }
          elseif ($diff < 0) {
               $reste -= abs($diff);  
          }
          else{
               $reste =(int)$myarray['WW_reste'];
          }

     
          if($reste==0){
               $reqUpdateEtatFacture="UPDATE factures set etat = 1
                                    WHERE id=$factureId";
                $this->execute($reqUpdateEtatFacture);
          }
         
          $dateTimeNow = date('Y-m-d H:i:s');
       
          $requette = "UPDATE  paiements SET
           nouveau_type='$nouveauType',
           nouveau_details='$nouveauDetails',
           nouveau_montant = $nouveauMontant,
           reste_payer = $reste
           WHERE id = $id ";
          return $this->execute($requette);

        
     }


     public function mettreFactureEnCorbeille_WW($myarray)
     { 
        
          $factureId = (int)$myarray['WW_facture_id'];
          $dateTimeNow = date('Y-m-d H:i:s');

          $requette = "UPDATE factures SET 
                          is_deleted= 1,
                          deleted_at= '$dateTimeNow'
                          WHERE id = $factureId ";
          
          return $this->execute($requette);
     }


     /// Les requêtes pour la gestion des recus ////////////
     // Dans lib/model/guard_api.php

     public function addRecu_WW($myarray) {
          $date = date('Y-m-d H:i:s');
          $chaineAleatoire = $this->generateRandomString();
          
          $reqRecu = "INSERT INTO recus SET 
          client_id = '{$myarray['WW_client_id']}',
          entreprise_id = '{$myarray['WW_entreprise_id']}',
          date_creation = '$date',
          numero = '$chaineAleatoire',
          montant = '{$myarray['WW_montant']}',
          type = '{$myarray['WW_type']}',
          description = '{$myarray['WW_description']}',
          periode = '{$myarray['WW_periode']}',
          adresse = '{$myarray['WW_adresse']}',
          objet = '{$myarray['WW_objet']}'";
          
          return $this->execute($reqRecu);
     }
     
     public function selectionRecus_WW($myarray) {
          $entrepriseId = (int)$myarray['WW_entreprise_id'];
          $index = (int)$myarray['WW_index'];
          $limit = 50;
          $offset = ($index - 1) * $limit;
     
          $requete = "SELECT r.*, e.nom AS entreprise_nom, e.logo AS entreprise_logo,
                    e.addresse AS entreprise_addresse, e.contact AS entreprise_contact,
                    c.telephone AS client_telephone, c.prenom AS client_prenom, c.nom AS client_nom
                    FROM recus r
                    LEFT JOIN entreprises e ON r.entreprise_id = e.id
                    LEFT JOIN clients c ON r.client_id = c.id
                    WHERE r.entreprise_id = $entrepriseId
                    AND r.is_deleted = 0
                    ORDER BY r.id DESC
                    LIMIT $limit OFFSET $offset";
     
          return $this->executeSelect($requete);
     }
     
     public function getRecuById_WW($myarray) {
          $recuId = (int)$myarray['WW_recu_id'];
          
          $requete = "SELECT r.*, e.nom AS entreprise_nom, e.logo AS entreprise_logo,
                    e.addresse AS entreprise_addresse, e.contact AS entreprise_contact,
                    c.telephone AS client_telephone, c.prenom AS client_prenom, c.nom AS client_nom
                    FROM recus r
                    LEFT JOIN entreprises e ON r.entreprise_id = e.id
                    LEFT JOIN clients c ON r.client_id = c.id
                    WHERE r.id = $recuId
                    AND r.is_deleted = 0";
     
          return $this->executeSelect($requete);
     }
     
     public function deleteRecu_WW($myarray) {
          $recuId = (int)$myarray['WW_recu_id'];
          $date = date('Y-m-d H:i:s');
          
          $requete = "UPDATE recus SET 
                    is_deleted = 1,
                    deleted_at = '$date'
                    WHERE id = $recuId";
                    
          return $this->execute($requete);
     }

}