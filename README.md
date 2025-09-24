# Winnastock - Application de Gestion de Stock

## 📱 Description

**Winnastock** est une application mobile et web de gestion de stock développée avec Flutter. Elle permet aux entreprises de gérer leur inventaire, leurs factures, leurs clients et leurs événements de manière efficace et intuitive.

## 🚀 Fonctionnalités Principales

### 📊 Gestion de Stock
- Ajout, modification et suppression de produits
- Suivi des quantités en stock
- Historique des mouvements de stock
- Gestion des catégories de produits
- Images des produits avec support base64

### 💰 Gestion des Factures
- Création et édition de factures
- Gestion des clients et entreprises
- Suivi des paiements (réglés/non réglés)
- Historique des factures
- Génération de factures pour événements

### 👥 Gestion des Clients et Employés
- Base de données clients
- Gestion des employés
- Profils utilisateurs détaillés
- Système d'authentification

### 📅 Gestion des Événements
- Création et gestion d'événements
- Association de produits aux événements
- Facturation spécifique aux événements
- Suivi des quantités par événement

### 📈 Statistiques et Rapports
- Tableaux de bord avec graphiques (fl_chart)
- Statistiques de vente
- Rapports de performance
- Analyses des bénéfices

### 💳 Système de Paiement
- Gestion des méthodes de paiement
- Historique des paiements
- Support multi-devises
- Intégration de différents moyens de paiement

## 🛠️ Technologies Utilisées

### Framework et SDK
- **Flutter** : Framework de développement cross-platform
- **Dart** : Langage de programmation
- **Provider** : Gestion d'état

### Dépendances Principales
- `provider: ^6.0.5` - Gestion d'état
- `shared_preferences: ^2.2.1` - Stockage local
- `http_parser: ^4.0.2` - Parsing HTTP
- `fl_chart: ^0.69.0` - Graphiques et statistiques
- `image_picker: ^1.0.4` - Sélection d'images
- `intl: ^0.18.1` - Internationalisation
- `path_provider: ^2.1.1` - Gestion des chemins
- `font_awesome_flutter: ^10.8.0` - Icônes
- `pdf: ^3.11.1` - Génération de PDF
- `share_plus: ^10.0.2` - Partage de contenu

### Architecture
- **Pattern MVC** avec séparation claire des responsabilités
- **Provider Pattern** pour la gestion d'état
- **Observer Pattern** pour la communication entre composants
- **Responsive Design** avec support mobile et web

## 📁 Structure du Projet

```
lib/
├── engine/                 # Moteur de l'application
│   ├── corps/             # Corps principal de l'app
│   ├── entite/            # Entités métier
│   └── interface/         # Interfaces et contrats
├── model/                 # Modèles de données
│   ├── Model.dart         # Modèle principal
│   ├── SendRequest.dart   # Gestion des requêtes HTTP
│   └── guard_api.php      # API backend
├── providers/             # Providers pour l'état
│   ├── data_provider.dart
│   └── user_provider.dart
├── vues/                  # Interface utilisateur
│   ├── mobile_vues/       # Vues mobiles
│   │   ├── small_screen/  # Écrans petits
│   │   ├── medium_screen/ # Écrans moyens
│   │   └── large_screen/  # Écrans grands
│   └── web_vues/          # Vues web
├── utils/                 # Utilitaires
└── main.dart              # Point d'entrée
```

## 🚀 Installation et Configuration

### Prérequis
- Flutter SDK (version >=2.19.6)
- Dart SDK
- Android Studio / VS Code
- Git

### Installation

1. **Cloner le repository**
   ```bash
   git clone [URL_DU_REPO]
   cd Stock
   ```

2. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

3. **Configuration de l'environnement**
   ```bash
   flutter doctor
   ```

4. **Lancer l'application**
   ```bash
   flutter run
   ```

### Configuration Backend

L'application nécessite un backend PHP avec les endpoints suivants :
- `/WWEngine/Controleurs/CREDProduct_WW.php`
- `/WWEngine/Controleurs/AddImage_WW.php`

## 📱 Fonctionnalités Détaillées

### Authentification
- Inscription avec validation par code
- Connexion sécurisée
- Gestion des sessions
- Récupération de mot de passe

### Gestion des Produits
- Ajout avec images
- Catégorisation
- Gestion des prix et devises
- Suivi des quantités
- Historique des modifications

### Facturation
- Création de factures détaillées
- Gestion des clients
- Calcul automatique des totaux
- Support multi-devises
- Génération de PDF

### Événements
- Création d'événements
- Association de produits
- Facturation par événement
- Suivi des stocks par événement

## 🎨 Interface Utilisateur

### Design Responsive
- Support mobile (portrait uniquement)
- Interface web adaptative
- Thème personnalisé
- Navigation intuitive

### Composants UI
- Boutons personnalisés
- Formulaires avec validation
- Graphiques interactifs
- Modales et alertes

## 🔧 Configuration

### Variables d'Environnement
- Configuration des URLs API
- Paramètres de base de données
- Clés d'API (si nécessaire)

### Personnalisation
- Thème de l'application
- Logos et images
- Couleurs de marque

## 📊 Base de Données

L'application utilise une base de données SQL avec les tables principales :
- Users
- Products
- Invoices
- Clients
- Events
- Payments
- Stock movements

## 🔒 Sécurité

- Authentification sécurisée
- Validation des données
- Protection contre les injections SQL
- Chiffrement des données sensibles

## 📈 Performance

- Optimisation des requêtes
- Mise en cache des données
- Lazy loading des images
- Gestion efficace de la mémoire

## 🤝 Contribution

1. Fork le projet
2. Créer une branche feature (`git checkout -b feature/AmazingFeature`)
3. Commit les changements (`git commit -m 'Add some AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📄 Licence

Ce projet est sous licence [LICENSE_TYPE]. Voir le fichier `LICENSE` pour plus de détails.

## 👥 Équipe

- **Développeur Principal** : [Nom]
- **Designer UI/UX** : [Nom]
- **Testeur** : [Nom]

## 📞 Support

Pour toute question ou support :
- Email : [email@example.com]
- Téléphone : [numéro]
- Site web : [URL]

## 🔄 Versions

- **Version actuelle** : 1.0.1
- **Build number** : 1.2
- **Dernière mise à jour** : [Date]

---

**Winnastock** - Votre solution complète de gestion de stock et de facturation.
