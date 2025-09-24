import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../providers/user_provider.dart';
import '../../vues/mobile_vues/large_screen/facture_large_screen/widgets/facture_for_event_large_screen.dart';
import '../../vues/mobile_vues/large_screen/facture_supprime_large_screen/facture_supprime_large_screen.dart';
import '../../vues/mobile_vues/large_screen/index_large_screen/widgets/all_product_large_screen.dart';
import '../../vues/mobile_vues/medium_screen/add_event/add_event.dart';
import '../../vues/mobile_vues/medium_screen/add_stock/add_stock.dart';
import '../../vues/mobile_vues/medium_screen/add_user/add_user.dart';
import '../../vues/mobile_vues/medium_screen/adjust_event_facture/adjust_event_facture.dart';
import '../../vues/mobile_vues/medium_screen/adjust_event_facture/widgets/confirm_adjust_facture.dart';
import '../../vues/mobile_vues/medium_screen/aide/aide.dart';
import '../../vues/mobile_vues/medium_screen/appel_action/appel_action.dart';
import '../../vues/mobile_vues/medium_screen/change_number/change_number.dart';
import '../../vues/mobile_vues/medium_screen/client_factures/client_factures.dart';
import '../../vues/mobile_vues/medium_screen/confirm_create_facture/confirm_create_facture.dart';
import '../../vues/mobile_vues/medium_screen/confirm_event_facture/confirm_event_facture.dart';
import '../../vues/mobile_vues/medium_screen/contact/contact.dart';
import '../../vues/mobile_vues/medium_screen/create_entreprise/create_entreprise.dart';
import '../../vues/mobile_vues/medium_screen/create_facture/create_facture.dart';
import '../../vues/mobile_vues/medium_screen/create_facture/widgets/add_item_row.dart';
import '../../vues/mobile_vues/medium_screen/create_product/create_product.dart';
import '../../vues/mobile_vues/medium_screen/delete_stock/delete_stock.dart';
import '../../vues/mobile_vues/medium_screen/details_employe/details_employe.dart';
import '../../vues/mobile_vues/medium_screen/details_facture/details_facture.dart';
import '../../vues/mobile_vues/medium_screen/details_facture/widgets/benefices.dart';
import '../../vues/mobile_vues/medium_screen/details_produit/details_produit.dart';
import '../../vues/mobile_vues/medium_screen/edit_entreprise/edit_entreprise.dart';
import '../../vues/mobile_vues/medium_screen/edit_facture/edit_facture.dart';
import '../../vues/mobile_vues/medium_screen/edit_facture/widget/add_item_row_for_edit.dart';
import '../../vues/mobile_vues/medium_screen/edit_facture/widget/confirm_edit_facture.dart';
import '../../vues/mobile_vues/medium_screen/edit_facture/widget/edit_facture_item_row.dart';
import '../../vues/mobile_vues/medium_screen/edit_produit/edit_produit.dart';
import '../../vues/mobile_vues/medium_screen/edit_profile/edit_profile.dart';
import '../../vues/mobile_vues/medium_screen/entete_et_pied_de_page/entete_et_pied_de_page.dart';
import '../../vues/mobile_vues/medium_screen/entreprise_factures/entreprise_factures.dart';
import '../../vues/mobile_vues/medium_screen/evenements/widgets/all_event.dart';

import '../../vues/mobile_vues/medium_screen/facture/widgets/facture_non_regler.dart';
import '../../vues/mobile_vues/medium_screen/facture/widgets/facture_regler_widget.dart';
import '../../vues/mobile_vues/medium_screen/facture_for_event/facture_for_event.dart';
import '../../vues/mobile_vues/medium_screen/facture_for_event/widgets/details_facture_event.dart';
import '../../vues/mobile_vues/medium_screen/facture_supprime/facture_supprime.dart';
import '../../vues/mobile_vues/medium_screen/historique_stock/historique_stock.dart';
import '../../vues/mobile_vues/medium_screen/historiques_paiement/historiques_paiement.dart';
import '../../vues/mobile_vues/medium_screen/historisations_facture/historisations_facture.dart';
import '../../vues/mobile_vues/medium_screen/home/home.dart';
import '../../vues/mobile_vues/medium_screen/index/widgets/all_product.dart';
import '../../vues/mobile_vues/medium_screen/mes_clients/mes_clients.dart';
import '../../vues/mobile_vues/medium_screen/mes_clients/widgets/update_client.dart';
import '../../vues/mobile_vues/medium_screen/mes_employes/mes_employes.dart';
import '../../vues/mobile_vues/medium_screen/mes_evenements/mes_evenements.dart';
import '../../vues/mobile_vues/medium_screen/mes_factures/mes_factures.dart';
import '../../vues/mobile_vues/medium_screen/mes_factures/widgets/mes_factures_for_event.dart';
import '../../vues/mobile_vues/medium_screen/mon_entreprise/mon_entreprise.dart';
import '../../vues/mobile_vues/medium_screen/mon_stock/mon_stock.dart';
import '../../vues/mobile_vues/medium_screen/new_sign_up/new_sign_up.dart';
import '../../vues/mobile_vues/medium_screen/new_sign_up/widgets/confirm_code.dart';
import '../../vues/mobile_vues/medium_screen/new_sign_up/widgets/last_step_sign.dart';
import '../../vues/mobile_vues/medium_screen/notifications/notifications.dart';
import '../../vues/mobile_vues/medium_screen/nouveau_paiement/nouveau_paiement.dart';
import '../../vues/mobile_vues/medium_screen/paiement_page/paiment_page.dart';
import '../../vues/mobile_vues/medium_screen/pricing_page/pricing_page.dart';
import '../../vues/mobile_vues/medium_screen/product_for_event/product_for_event.dart';
import '../../vues/mobile_vues/medium_screen/product_for_event/widgets/add_product_for_event.dart';
import '../../vues/mobile_vues/medium_screen/produit_in_stock/produit_in_stock.dart';
import '../../vues/mobile_vues/medium_screen/profile/profile.dart';
import '../../vues/mobile_vues/medium_screen/remplir_profil/remplir_profil.dart';
import '../../vues/mobile_vues/medium_screen/search_facture_widget/serach_facture_widget.dart';
import '../../vues/mobile_vues/medium_screen/show_event_item/show_event_item.dart';
import '../../vues/mobile_vues/medium_screen/show_facture_for_event_details/show_facture_for_event_details.dart';
import '../../vues/mobile_vues/medium_screen/show_product_quantity_for_event/show_product_quantity_for_event.dart';
import '../../vues/mobile_vues/medium_screen/sign_in/sign_in.dart';
import '../../vues/mobile_vues/medium_screen/sign_up/sing_up.dart';
import '../../vues/mobile_vues/medium_screen/souscription_paiement_page/souscription_paiement_page.dart';
import '../../vues/mobile_vues/medium_screen/souscriptions/souscriptions.dart';
import '../../vues/mobile_vues/medium_screen/statistics/statistics.dart';
import '../../vues/mobile_vues/medium_screen/update_paiement/update_paiement.dart';
import '../../vues/mobile_vues/medium_screen/update_product_event/update_product_event.dart';
import '../../vues/mobile_vues/medium_screen/view_profile/view_profile.dart';
import '../../vues/mobile_vues/small_screen/entreprise_factures_small_screen/entreprise_factures_small_screen.dart';
import '../../vues/mobile_vues/small_screen/facture/widgets/facture_for_event_small_screen.dart';
import '../../utils/my_style.dart';
import '../../vues/mobile_vues/small_screen/facture_supprime_small_screen/facture_supprime_small_screen.dart';
import '../../vues/mobile_vues/widgets/soon_page.dart';
import '../../vues/web_vues/web_all_events/web_all_events.dart';
import '../../vues/web_vues/web_confirm_create_facture/web_confirm_create_facture.dart';
import '../../vues/web_vues/web_create_facture/web_create_facture.dart';
import '../../vues/web_vues/web_details_facture/web_details_facture.dart';
import '../../vues/web_vues/web_edit_facture/web_edit_facture.dart';
import '../../vues/web_vues/web_edit_facture/widgets/web_add_item_row_for_edit.dart';
import '../../vues/web_vues/web_edit_facture/widgets/web_confirm_edit_facture.dart';
import '../../vues/web_vues/web_edit_facture/widgets/web_edit_facture_item_row.dart';
import '../../vues/web_vues/web_facture/web_facture.dart';
import '../../vues/web_vues/web_facture/widgets/web_facture_non_regler.dart';
import '../../vues/web_vues/web_facture/widgets/web_facture_regler.dart';
import '../../vues/web_vues/web_facture_for_event/web_facture_for_event.dart';
import '../../vues/web_vues/web_historique_paiements/web_historique_paiements.dart';
import '../../vues/web_vues/web_home/web_home.dart';
import '../../vues/web_vues/web_mes_clients/web_mes_clients.dart';
import '../../vues/web_vues/web_mon_entreprise/web_mon_entreprise.dart';
import '../../vues/web_vues/web_mon_stock/web_mon_stock.dart';
import '../../vues/web_vues/web_notification/web_notification.dart';
import '../../vues/web_vues/web_mes_factures/web_mes_factures.dart';
import '../../vues/web_vues/web_mes_factures/widgets/web_mes_facture_for_event.dart';
import '../../vues/web_vues/web_mes_factures/widgets/web_mes_facture_non_regler.dart';
import '../../vues/web_vues/web_mes_factures/widgets/web_mes_facture_regler.dart';
import '../../vues/web_vues/web_notification/web_soon_page.dart';
import '../../vues/web_vues/web_nouveau_paiement/web_nouveau_paiement.dart';
import '../../vues/web_vues/web_paiement_page/web_paiement_page.dart';
import '../../vues/web_vues/web_produits_in_stock/web_produits_in_stock.dart';
import '../../vues/web_vues/web_profile/web_profile.dart';
import '../interface/Observateur.dart';
import '../../vues/mobile_vues/medium_screen/recus/create_recu.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(Application());
}

class Application extends StatefulWidget {
  const Application({super.key});

  @override
  _ApplicationState createState() => _ApplicationState();
}

class _ApplicationState extends State<Application> implements Observateur {
  //late Model _model;
  late UserProvider _userProvider;

  @override
  void initState() {
    super.initState();

    _userProvider = Provider.of<UserProvider>(context, listen: false);

    _checkLoginState();
  }

  Future<void> _checkLoginState() async {
    String loginState = await _userProvider.getLoginState();
    setState(() {
      _userProvider.loggedIn = loginState == 'signed';
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'template_app',
      debugShowCheckedModeBanner: false,
      theme: MyStyle.customTheme,
      home: _userProvider.loggedIn ? const Home() : const NewSignUp(),
      routes: {
        Profile.routeName: (context) => Profile(),
        Home.routeName: (context) => const Home(),
        Notifications.routeName: (context) => Notifications(),
        DetailsFacture.routeName: (context) => DetailsFacture(),
        CreateFacture.routeName: (context) => CreateFacture(),
        CreateProduct.routeName: (context) => CreateProduct(),
        MonEntreprise.routeName: (context) => const MonEntreprise(),
        ConfirmCreateFacture.routeName: (context) =>
            const ConfirmCreateFacture(),
        NouveauPaiement.routeName: (context) => const NouveauPaiement(),
        FactureRegler.routeName: (context) => FactureRegler(),
        FactureNonRegler.routeName: (context) => FactureNonRegler(),
        SignIn.routeName: (context) => const SignIn(),
        SignUp.routeName: (context) => const SignUp(),
        MesClients.routeName: (context) => const MesClients(),
        MesEmployes.routeName: (context) => const MesEmployes(),
        MonStock.routeName: (context) => const MonStock(),
        MesEvenements.routeName: (context) => const MesEvenements(),
        ViewProfile.routeName: (context) => const ViewProfile(),
        Statistiques.routeName: (context) => const Statistiques(),
        EditProfile.routeName: (context) => const EditProfile(),
        ProduitInStock.routeName: (context) => ProduitInStock(),
        AddUser.routeName: (context) => const AddUser(),
        AddEvent.routeName: (context) => const AddEvent(),
        AddStock.routeName: (context) => const AddStock(),
        CreateEntreprise.routeName: (context) => const CreateEntreprise(),
        DeleteStock.routeName: (context) => const DeleteStock(),
        DetailsProduit.routeName: (context) => const DetailsProduit(),
        EditProduit.routeName: (context) => EditProduit(),
        DetailsEmploye.routeName: (context) => const DetailsEmploye(),
        MesFactures.routeName: (context) => const MesFactures(),
        ChangeNumber.routeName: (context) => const ChangeNumber(),
        Aide.routeName: (context) => const Aide(),
        ProductForEvent.routeName: (context) => const ProductForEvent(),
        ShowEventItem.routeName: (context) => const ShowEventItem(),
        UpdateProductForEvent.routeName: (context) =>
            const UpdateProductForEvent(),
        AddProductForEvent.routeName: (context) => AddProductForEvent(),
        ConfrimEventFacture.routeName: (context) => const ConfrimEventFacture(),
        FactureForEvent.routeName: (context) => FactureForEvent(),
        DetailsFactureEvent.routeName: (context) => DetailsFactureEvent(),
        MesFactureForEvent.routeName: (context) => const MesFactureForEvent(),
        Contact.routeName: (context) => const Contact(),
        AdjustEventFacture.routeName: (context) => AdjustEventFacture(),
        ConfirmAdjutFacture.routeName: (context) => const ConfirmAdjutFacture(),
        HistorisationFacture.routeName: (context) =>
            const HistorisationFacture(),
        AllProduct.routeName: (context) => const AllProduct(),
        AllEvents.routeName: (context) => const AllEvents(),
        SoonPage.routeName: (context) => const SoonPage(),
        Benefices.routeName: (context) => Benefices(),
        NewSignUp.routeName: (context) => const NewSignUp(),
        ConfirmCode.routeName: (context) => const ConfirmCode(),
        LastStepSign.routeName: (context) => const LastStepSign(),
        AppelAction.routeName: (context) => const AppelAction(),
        AddItemRow.routeName: (context) => AddItemRow(),
        UpdateClient.routeName: (context) => const UpdateClient(),
        ShowFactureForEventDetails.routeName: (context) =>
            ShowFactureForEventDetails(),
        ShowProductQuantityForEvent.routeName: (context) =>
            const ShowProductQuantityForEvent(),
        FactureForEventSmallScreen.routeName: (context) =>
            FactureForEventSmallScreen(),
        FactureForEventLargeScreen.routeName: (context) =>
            FactureForEventLargeScreen(),
        AllProductLargeScreen.routeName: (context) => AllProductLargeScreen(),
        EditEntreprise.routeName: (context) => const EditEntreprise(),
        PaimentPage.routeName: (context) => const PaimentPage(),
        HistoriquesPaiement.routeName: (context) => const HistoriquesPaiement(),
        PricingPage.routeName: (context) => const PricingPage(),
        Souscriptions.routeName: (context) => const Souscriptions(),
        RemplirProfil.routeName: (context) => const RemplirProfil(),
        EditFacture.routeName: (context) => const EditFacture(),
        EditFactureItemRow.routeName: (context) => EditFactureItemRow(),
        HistoriqueStock.routeName: (context) => const HistoriqueStock(),
        ConfirmEditFacture.routeName: (context) => const ConfirmEditFacture(),
        AddItemRowForEdit.routeName: (context) => AddItemRowForEdit(),
        EnteteEtPiedDePage.routeName: (context) => const EnteteEtPiedDePage(),
        UpdatePaiement.routeName: (context) => const UpdatePaiement(),
        EntrepriseFactures.routeName: (context) => const EntrepriseFactures(),
        ClientFactures.routeName: (context) => const ClientFactures(),
        FactureSupprime.routeName: (context) => FactureSupprime(),
        FactureSupprimeSmallScreen.routeName: (context) =>
            FactureSupprimeSmallScreen(),
        FactureSupprimeLargeScreen.routeName: (context) =>
            FactureSupprimeLargeScreen(),

        EntrepriseFacturesSmallScreen.routeName: (context) =>
            const EntrepriseFacturesSmallScreen(),
        SouscriptionPaiementPage.routeName: (context) =>
            const SouscriptionPaiementPage(),

        // ici les views du web
        WebFacture.routeName: (context) => const WebFacture(),
        WebFactureNonRegler.routeName: (context) => WebFactureNonRegler(),
        WebHome.routeName: (context) => WebHome(),
        WebFactureRegler.routeName: (context) => WebFactureRegler(),
        WebDetailsFacture.routeName: (context) => WebDetailsFacture(),
        WebHistoriquePaiements.routeName: (context) =>
            const WebHistoriquePaiements(),

        WebAllEvents.routeName: (context) => const WebAllEvents(),
        WebNouveauPaiement.routeName: (context) => const WebNouveauPaiement(),
        WebEditFacture.routeName: (context) => const WebEditFacture(),
        WebAddItemRowForEdit.routeName: (context) => WebAddItemRowForEdit(),
        WebConfirmEditFacture.routeName: (context) =>
            const WebConfirmEditFacture(),
        WebEditFactureItemRow.routeName: (context) => WebEditFactureItemRow(),
        WebPaiementPage.routeName: (context) => const WebPaiementPage(),
        WebCreateFacture.routeName: (context) => WebCreateFacture(),
        WebFactureForEvent.routeName: (context) => WebFactureForEvent(),
        WebMesFactures.routeName: (context) => const WebMesFactures(),
        WebMesFactureNonRegler.routeName: (context) => WebMesFactureNonRegler(),
        WebMesFactureRegler.routeName: (context) => WebMesFactureRegler(),
        WebProfile.routeName: (context) => WebProfile(),
        WebNotification.routeName: (context) => WebNotification(),
        WebSoonPage.routeName: (context) => const WebSoonPage(),

        WebMesFactureForEvent.routeName: (context) =>
            const WebMesFactureForEvent(),

        WebMonEntreprise.routeName: (context) => const WebMonEntreprise(),

        WebMonStock.routeName: (context) => const WebMonStock(),
        WebProduitsInStock.routeName: (context) => WebProduitsInStock(),
        WebMesClients.routeName: (context) => const WebMesClients(),
        SerachFactureWidget.routeName: (context) => SerachFactureWidget(),

        WebConfirmCreateFacture.routeName: (context) =>
            const WebConfirmCreateFacture(),

        ///Reçus - CreateRecu route
        CreateRecu.routeName: (context) => const CreateRecu(),
      },
    );
  }

  @override
  void update(var responseData, String tag) {}
}
