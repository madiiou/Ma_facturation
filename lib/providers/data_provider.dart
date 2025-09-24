import 'package:flutter/material.dart';
import 'package:winnastock/engine/entite/Physical/souscription_model.dart';
import '../engine/entite/Physical/categorie.dart';
import '../engine/entite/Physical/client.dart';

import '../engine/entite/Physical/evenement.dart';
import '../engine/entite/Physical/facture.dart';
import '../engine/entite/Physical/item_row.dart';
import '../engine/entite/Physical/produit.dart';
import '../engine/entite/Physical/stock.dart';
import '../engine/entite/Physical/user.dart';

class DataProvider with ChangeNotifier {
  List<Evenement> _events = [];
  List<User> _employes = [];
  List<Stock> _stocks = [];
  List<Categorie> _categories = [];
  List<Produit> _produits = [];
  List<Evenement> _evenementsEntreprise = [];
  List<Client> _clientEntreprises = [];
  List<Facture> _factureRegler = [];
  List<Facture> _all_facture_widget = [];
  List<Facture> _factureNonRegler = [];
  List<Facture> _mesFactureRegler = [];
  List<Facture> _mesFactureNonRegler = [];
  List<Facture> _factureForEvent = [];
  List<Produit> _produitInStocks = [];
  List<Categorie> _categorieInStocks = [];
  List<SouscriptionModel> _souscriptions = [];
  List<Facture> _searchedFacture = [];

  List<Evenement> get events => _events;
  List<User> get employes => _employes;
  List<Stock> get stocks => _stocks;
  List<Produit> get produits => _produits;
  List<Evenement> get evenements => _evenementsEntreprise;
  List<Categorie> get categories => _categories;
  List<Client> get clientEntreprises => _clientEntreprises;
  List<Facture> get factureRegler => _factureRegler;
  List<Facture> get all_facture_widget => _all_facture_widget;
  List<Facture> get factureNonRegler => _factureNonRegler;
  List<Facture> get mesFactureRegler => _mesFactureRegler;
  List<Facture> get mesFactureNonRegler => _mesFactureNonRegler;
  List<Facture> get factureForEvent => _factureForEvent;
  List<Produit> get produitInStocks => _produitInStocks;
  List<Categorie> get categorieInStocks => _categorieInStocks;

  List<Facture> get searchedFacture => _searchedFacture;

  List<SouscriptionModel> get souscriptions => _souscriptions;

// pour gerer les items lors de la modifications ;
  List<ItemRow> _items = [];
  List<ItemRow> get items => _items;

  int? _commandId;
  int? get commandId => _commandId;

  Facture? _editedFacture;
  Facture? get editedFacture => _editedFacture;

  void setCommandId(int id) {
    _commandId = id;
    notifyListeners();
  }

  void addItem(ItemRow newItem) {
    _items.add(newItem);
    notifyListeners();
  }

  void setItems(List<ItemRow> newItems) {
    _items = newItems;
    notifyListeners();
  }

  void setEditedFacture(Facture newFacture) {
    _editedFacture = newFacture;
    notifyListeners();
  }

  void updateItem(int index, ItemRow newItem) {
    if (index >= 0 && index < _items.length) {
      _items[index] = newItem;
      notifyListeners();
    }
  }

  void udateItemIDs(int index, int mtpNewvalue, idNewvalue) {
    if (index >= 0 && index < _items.length) {
      _items[index].mtp_id = mtpNewvalue;
      _items[index].id = idNewvalue;

      notifyListeners();
    }
  }

  // fin ici

  void setEvents(List<Evenement> events) {
    _events = events;
    notifyListeners();
  }

  void setEmployes(List<User> employes) {
    _employes = employes;
    notifyListeners();
  }

  void setStocks(List<Stock> stocks) {
    _stocks = stocks;
    notifyListeners();
  }

  void setClientEntreprises(List<Client> clients) {
    _clientEntreprises = clients;
    notifyListeners();
  }

  void setEventsFromEntreprise(List<Evenement> events) {
    _evenementsEntreprise = events;
    notifyListeners();
  }

  void setProduits(List<Produit> produits) {
    _produits = produits;
    notifyListeners();
  }

  void setCategories(List<Categorie> categories) {
    _categories = categories;
    notifyListeners();
  }

  void setFactureRegler(List<Facture> factures) {
    _factureRegler = factures;
    notifyListeners();
  }

  void setAllFactureWidget(List<Facture> factures) {
    _all_facture_widget = factures;
    notifyListeners();
  }

  void setFactureNonRegler(List<Facture> factures) {
    _factureNonRegler.clear();
    _factureNonRegler = factures;
    notifyListeners();
  }

  void setMesFactureRegler(List<Facture> factures) {
    _mesFactureRegler.clear();
    _mesFactureRegler = factures;
    notifyListeners();
  }

  void setMesFactureNonRegler(List<Facture> factures) {
    _mesFactureNonRegler.clear();
    _mesFactureNonRegler = factures;
    notifyListeners();
  }

  void setFactureForEvent(List<Facture> factures) {
    _factureForEvent.clear();
    _factureForEvent = factures;
    notifyListeners();
  }

   void setSearchedFacture(List<Facture> factures) {
    _searchedFacture.clear();
    _searchedFacture = factures;
    notifyListeners();
  }

  void setProduitInStocks(List<Produit> produits) {
    _produitInStocks = produits;
    notifyListeners();
  }

  void setCategorieInStocks(List<Categorie> categories) {
    _categorieInStocks = categories;
    notifyListeners();
  }

  void setSouscriptions(List<SouscriptionModel> souscriptions) {
    _souscriptions = souscriptions;
    notifyListeners();
  }
}
