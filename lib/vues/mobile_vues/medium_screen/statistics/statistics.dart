import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../engine/entite/Physical/statistics_models.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../utils/my_style.dart';
import 'widgets/evolution_vente.dart';
import 'widgets/most_valuable_item.dart';
import 'widgets/repartition_paiement.dart';
import 'widgets/top_trois_produits.dart';
import 'widgets/total_chiffre_affaire.dart';
import 'widgets/total_facture_livree_item.dart';
import 'widgets/vente_par_categorie.dart';

class Statistiques extends StatefulWidget {
  static String routeName = "/statistiques";

  const Statistiques({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _StatistiquesState createState() => _StatistiquesState();
}

class _StatistiquesState extends State<Statistiques> implements Observateur {
  User? user = User.fromNullVallue();
  late Model _model;

  // Booléens pour chaque requête
  bool isChargingEmployeProlifique = true;
  bool isChargingClientFidele = true;
  bool isChargingVentesParCategorie = true;
  bool isChargingTop3Produits = true;
  bool isChargingTotalVentesEtBenefices = true;
  bool isChargingRepartitionPaiements = true;
  bool isChargingEvolutionVentesParJour = true;
  bool isFactureLivreEtNonLivreCharging = true;

  EmployeOuClientProlifques? employeProlique;
  EmployeOuClientProlifques? clientFidele;
  List<VenteParStock> ventesParCategorie = [];
  List<TopTroisProduitVendu> top3ProduitVendus = [];
  List<ModePaiementStatistic> modePaiementStatistics = [];
  List<EvolutionVenteParJour> evolutionDesVentesParJour = [];

  int? totaleVente, totaleBenefice, totalFactureLivre, totalFactureNonLivre;

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    user = await User.loadFromPrefs();
    _model.SelectEmployePlusProlifique(this, user!.entreprise_id.toString());
    _model.selectClientPlusFidele(this, user!.entreprise_id.toString());
    _model.selectProduitsVendusParStock(
        this, user!.entreprise_id.toString());
    _model.selectTopTroisProduitsVendus(this, user!.entreprise_id.toString());
    _model.selectTotalVentesEtBenefices(this, user!.entreprise_id.toString());
    _model.selectRepartitionPaiements(this, user!.entreprise_id.toString());
    _model.selectEvolutionVentesParJour(this, user!.entreprise_id.toString());
    _model.selectFactureLivreEtNonLivre(this, user!.entreprise_id.toString());
  }

  // Méthode pour vérifier si toutes les requêtes sont terminées
  bool get _isLoading {
    return isChargingEmployeProlifique ||
        isChargingClientFidele ||
        isChargingVentesParCategorie ||
        isChargingTop3Produits ||
        isChargingTotalVentesEtBenefices ||
        isChargingRepartitionPaiements ||
        isChargingEvolutionVentesParJour;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            FontAwesomeIcons.arrowLeft,
            color: MyStyle.night,
          ),
        ),
        title: Text(
          'Statistiques',
          style: TextStyle(
            fontSize: MediaQuery.of(context).size.width * 0.05,
            fontWeight: FontWeight.bold,
            color: MyStyle.night,
          ),
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: MyStyle.night,
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TotalFactureLivreeItem(
                        commentaire: "Livrées",
                        total: totalFactureLivre!,
                      ),
                      TotalFactureLivreeItem(
                        commentaire: "Non livrées",
                        total: totalFactureNonLivre!,
                      ),
                    ],
                  ),
                  TotalChiffreAffaire(
                    title: "Montant total des ventes",
                    value: totaleVente!,
                  ),
                  TotalChiffreAffaire(
                    title: "Montant total des bénéfices",
                    value: totaleBenefice!,
                  ),
                  MostValuableItem(
                    number: employeProlique!.nombreFactures,
                    title: "L'employée le plus actif",
                    commentaire: "Factures (Livrées/total) ",
                    factureLivres: employeProlique!.nombreFactureLivrees,
                    nom: "${employeProlique!.prenom} ${employeProlique!.nom}",
                    isEmployeProlifique: true,
                  ),
                  MostValuableItem(
                    number: clientFidele!.nombreFactures,
                    title: "Le client le plus fidele",
                    commentaire: "Factures (soldées/total)",
                    factureSoldes: clientFidele!.nombreFactureSoldees,
                    nom: "${clientFidele!.prenom} ${clientFidele!.nom}",
                  ),
                  const SizedBox(height: 20),
                  VenteParCategorie(
                    ventesParCategorie: ventesParCategorie,
                  ),
                  const SizedBox(height: 20),
                  TopTroisProduits(
                    top3ProduitVendus: top3ProduitVendus,
                  ),
                  const SizedBox(height: 20),
                  EvolutionVentesLineChart(
                    evolutionDesVentesParJour: evolutionDesVentesParJour,
                  ),
                  const SizedBox(height: 20),
                  RepartitionPaiements(
                    modePaiementStatistics: modePaiementStatistics,
                  ),
                ],
              ),
            ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECT_EMPLOYEE_PROLIFIQUE":
        var element = responseData[0];
        employeProlique = EmployeOuClientProlifques.fromMap(element, true);

        setState(() {
          isChargingEmployeProlifique = false;
        });
        break;

      case "tag_SELECT_CLIENT_PLUS_FIDELE":
        var element = responseData[0];
        clientFidele = EmployeOuClientProlifques.fromMap(element, false);

        setState(() {
          isChargingClientFidele = false;
        });
        break;

      case "tag_SELECT_PRODUIT_VENDUS_PAR_STOCK":
        for (var element in responseData) {
          VenteParStock vc =
              VenteParStock.fromMap(element);
          ventesParCategorie.add(vc);
        }
        setState(() {
          isChargingVentesParCategorie = false;
        });
        break;

      case "tag_SELECT_TROIS_PRODUIT_PLUS_VENDUS":
        for (var element in responseData) {
          TopTroisProduitVendu topProd = TopTroisProduitVendu.fromMap(element);
          top3ProduitVendus.add(topProd);
        }
        setState(() {
          isChargingTop3Produits = false;
        });
        break;

      case "tag_SELECT_TOTALE_VENTE_ET_BENEFICES":
        var element = responseData[0];

        totaleVente =
            int.tryParse(element["total_ventes"]?.toString() ?? "0") ?? 0;
        totaleBenefice =
            int.tryParse(element["total_benefices"]?.toString() ?? "0") ?? 0;

        setState(() {
          isChargingTotalVentesEtBenefices = false;
        });
        break;

      case "tag_SELECT_REPARTITION_PAIEMENT":
        for (var element in responseData) {
          ModePaiementStatistic mdp = ModePaiementStatistic.fromMap(element);
          modePaiementStatistics.add(mdp);
        }
        setState(() {
          isChargingRepartitionPaiements = false;
        });
        break;

      case "tag_SELECT_EVOLUTION_VENTES_JOUR":
        for (var element in responseData) {
          EvolutionVenteParJour evj = EvolutionVenteParJour.fromMap(element);
          evolutionDesVentesParJour.add(evj);
        }
        setState(() {
          isChargingEvolutionVentesParJour = false;
        });
        break;

      case "tag_SELECT_FACTURE_LIVRE_ET_NON_LIVRE":
        var element = responseData[0];

        totalFactureLivre =
            int.tryParse(element["factures_livrees"]?.toString() ?? "0") ?? 0;
        totalFactureNonLivre =
            int.tryParse(element["factures_non_livrees"]?.toString() ?? "0") ??
                0;

        setState(() {
          isFactureLivreEtNonLivreCharging = false;
        });
        break;

      default:
        // Case non gérée
        break;
    }
  }
}
