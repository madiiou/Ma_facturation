import 'package:flutter/material.dart';

import '../../../../utils/my_style.dart';

class Aide extends StatelessWidget {
  const Aide({super.key});

  static String routeName = "/aide";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 10,
              ),
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(
                    Icons.arrow_back,
                    size: 36,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
              Align(
                alignment: Alignment.topCenter,
                child: Text(
                  "Aide",
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: MyStyle.night),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Text("Presentation : ", style: MyStyle.aideTitleStyle),
              const SizedBox(
                height: 10,
              ),
              const Text(
                "WinnaStock est votre partenaire de confiance pour "
                "la gestion de factures, de stocks et pour rester informé des dernières tendances en "
                "matière de commandes en gros. Notre application simplifie la gestion de votre entreprise, "
                "que vous soyez un petit commerçant ou une entreprise en pleine croissance. ",
                textAlign: TextAlign.justify,
              ),
              const SizedBox(
                height: 25,
              ),
              Text(
                "Comptes Utilisateurs et Participants :",
                style: MyStyle.aideTitleStyle,
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                "Lorsqu'un utilisateur crée un compte sur WinnaStock, il devient un participant "
                "de base. En tant que participant, il peut profiter de toutes les fonctionnalités "
                "de base de l'application, notamment  et la réception "
                "des notifications d'événements de commandes en gros. Les participants ont également "
                "accès à la gestion de leur profil personnel.",
                textAlign: TextAlign.justify,
              ),
              const SizedBox(
                height: 25,
              ),
              Text(
                "Gestion du Profil Personnel :",
                style: MyStyle.aideTitleStyle,
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                "Les participants peuvent accéder à l'interface de gestion de leur profil personnel. "
                "Cela leur permet de personnaliser leurs informations de profil, telles que leur nom, "
                "prénom, adresse, coordonnées, et bien d'autres. Ils peuvent également  ajouter une photo de profil. Cette "
                "fonctionnalité permet à chaque utilisateur de maintenir son profil à jour et de s'assurer "
                "que les informations sont exactes.",
                textAlign: TextAlign.justify,
              ),
              const SizedBox(
                height: 25,
              ),
              Text(
                "Création et Gestion d'Entreprises :",
                style: MyStyle.aideTitleStyle,
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                "Une fois que l'utilisateur a créé une entreprise, il aura accès à une interface dédiée "
                "pour la gestion de son entreprise. Cela inclut la possibilité d'ajouter et de gérer des "
                "stocks, de créer  des événements, de gérer les employés . Les entreprises créées deviennent des entités distinctes"
                "au sein de l'application, permettant une gestion centralisée de toutes les opérations.",
                textAlign: TextAlign.justify,
              ),
              const SizedBox(
                height: 25,
              ),
              Text(
                "Employés et Collaboration :",
                style: MyStyle.aideTitleStyle,
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                "Au sein de chaque entreprise, les employés sont également des utilisateurs de WinnaStock. "
                "Les employés peuvent être ajoutés par le manager de l'entreprise et ont des rôles spécifiques "
                "attribués. Ils peuvent contribuer à la gestion des factures "
                "et d'autres aspects de l'entreprise. Cela permet une collaboration efficace au sein de l'entreprise, "
                "chaque employé ayant un rôle clairement défini. "
                "La gestion des comptes utilisateurs et des entreprises dans WinnaStock offre une "
                "expérience personnalisée et évolutive, permettant aux utilisateurs de passer du statut "
                "de participant à celui de manager et de gérer avec efficacité leurs activités au sein de l'application.",
                textAlign: TextAlign.justify,
              ),
              const SizedBox(
                height: 25,
              ),
              Text(
                "Génération de Factures en Toute Simplicité:",
                style: MyStyle.aideTitleStyle,
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                "La génération de factures dans WinnaStock est un processus fluide conçu pour offrir aux vendeurs et aux "
                "managers une expérience efficace et précise. Voici comment fonctionne ce processus : "
                "Lorsqu'un vendeur ou un manager souhaite créer une facture, tout commence par la saisie des "
                "informations du client. Un formulaire client permet de recueillir tous les détails essentiels, "
                "tels que le nom du client, son adresse, ses coordonnées, etc. "
                "Ensuite, l'élément clé du processus est la création de la facture en elle-même. Les vendeurs peuvent "
                "ajouter à la facture tous les produits que le client souhaite acheter. Chaque élément de la facture comprend "
                "des informations détaillées, notamment le produit, la quantité (exprimée en unité, dizaine, carton, etc.),  "
                "le prix unitaire et d'autres détails pertinents. "
                "Après avoir constitué la facture, le vendeur est redirigé vers une étape cruciale : la vérification. "
                "À ce stade, il s'agit de s'assurer que les produits choisis par le client sont effectivement disponibles en "
                "stock. Le vendeur peut consulter les données de gestion de stock de l'application ou effectuer une vérification "
                "physique, garantissant ainsi la précision de la facture. "
                "Une fois la vérification réussie et les produits confirmés disponibles, le client est invité à "
                "confirmer sa sélection. Il peut certifier qu'il a choisi les produits indiqués et qu'il souhaite les acheter. "
                "Enfin, pour une expérience utilisateur optimale, le processus offre une flexibilité totale. "
                "Le vendeur peut apporter des modifications à la facture si le client change d'avis sur un "
                "produit ou souhaite ajuster sa sélection. "
                "La génération de facture dans WinnaStock combine précision, simplicité et personnalisation "
                "pour offrir une expérience fluide et satisfaire à la fois les besoins du vendeur et ceux du client.",
                textAlign: TextAlign.justify,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
