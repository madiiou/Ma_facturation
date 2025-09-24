import 'package:flutter/material.dart';
import 'package:winnastock/model/SendRequest.dart';
import '../engine/interface/Observer.dart';
import '../engine/interface/Observateur.dart';

class Model extends Observer with ChangeNotifier {
  late SendRequest senderRequest;

  late Observateur vueOberver;

  String current_image = "DEFAULT_IMG";
  String current_imageBase64 = "";

  Model() {
    senderRequest = SendRequest(this);
  }

  sendImageEdit(String pathimg, String tagprocess) {
    if (current_image != "DEFAULT_IMG") {
      try {
        String nameImage = current_image.split('/').last;
        senderRequest.senderImgPost(
            "/WWEngine/Controleurs/AddImage_WW.php",
            {
              "imagenamebase64": current_imageBase64,
              "imageextention": nameImage.split('.').last,
              "imagebasename":
                  "${nameImage.substring(0, nameImage.indexOf("."))}_",
              "registerpathimg": pathimg,
              "WWmdulo": "USER",
              "WW_act": "addImageBack"
            },
            tagprocess);
        current_imageBase64 = "";
        current_image = "DEFAULT_IMG";
      } catch (e) {
        /* print("error->");
        print(e);*/
      }
    }
  }

  Future<bool> insertionProduct(
      Observateur obs,
      String categorieID,
      String stockID,
      String quantite,
      String designation,
      String description,
      String prix,
      String qpt,
      String devise,
      String image,
      String prixAchat) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    String qptApi = qpt == "0" ? "zero" : qpt;

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_categorieID": categorieID,
        "WW_stockID": stockID,
        "WW_quantite": quantite,
        "WW_designation": designation,
        "WW_description": description,
        "WW_prix": prix,
        "WW_qpt": qptApi,
        "WW_devise": devise,
        "WW_image": image,
        "WW_prix_achat": prixAchat,
        "WWmdulo": "USER",
        "WW_act": "insertionProduct"
      },
      "tag_INSERTION_PRODUCT_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> insertionFacture(
    Observateur obs,
    String totale,
    String prenom,
    String nom,
    String telephone,
    String addresse,
    String montant,
    String entrepriseID,
    String userId,
    String details,
    String type,
    String commentaire,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_totale": totale,
        "WW_prenom": prenom,
        "WW_nom": nom,
        "WW_telephone": telephone,
        "WW_addresse": addresse,
        "WW_montant": montant,
        "WW_entreprise_id": entrepriseID,
        "WW_user_id": userId,
        "WW_details": details,
        "WW_type": type,
        "WW_commentaire": commentaire,
        "WWmdulo": "USER",
        "WW_act": "insertionFacture"
      },
      "tag_INSERTION_FACTURE_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> insertionMethodeCommande(
    Observateur obs,
    String methodeProduitId,
    String prix,
    String quantite,
    String totale,
    String commandeId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_methode_produit_id": methodeProduitId,
        "WW_prix": prix,
        "WW_quantite": quantite,
        "WW_totale": totale,
        "WW_commande_id": commandeId,
        "WWmdulo": "USER",
        "WW_act": "insertionMethodeCommande"
      },
      "tag_INSERTION_METHODE_COMMANDE_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> insertionMehodeProduitNotInStock(
    Observateur obs,
    String designation,
    String methode,
    String prix,
    String quantite,
    String totale,
    String commandeId,
    String devise,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_designation": designation,
        "WW_methode": methode,
        "WW_prix": prix,
        "WW_quantite": quantite,
        "WW_totale": totale,
        "WW_commande_id": commandeId,
        "WW_devise": devise,
        "WWmdulo": "USER",
        "WW_act": "insertionMehodeProduitNotInStock"
      },
      "tag_INSERTION_METHODE_PRODUIT_NOT_IN_STOCK_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> updateMethodeCommande(
    Observateur obs,
    String methodeProduitId,
    String prix,
    String quantite,
    String totale,
    String commandeId,
    String id,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_methode_produit_id": methodeProduitId,
        "WW_prix": prix,
        "WW_quantite": quantite,
        "WW_totale": totale,
        "WW_commande_id": commandeId,
        "WW_id": id,
        "WWmdulo": "USER",
        "WW_act": "updateMethodeCommande"
      },
      "tag_UPDATE_METHODE_COMMANDE_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> updateMehodeProduitNotInStock(
    Observateur obs,
    String designation,
    String methode,
    String prix,
    String quantite,
    String totale,
    String commandeId,
    String id,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_designation": designation,
        "WW_methode": methode,
        "WW_prix": prix,
        "WW_quantite": quantite,
        "WW_totale": totale,
        "WW_commande_id": commandeId,
        "WW_id": id,
        "WWmdulo": "USER",
        "WW_act": "updateMehodeProduitNotInStock"
      },
      "tag_UPDATE_METHODE_PRODUIT_NOT_IN_STOCK_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> insertionUser(
    Observateur obs,
    String prenom,
    String nom,
    String telephone,
    String addresse,
    String password,
    String image,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_prenom": prenom,
        "WW_nom": nom,
        "WW_telephone": telephone,
        "WW_addresse": addresse,
        "WW_password": password,
        "WW_image": image,
        "WWmdulo": "USER",
        "WW_act": "insertionUser"
      },
      "tag_INSERTION_USER_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> lastStepLogin(Observateur obs, String prenom, String nom,
      String telephone, String addresse, String image) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_prenom": prenom,
        "WW_nom": nom,
        "WW_telephone": telephone,
        "WW_addresse": addresse,
        "WW_image": image,
        "WWmdulo": "USER",
        "WW_act": "lastStepLogin"
      },
      "tag_LAST_STEP_LOGIN",
      isselectedRequest: true,
    );

    return response;
  }

  Future<bool> createEntreprise(
    Observateur obs,
    String userId,
    String nom,
    String typeID,
    String addresse,
    String contact,
    String logo,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_user_id": userId,
        "WW_nom_entreprise": nom,
        "WW_type_id": typeID,
        "WW_addresse": addresse,
        "WW_contact": contact,
        "WW_logo": logo,
        "WWmdulo": "USER",
        "WW_act": "createEntreprise"
      },
      "tag_CREATE_ENTREPRISE_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> addUser(
    Observateur obs,
    String nom,
    String prenom,
    String telephone,
    String addresse,
    String entrepriseID,
    String image,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_nom": nom,
        "WW_prenom": prenom,
        "WW_telephone": telephone,
        "WW_addresse": addresse,
        "WW_entreprise_id": entrepriseID,
        "WW_image": image,
        "WWmdulo": "USER",
        "WW_act": "addUser"
      },
      "tag_ADD_USER_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> updateOneClient(
    Observateur obs,
    String nom,
    String prenom,
    String telephone,
    String addresse,
    String id,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_nom": nom,
        "WW_prenom": prenom,
        "WW_telephone": telephone,
        "WW_addresse": addresse,
        "WW_client_id": id,
        "WWmdulo": "USER",
        "WW_act": "updateOneClient"
      },
      "tag_UPDATE_ONE_CLIENT_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> createEvent(
    Observateur obs,
    String titre,
    String date,
    String entrepriseID,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_titre": titre,
        "WW_date": date,
        "WW_entreprise_id": entrepriseID,
        "WWmdulo": "USER",
        "WW_act": "createEvent"
      },
      "tag_CREATE_EVENT_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> createStock(
    Observateur obs,
    String nom,
    String entrepriseID,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_nom": nom,
        "WW_entreprise_id": entrepriseID,
        "WWmdulo": "USER",
        "WW_act": "createStock"
      },
      "tag_CREATE_STOCK_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> updateEvent(
    Observateur obs,
    String date,
    String titre,
    String eventID,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_date": date,
        "WW_titre": titre,
        "WW_event_id": eventID,
        "WWmdulo": "USER",
        "WW_act": "updateEvent"
      },
      "tag_UPDATE_EVENTAPI",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> deleteEvent(
    Observateur obs,
    String eventID,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_event_id": eventID,
        "WWmdulo": "USER",
        "WW_act": "deleteEvent",
      },
      "tag_DELETE_EVENT_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> hideEvent(
    Observateur obs,
    String eventID,
    String isHide,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_event_id": eventID,
        "WW_is_hide": isHide,
        "WWmdulo": "USER",
        "WW_act": "hideEvent",
      },
      "tag_HIDE_EVENT",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> deletingClientForEntreprise(
    Observateur obs,
    String entrepriseClientID,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_entreprise_client_id": entrepriseClientID,
        "WWmdulo": "USER",
        "WW_act": "deletingClientForEntreprise"
      },
      "tag_DELETE_CLIENT_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> deleteEmploye(
    Observateur obs,
    String employeId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_employe_id": employeId,
        "WWmdulo": "USER",
        "WW_act": "deleteEmploye"
      },
      "tag_DELETE_EMPLOYE_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> deleteStock(
    Observateur obs,
    String deletedStockID,
    String migratedStockId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_deleted_id": deletedStockID,
        "WW_migrated_id": migratedStockId,
        "WWmdulo": "USER",
        "WW_act": "deleteStock"
      },
      "tag_DELETE_STOCK_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> updateStock(
    Observateur obs,
    String updatedStockId,
    String newName,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_update_id": updatedStockId,
        "WW_new_name": newName,
        "WWmdulo": "USER",
        "WW_act": "updateStock"
      },
      "tag_UPDATE_STOCK_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> deleteFacture(
    Observateur obs,
    String factureId,
    String commandeID,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_facture_id": factureId,
        "WW_commande_id": commandeID,
        "WWmdulo": "USER",
        "WW_act": "deleteFacture"
      },
      "tag_DELETE_FACTURE_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> restoreFacture(
    Observateur obs,
    String factureId,
    String commandeID,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_facture_id": factureId,
        "WW_commande_id": commandeID,
        "WWmdulo": "USER",
        "WW_act": "restoreFacture"
      },
      "tag_RESTORE_FACTURE",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> deleteproduit(
    Observateur obs,
    String produitID,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_produit_id": produitID,
        "WWmdulo": "USER",
        "WW_act": "deleteproduit"
      },
      "tag_DELETE_PRODUIT_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> updateProduit(
      Observateur obs,
      String produitID,
      String categorieId,
      String stockId,
      String quantite,
      String designation,
      String description,
      String prix,
      String qpt,
      String devise,
      String image,
      String prixAchat) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    String qptApi = qpt == "0" ? "zero" : qpt;
    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_produit_id": produitID,
        "WW_categorieID": categorieId,
        "WW_stockID": stockId,
        "WW_quantite": quantite,
        "WW_designation": designation,
        "WW_description": description,
        "WW_prix": prix,
        "WW_qpt": qptApi,
        "WW_devise": devise,
        "WW_image": image,
        "WW_prix_achat": prixAchat,
        "WWmdulo": "USER",
        "WW_act": "updateProduit"
      },
      "tag_UPDATE_PRODUIT_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> updateUser(
    Observateur obs,
    String userID,
    String prenom,
    String nom,
    String addresse,
    String image,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_user_id": userID,
        "WW_prenom": prenom,
        "WW_nom": nom,
        "WW_addresse": addresse,
        "WW_image": image,
        "WWmdulo": "USER",
        "WW_act": "updateUser"
      },
      "tag_UPDATE_USER_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> changeNumber(
    Observateur obs,
    String userID,
    String telephone,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_user_id": userID,
        "WW_telephone": telephone,
        "WWmdulo": "USER",
        "WW_act": "changeNumber"
      },
      "tag_CHANGE_NUMBER_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> addProduitForEvent(
    Observateur obs,
    String produitID,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_produit_id": produitID,
        "WWmdulo": "USER",
        "WW_act": "addProduitForEvent"
      },
      "tag_ADD_PRODUIT_EVENEMENT_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> insertionMethodeCommandeEvent(
    Observateur obs,
    String methodeProduitId,
    String prix,
    String quantite,
    String totale,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_methode_produit_id": methodeProduitId,
        "WW_prix": prix,
        "WW_quantite": quantite,
        "WW_totale": totale,
        "WWmdulo": "USER",
        "WW_act": "insertionMethodeCommandeEvent"
      },
      "tag_INSERTION_METHODE_COMMANDE_EVENT_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> insertionFactureEvent(
    Observateur obs,
    String totale,
    String prenom,
    String nom,
    String telephone,
    String addresse,
    String montant,
    String entrepriseID,
    String eventID,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_totale": totale,
        "WW_prenom": prenom,
        "WW_nom": nom,
        "WW_telephone": telephone,
        "WW_addresse": addresse,
        "WW_montant": montant,
        "WW_entreprise_id": entrepriseID,
        "WW_event_id": eventID,
        "WWmdulo": "USER",
        "WW_act": "insertionFactureEvent"
      },
      "tag_INSERTION_FACTURE_EVENT_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> updateProduitListForEventFacture(
    Observateur obs,
    String commandeId,
    String prix,
    String total,
    String quantite,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_commande_id": commandeId,
        "WW_prix": prix,
        "WW_total": total,
        "WW_quantite": quantite,
        "WWmdulo": "USER",
        "WW_act": "updateProduitListForEventFacture"
      },
      "tag_UPDATE_PRODUIT_LIST_FOR_EVENT_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> updateTotaleForFactureEvent({
    required Observateur obs,
    required String factureID,
    required String total,
    required String userID,
    String useHistorisation = "0",
  }) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_facture_id": factureID,
        "WW_total": total,
        "WW_user_id": userID,
        "WW_use_historisation": useHistorisation,
        "WWmdulo": "USER",
        "WW_act": "updateTotaleForFactureEvent"
      },
      "tag_UPDATE_TOTALE_FOR_FACTURE_EVENT_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> validateAdjustedFacture(
    Observateur obs,
    String factureID,
    String userId,
    String totale,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_facture_id": factureID,
        "WW_user_id": userId,
        "WW_totale": totale,
        "WWmdulo": "USER",
        "WW_act": "validateAdjustedFacture"
      },
      "tag_VALIDATE_ADUJSTED_FACTURE_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> adjusteFactureOnly(
    Observateur obs,
    String factureID,
    String userId,
    String totale,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_facture_id": factureID,
        "WW_user_id": userId,
        "WW_totale": totale,
        "WWmdulo": "USER",
        "WW_act": "adjusteFactureOnly"
      },
      "tag_ADUJSTED_FACTURE_API",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> loginUser(
    Observateur obs,
    String telephone,
    String password,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_telephone": telephone,
        "WW_password": password,
        "WWmdulo": "USER",
        "WW_act": "loginUser"
      },
      "tag_LOGIN_USER_API",
      isselectedRequest: true,
    );

    return response;
  }

  Future<bool> secondStepLoginUser(
    Observateur obs,
    String telephone,
    String password,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_telephone": telephone,
        "WW_password": password,
        "WWmdulo": "USER",
        "WW_act": "secondStepLoginUser"
      },
      "tag_SECOND_STEP_LOGIN_USER_API",
      isselectedRequest: true,
    );

    return response;
  }

  Future<bool> deleteUserAcount(
    Observateur obs,
    String userId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {"WW_user_id": userId, "WWmdulo": "USER", "WW_act": "deleteUserAcount"},
      "tag_DELETE_USER_ACCOUNT",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> newLoginUser(
    Observateur obs,
    String telephone,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {"WW_telephone": telephone, "WWmdulo": "USER", "WW_act": "newLoginUser"},
      "tag_NEW_LOGIN_USER_API",
      isselectedRequest: true,
    );

    return response;
  }

  Future<bool> addUserIfAcountDelete(
    Observateur obs,
    String telephone,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_telephone": telephone,
        "WWmdulo": "USER",
        "WW_act": "addUserIfAcountDelete"
      },
      "tag_ADD_USER_IF_ACCOUNT_DELETE",
      isselectedRequest: true,
    );

    return response;
  }

  Future<bool> deliverFacture(
      Observateur obs, String factureId, String userId) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_facture_id": factureId,
        "WW_user_id": userId,
        "WWmdulo": "USER",
        "WW_act": "deliverFacture"
      },
      "tag_LIVRER_UNE_FACTURE",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> cancelFacture(
      Observateur obs, String factureId, String userId) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_facture_id": factureId,
        "WW_user_id": userId,
        "WWmdulo": "USER",
        "WW_act": "cancelFacture"
      },
      "tag_ANNULER_UNE_FACTURE",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> updateProduitQuantityAfterCancel(
    Observateur obs,
    String produitId,
    String quantity,
    String coefficient,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/CREDProduct_WW.php",
      {
        "WW_produit_id": produitId,
        "WW_quantity": quantity,
        "WW_coefficient": coefficient,
        "WWmdulo": "USER",
        "WW_act": "updateProduitQuantityAfterCancel"
      },
      "tag_UPDATE_PRODUCT_QUANTITY_AFTER_CANCEL",
      isselectedRequest: false,
    );

    return response;
  }

  ////**************************les fonctions de la v2 de l'application  ****/

  Future<bool> editEntreprise(
    Observateur obs,
    String nom,
    String adresse,
    String contact,
    String typeEntrepriseId,
    String image,
    String entrepriseID,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_nom": nom,
        "WW_adresse": adresse,
        "WW_contact": contact,
        "WW_type_entreprise_id": typeEntrepriseId,
        "WW_image": image,
        "WW_entreprise_id": entrepriseID,
        "WWmdulo": "USER",
        "WW_act": "editEntreprise"
      },
      "tag_EDIT_ENTREPRISE",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> addPaiement(
    Observateur obs,
    String totale,
    String montant,
    String type,
    String details,
    String factureId,
    String userId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_totale": totale,
        "WW_type": type,
        "WW_details": details,
        "WW_montant": montant,
        "WW_facture_id": factureId,
        "WW_user_id": userId,
        "WWmdulo": "USER",
        "WW_act": "addPaiement"
      },
      "tag_ADD_PAIEMENT",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> updateFacture(
    Observateur obs,
    String totale,
    String montant,
    String type,
    String details,
    String factureId,
    String userId,
    String montantDejaPayer,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_totale": totale,
        "WW_type": type,
        "WW_details": details,
        "WW_montant": montant,
        "WW_facture_id": factureId,
        "WW_user_id": userId,
        "WW_montant_deja_payer": montantDejaPayer,
        "WWmdulo": "USER",
        "WW_act": "updateFacture"
      },
      "tag_UPDATE_FACTURE",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> souscrire(
    Observateur obs,
    String entrepriseID,
    String souscriptionId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_entreprise_id": entrepriseID,
        "WW_souscription_id": souscriptionId,
        "WWmdulo": "USER",
        "WW_act": "souscrire"
      },
      "tag_SOUSCRIRE",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> addHistoriqueStock({
    required Observateur obs,
    required String realisateurId,
    required String quantite,
    required String nouvelleQuantite,
    required String prix,
    required String stock,
    required String stockMigration,
    required String numeroAction,
    required String produitId,
  }) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_realisateur_id": realisateurId,
        "WW_quantite": quantite,
        "WW_nouvelle_quantite": nouvelleQuantite,
        "WW_prix": prix,
        "WW_stock": stock,
        "WW_stock_migration": stockMigration,
        "WW_numero_action": numeroAction,
        "WW_produit_id": produitId,
        "WWmdulo": "USER",
        "WW_act": "addHistoriqueStock"
      },
      "tag_ADD_HISTORIQUE_STOCK",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> addCommentaireForFacture(
    Observateur obs,
    String factureId,
    String typeAction,
    String commentaire,
    String userId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_facture_id": factureId,
        "WW_type_action": typeAction,
        "WW_commentaire": commentaire,
        "WW_user_id": userId,
        "WWmdulo": "USER",
        "WW_act": "addCommentaireForFacture"
      },
      "tag_ADD_COMMENTAIRE_FACTURE",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> applyHeaderFooterModification(
    Observateur obs,
    String id,
    String headerImage,
    String footerImage,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_id": id,
        "WW_header_image": headerImage,
        "WW_footer_image": footerImage,
        "WWmdulo": "USER",
        "WW_act": "applyHeaderFooterModification"
      },
      "tag_APPLY_HEADER_FOOTER_MODIFICATION",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> activateHeaderFooter(
      Observateur obs, String id, String isActivate) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_id": id,
        "WW_is_activate": isActivate,
        "WWmdulo": "USER",
        "WW_act": "activateHeaderFooter",
      },
      "tag_ACTIVATE_HEADER_FOOTER",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> addFactureLivreur(
    Observateur obs,
    String factureId,
    String prenom,
    String nom,
    String contact,
    String adresse,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_facture_id": factureId,
        "WW_prenom": prenom,
        "WW_nom": nom,
        "WW_contact": contact,
        "WW_adresse": adresse,
        "WWmdulo": "USER",
        "WW_act": "addFactureLivreur",
      },
      "tag_ADD_FACTURE_LIVREUR",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> updateFactureLivreur(
    Observateur obs,
    String transporteurId,
    String prenom,
    String nom,
    String contact,
    String adresse,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_transporteur_id": transporteurId,
        "WW_prenom": prenom,
        "WW_nom": nom,
        "WW_contact": contact,
        "WW_adresse": adresse,
        "WWmdulo": "USER",
        "WW_act": "updateFactureLivreur",
      },
      "tag_UPDATE_FACTURE_LIVREUR",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> updatePaiement(
    Observateur obs,
    String ancienMontant,
    String nouveauMontant,
    String nouveauType,
    String nouveauDetails,
    String reste,
    String factureId,
    String paiementId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_ancien_montant": ancienMontant,
        "WW_nouveau_montant": nouveauMontant,
        "WW_nouveau_type": nouveauType,
        "WW_nouveau_details": nouveauDetails,
        "WW_facture_id": factureId,
        "WW_reste": factureId,
        "WW_paiement_id": paiementId,
        "WWmdulo": "USER",
        "WW_act": "updatePaiement"
      },
      "tag_UPDATE_PAIEMENT",
      isselectedRequest: false,
    );

    return response;
  }

  Future<bool> mettreFactureEnCorbeille(
    Observateur obs,
    String factureId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);

    bool response = await senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_facture_id": factureId,
        "WWmdulo": "USER",
        "WW_act": "mettreFactureEnCorbeille"
      },
      "tag_METTRE_FACTURE_EN_CORBEILLE",
      isselectedRequest: false,
    );

    return response;
  }

//les fonctions de seletions
  selectionProduct(Observateur obs, String entrepriseId) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_entreprise_id": entrepriseId,
          "WW_selectprod": "SELDCTIONPRODUIT",
          "WWmdulo": "USER",
          "WW_act": "selectionProduct"
        },
        "tag_SELECTION_PRODUCT_API",
        isselectedRequest: true);
  }

  selectAllProduct(Observateur obs, String entrepriseId) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_entreprise_id": entrepriseId,
          "WW_selectprod": "selectAllProduct",
          "WWmdulo": "USER",
          "WW_act": "selectAllProduct"
        },
        "tag_SELECTION_ALL_PRODUCT_API",
        isselectedRequest: true);
  }

  selectionDevise(Observateur obs) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_selectionDevise": "selectionDevise",
          "WWmdulo": "USER",
          "WW_act": "selectionDevise"
        },
        "tag_SELECTION_DEVISE_API",
        isselectedRequest: true);
  }

  selectionCategorie(Observateur obs) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_selectCategorie": "SELECTIONCATEGORIE",
          "WWmdulo": "USER",
          "WW_act": "selectionCategorie"
        },
        "tag_SELECTION_CATEGORIE_API",
        isselectedRequest: true);
  }

  selectionTypeEntreprise(Observateur obs) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_selectionTypeEntreprise": "selectionTypeEntreprise",
          "WWmdulo": "USER",
          "WW_act": "selectionTypeEntreprise"
        },
        "tag_SELECTION_TYPE_ENTREPRISE_API",
        isselectedRequest: true);
  }

  selectionEntreprise(Observateur obs, String entrepriseId) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_selectionEntreprise": "selectionEntreprise",
          "WW_entreprise_id": entrepriseId,
          "WWmdulo": "USER",
          "WW_act": "selectionEntreprise"
        },
        "tag_SELECTION_ENTREPRISE_API",
        isselectedRequest: true);
  }

  selectionCategorieEntreprise(Observateur obs, String entrepriseId) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_entreprise_id": entrepriseId,
          "WW_selectionCategorieEntreprise": "selectionCategorieEntreprise",
          "WWmdulo": "USER",
          "WW_act": "selectionCategorieEntreprise"
        },
        "tag_SELECTION_CATEGORIE_ENTREPRISE_API",
        isselectedRequest: true);
  }

  SelectionProduitMethode(Observateur obs, String entrepriseID) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_entreprise_id": entrepriseID,
          "WW_SelectionProduitMethode": "SELECTIONPRODUITMETHODE",
          "WWmdulo": "USER",
          "WW_act": "SelectionProduitMethode"
        },
        "tag_SELECTION_PRODUIT_METHODE_API",
        isselectedRequest: true);
  }

  selectionFacture({
    required Observateur obs,
    required String entreprise_id,
    required String index,
    String isOnMobile = "0",
  }) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_entreprise_id": entreprise_id,
          "WW_index": index,
          "WW_is_on_mobile": isOnMobile,
          "WW_selectionFacture": "selectionFacture",
          "WWmdulo": "USER",
          "WW_act": "selectionFacture"
        },
        "tag_SELECTION_FACTURE_API",
        isselectedRequest: true);
  }

  selectionFactureRegler({
    required Observateur obs,
    required String entreprise_id,
    required String index,
    String isOnMobile = "0",
  }) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_entreprise_id": entreprise_id,
          "WW_index": index,
          "WW_is_on_mobile": isOnMobile,
          "WW_selectionFactureRegler": "selectionFactureRegler",
          "WWmdulo": "USER",
          "WW_act": "selectionFactureRegler"
        },
        "tag_SELECTION_FACTURE_REGLER_API",
        isselectedRequest: true);
  }

  selectionFactureUser({
    required Observateur obs,
    required String telephone,
    required String index,
    String isOnMobile = "0",
  }) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_user_id": telephone,
          "WW_index": index,
          "WW_is_on_mobile": isOnMobile,
          "WW_selectionFactureUser": "selectionFactureUser",
          "WWmdulo": "USER",
          "WW_act": "selectionFactureUser"
        },
        "tag_SELECTION_FACTURE_USER_API",
        isselectedRequest: true);
  }

  selectionFactureReglerUser({
    required Observateur obs,
    required String telephone,
    required String index,
    String isOnMobile = "0",
  }) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_user_id": telephone,
          "WW_index": index,
          "WW_is_on_mobile": isOnMobile,
          "WW_selectionFactureReglerUser": "selectionFactureReglerUser",
          "WWmdulo": "USER",
          "WW_act": "selectionFactureReglerUser"
        },
        "tag_SELECTION_FACTURE_REGLER_USER_API",
        isselectedRequest: true);
  }

  selectionFactureDetails(Observateur obs, String id) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_facture_id": id,
          "WW_selectionFactureDetails": "selectionFactureDetails",
          "WWmdulo": "USER",
          "WW_act": "selectionFactureDetails"
        },
        "tag_SELECTION_FACTURE_DETAILS_API",
        isselectedRequest: true);
  }

  selectionFactureDetailsForProductNotInStock(Observateur obs, String id) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_facture_id": id,
          "WW_selectionFactureDetailsForProductNotInStock":
              "selectionFactureDetailsForProductNotInStock",
          "WWmdulo": "USER",
          "WW_act": "selectionFactureDetailsForProductNotInStock"
        },
        "tag_SELECTION_FACTURE_DETAILS_PRODUCT_NOT_IN_STOCK_API",
        isselectedRequest: true);
  }

  selectionFactureBenefices(Observateur obs, String id) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_facture_id": id,
          "WW_selectionFactureBenefices": "selectionFactureBenefices",
          "WWmdulo": "USER",
          "WW_act": "selectionFactureBenefices"
        },
        "tag_SELECTION_FACTURE_BENEFICE_API",
        isselectedRequest: true);
  }

  selectionFactureClient(Observateur obs, String id) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_facture_id": id,
          "WW_selectionFactureClient": "selectionFactureClient",
          "WWmdulo": "USER",
          "WW_act": "selectionFactureClient"
        },
        "tag_SELECTION_FACTURE_CLIENT_API",
        isselectedRequest: true);
  }

  selectionEvenement(Observateur obs) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_selectionEvenement": "selectionEvenement",
          "WWmdulo": "USER",
          "WW_act": "selectionEvenement"
        },
        "tag_SELECTION_EVENEMENTS_API",
        isselectedRequest: true);
  }

  selectAllEvent(Observateur obs) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_selectionEvenement": "selectAllEvent",
          "WWmdulo": "USER",
          "WW_act": "selectAllEvent"
        },
        "tag_SELECT_ALL_EVENT_API",
        isselectedRequest: true);
  }

  selectionEvenementEntreprise(Observateur obs, String entrepriseId) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_entreprise_id": entrepriseId,
          "WW_selectionEvenementEntreprise": "selectionEvenementEntreprise",
          "WWmdulo": "USER",
          "WW_act": "selectionEvenementEntreprise"
        },
        "tag_SELECTION_EVENEMENTS_ENTREPRISE_API",
        isselectedRequest: true);
  }

  selectionStocs(Observateur obs, String entrepriseId) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_entreprise_id": entrepriseId,
          "WW_selectionStocs": "selectionStocs",
          "WWmdulo": "USER",
          "WW_act": "selectionStocs"
        },
        "tag_SELECTION_STOCKS_API",
        isselectedRequest: true);
  }

  selectionEmployesEntreprise(Observateur obs, String entrepriseId) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_entreprise_id": entrepriseId,
          "WW_selectionEmployesEntreprise": "selectionEmployesEntreprise",
          "WWmdulo": "USER",
          "WW_act": "selectionEmployesEntreprise"
        },
        "tag_SELECTION_EMPLOYES_ENTREPRISE_API",
        isselectedRequest: true);
  }

  selectionClientEntreprise(Observateur obs, String entrepriseId) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_entreprise_id": entrepriseId,
          "WW_selectionClientEntreprise": "selectionClientEntreprise",
          "WWmdulo": "USER",
          "WW_act": "selectionClientEntreprise"
        },
        "tag_SELECTION_CLIENT_ENTREPRISE_API",
        isselectedRequest: true);
  }

  selectionProductStock(Observateur obs, String stockId) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_stock_id": stockId,
          "WW_selectionProductStock": "selectionProductStock",
          "WWmdulo": "USER",
          "WW_act": "selectionProductStock"
        },
        "tag_SELECTION_PRODUCT_STOCK_API",
        isselectedRequest: true);
  }

  selectionCategorieStock(Observateur obs, String stockId) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_stock_id": stockId,
          "WW_selectionCategorieStock": "selectionCategorieStock",
          "WWmdulo": "USER",
          "WW_act": "selectionCategorieStock"
        },
        "tag_SELECTION_CATEGORIE_STOCK_API",
        isselectedRequest: true);
  }

  selectionEventProduct(Observateur obs, String eventId) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_event_id": eventId,
          "WW_selectionEventProduct": "selectionEventProduct",
          "WWmdulo": "USER",
          "WW_act": "selectionEventProduct"
        },
        "tag_SELECTION_EVENT_PRODUCT_API",
        isselectedRequest: true);
  }

  selectTotalQuantityCommandeForEvent(Observateur obs, String eventId) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_event_id": eventId,
          "WW_selectTotalQuantityCommandeForEvent":
              "selectTotalQuantityCommandeForEvent",
          "WWmdulo": "USER",
          "WW_act": "selectTotalQuantityCommandeForEvent"
        },
        "tag_SELECT_TOTAL_QUANTITY_COMMANDED_FOR_EVENT",
        isselectedRequest: true);
  }

  getEventToShow(Observateur obs, String eventId) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_event_id": eventId,
          "WW_getEventToShow": "getEventToShow",
          "WWmdulo": "USER",
          "WW_act": "getEventToShow"
        },
        "tag_GET_EVENT_TO_SHOW",
        isselectedRequest: true);
  }

  selectionFactureEvents(Observateur obs, String entrepriseId) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_entreprise_id": entrepriseId,
          "WW_selectionFactureEvents": "selectionFactureEvents",
          "WWmdulo": "USER",
          "WW_act": "selectionFactureEvents"
        },
        "tag_SELECTION_FACTURE_EVENT_API",
        isselectedRequest: true);
  }

  selectionFactureUserForEvent(Observateur obs, String telephone) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_user_id": telephone,
          "WW_selectionFactureUserForEvent": "selectionFactureUserForEvent",
          "WWmdulo": "USER",
          "WW_act": "selectionFactureUserForEvent"
        },
        "tag_SELECTION_FACTURE_USER_EVENT_API",
        isselectedRequest: true);
  }

  selectionFactureLastHistorisation(Observateur obs, String factureID) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_facture_id": factureID,
          "WW_selectionFactureLastHistorisation":
              "selectionFactureLastHistorisation",
          "WWmdulo": "USER",
          "WW_act": "selectionFactureLastHistorisation"
        },
        "tag_SELECTION_FACTURE_LAST_HISTORISATION_API",
        isselectedRequest: true);
  }

  selectionFactureAlltHistorisation(Observateur obs, String factureID) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_facture_id": factureID,
          "WW_selectionFactureAlltHistorisation":
              "selectionFactureAlltHistorisation",
          "WWmdulo": "USER",
          "WW_act": "selectionFactureAlltHistorisation"
        },
        "tag_SELECTION_FACTURE_ALL_HISTORISATION_API",
        isselectedRequest: true);
  }

  // ******* les requettes de selection pour la V2 ******
  // verifier qu'un user existe

  checkIsUserExist(Observateur obs, String telephone) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_telephone": telephone,
        "WWmdulo": "USER",
        "WW_act": "checkIsUserExist"
      },
      "tag_CHECK_IS_USER_EXIST",
      isselectedRequest: true,
    );
  }

  selectHistoriquePaiements(
    Observateur obs,
    String factureId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_facture_id": factureId,
        "WWmdulo": "USER",
        "WW_act": "selectHistoriquePaiements"
      },
      "tag_SELECT_HISTORIQUE_PAIEMENT",
      isselectedRequest: true,
    );
  }

  // Selectionner toutes les souscriptions

  selectAllSouscriptions(
    Observateur obs,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WWmdulo": "USER",
        "WW_act": "selectAllSouscriptions",
      },
      "tag_SELECT_ALL_SOUSCRIPTIONS",
      isselectedRequest: true,
    );
  }

  selectEntrepriseLastSouscription(
      Observateur obs, String entrerpriseId) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_entreprise_id": entrerpriseId,
        "WWmdulo": "USER",
        "WW_act": "selectEntrepriseLastSouscription",
      },
      "tag_SELECT_ENTREPRISE_LAST_SOUSCRIPTION",
      isselectedRequest: true,
    );
  }

  nombreFactureJour(Observateur obs, String entrerpriseId) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_entreprise_id": entrerpriseId,
        "WWmdulo": "USER",
        "WW_act": "nombreFactureJour",
      },
      "tag_NOMBRE_FACTURE_JOUR",
      isselectedRequest: true,
    );
  }

  selectHistoriquesProduit(
    Observateur obs,
    String produitId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_produit_id": produitId,
        "WWmdulo": "USER",
        "WW_act": "selectHistoriquesProduit",
      },
      "tag_SELECT_HISTORIQUE_PRODUIT",
      isselectedRequest: true,
    );
  }

  SelectEmployePlusProlifique(
    Observateur obs,
    String entrepriseId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_entreprise_id": entrepriseId,
        "WWmdulo": "USER",
        "WW_act": "SelectEmployePlusProlifique",
      },
      "tag_SELECT_EMPLOYEE_PROLIFIQUE",
      isselectedRequest: true,
    );
  }

  selectClientPlusFidele(
    Observateur obs,
    String entrepriseId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_entreprise_id": entrepriseId,
        "WWmdulo": "USER",
        "WW_act": "selectClientPlusFidele",
      },
      "tag_SELECT_CLIENT_PLUS_FIDELE",
      isselectedRequest: true,
    );
  }

  selectProduitsVendusParStock(
    Observateur obs,
    String entrepriseId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_entreprise_id": entrepriseId,
        "WWmdulo": "USER",
        "WW_act": "selectProduitsVendusParStock",
      },
      "tag_SELECT_PRODUIT_VENDUS_PAR_STOCK",
      isselectedRequest: true,
    );
  }

  selectTopTroisProduitsVendus(
    Observateur obs,
    String entrepriseId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_entreprise_id": entrepriseId,
        "WWmdulo": "USER",
        "WW_act": "selectTopTroisProduitsVendus",
      },
      "tag_SELECT_TROIS_PRODUIT_PLUS_VENDUS",
      isselectedRequest: true,
    );
  }

  selectTotalVentesEtBenefices(
    Observateur obs,
    String entrepriseId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_entreprise_id": entrepriseId,
        "WWmdulo": "USER",
        "WW_act": "selectTotalVentesEtBenefices",
      },
      "tag_SELECT_TOTALE_VENTE_ET_BENEFICES",
      isselectedRequest: true,
    );
  }

  selectRepartitionPaiements(
    Observateur obs,
    String entrepriseId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_entreprise_id": entrepriseId,
        "WWmdulo": "USER",
        "WW_act": "selectRepartitionPaiements",
      },
      "tag_SELECT_REPARTITION_PAIEMENT",
      isselectedRequest: true,
    );
  }

  selectEvolutionVentesParJour(
    Observateur obs,
    String entrepriseId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_entreprise_id": entrepriseId,
        "WWmdulo": "USER",
        "WW_act": "selectEvolutionVentesParJour",
      },
      "tag_SELECT_EVOLUTION_VENTES_JOUR",
      isselectedRequest: true,
    );
  }

  selectFactureCommentaires(
    Observateur obs,
    String factureId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_facture_id": factureId,
        "WWmdulo": "USER",
        "WW_act": "selectFactureCommentaires",
      },
      "tag_SELECT_FACTURE_COMMENTAIRE",
      isselectedRequest: true,
    );
  }

  selectEntrepriseHeaderFooter(
    Observateur obs,
    String entrepriseId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_entreprise_id": entrepriseId,
        "WWmdulo": "USER",
        "WW_act": "selectEntrepriseHeaderFooter",
      },
      "tag_SELECT_ENTREPRISE_HEADER_FOOTER",
      isselectedRequest: true,
    );
  }

  countNumberProductCommanded(
    Observateur obs,
    String productId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_produit_id": productId,
        "WWmdulo": "USER",
        "WW_act": "countNumberProductCommanded",
      },
      "tag_COUNT_NUMBER_PRODUCT_COMMANDED",
      isselectedRequest: true,
    );
  }

  selectFactureTransporteur(
    Observateur obs,
    String factureId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_facture_id": factureId,
        "WWmdulo": "USER",
        "WW_act": "selectFactureTransporteur",
      },
      "tag_SELECT_FACTURE_TRANSPORTEUR",
      isselectedRequest: true,
    );
  }

  selectConcepteur(
    Observateur obs,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WWmdulo": "USER",
        "WW_act": "selectConcepteur",
      },
      "tag_SELECT_CONCEPTEUR",
      isselectedRequest: true,
    );
  }

  selectFactureLivreEtNonLivre(
    Observateur obs,
    String entrepriseId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_entreprise_id": entrepriseId,
        "WWmdulo": "USER",
        "WW_act": "selectFactureLivreEtNonLivre",
      },
      "tag_SELECT_FACTURE_LIVRE_ET_NON_LIVRE",
      isselectedRequest: true,
    );
  }

  selectQuantiteLivreeParProduit(
    Observateur obs,
    String produitId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_produit_id": produitId,
        "WWmdulo": "USER",
        "WW_act": "selectQuantiteLivreeParProduit",
      },
      "tag_SELECT_QUANTITE_LIVREE_PAR_PRODUIT",
      isselectedRequest: true,
    );
  }

  selectQuantiteNonLivreeParProduit(
    Observateur obs,
    String produitId,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_produit_id": produitId,
        "WWmdulo": "USER",
        "WW_act": "selectQuantiteNonLivreeParProduit",
      },
      "tag_SELECT_QUANTITE_NON_LIVREE_PAR_PRODUIT",
      isselectedRequest: true,
    );
  }

  checkIsEntrepriseNumber(
    Observateur obs,
    String telephone,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_telephone": telephone,
        "WWmdulo": "USER",
        "WW_act": "checkIsEntrepriseNumber"
      },
      "tag_CHECK_IS_ENTREPRISE_NUMBER",
      isselectedRequest: true,
    );
  }

  selectionFactureSupprimeEntreprise(Observateur obs, String entrepriseId) {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
        "/WWEngine/Controleurs/CREDProduct_WW.php",
        {
          "WW_entreprise_id": entrepriseId,
          "WW_selectionFactureSupprimeEntreprise":
              "selectionFactureSupprimeEntreprise",
          "WWmdulo": "USER",
          "WW_act": "selectionFactureSupprimeEntreprise"
        },
        "tag_SELECT_FACTURE_SUPPRIME_ENTREPRISE",
        isselectedRequest: true);
  }

  selectPaginationLength(
    Observateur obs,
    String entrepriseId,
    String etat,
    String telephone,
  ) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_entreprise_id": entrepriseId,
        "WW_etat": etat,
        "WW_telephone": telephone,
        "WWmdulo": "USER",
        "WW_act": "selectPaginationLength",
      },
      "tag_SELECT_PAGINATION_LENGTH",
      isselectedRequest: true,
    );
  }

  searchFactureOnDb({
    required Observateur obs,
    required String searchText,
    required String etat,
    required String entrepriseId,
    required String userPhone,
  }) async {
    vueOberver = obs;
    senderRequest = SendRequest(this);
    senderRequest.senderPost(
      "/WWEngine/Controleurs/v2_Controlleur_WW.php",
      {
        "WW_search_text": searchText,
        "WW_etat": etat,
        "WW_entreprise_id": entrepriseId,
        "WW_user_phone": userPhone,
        "WWmdulo": "USER",
        "WW_act": "searchFactureOnDb"
      },
      "tag_SEARCH_FACTURE_ON_DB",
      isselectedRequest: true,
    );
  }
  //*********** Gestion des recus*************************/

  // Dans Model.dart, modifiez les méthodes des reçus comme ceci:

  Future<dynamic> addRecu(Map<String, dynamic> myarray) async {
    try {
      print("=== DEBUG: addRecu method started ===");
      print("Data being sent: $myarray");

      senderRequest = SendRequest(this);
      var response = await senderRequest.senderPost(
        "/WWEngine/Controleurs/recu_controlleur_WW.php",
        {...myarray, "WWmdulo": "USER", "WW_act": "insertionRecu_WW"},
        "tag_INSERTION_RECU_API",
        isselectedRequest: false,
      );

      print("=== DEBUG: API response received ===");
      print("Response: $response");
      print("Response type: ${response.runtimeType}");

      return response;
    } catch (e) {
      print("=== DEBUG: Error in addRecu ===");
      print("Error: $e");
      debugPrint("Erreur dans addRecu_WW: $e");
      return null;
    }
  }

  //*********** Fin de Gestion des recus*************************/

  @override
  void addObservateur(Observateur obs) {
    // TODO: implement addObservateur
    vueOberver = obs;
  }

  //reception du resultat depuis l'api
  @override
  void updateObservateur(var responsefromAPI, String tag) {
    vueOberver.update(responsefromAPI, tag);
  }
}
