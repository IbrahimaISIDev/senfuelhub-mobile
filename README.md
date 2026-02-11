# SenFuelHub Mobile

Application mobile Flutter pour la gestion des stations-service SenFuelHub.

## 🏗️ Architecture

### Structure du Projet
```
lib/
├── core/                    # Cœur applicatif
│   ├── constants/           # URLs, clés API
│   ├── network/             # HTTP client
│   ├── security/            # JWT, tokens
│   └── utils/               # Utilitaires
├── data/                    # Couche données
│   ├── datasources/         # API locales/distantes
│   ├── models/              # Modèles de données
│   └── repositories/        # Implémentations
├── domain/                  # Logique métier
│   ├── entities/            # Entités pures
│   ├── repositories/        # Interfaces
│   └── usecases/            # Cas d'usage
└── presentation/            # UI
    ├── pages/               # Écrans
    ├── widgets/             # Composants réutilisables
    └── themes/              # Thèmes
```

### Technologies Utilisées
- **State Management**: Flutter BLoC + Equatable
- **HTTP**: Dio + Retrofit (génération automatique)
- **Sécurité**: Flutter Secure Storage
- **Navigation**: Go Router
- **UI**: Material 3 + Custom Components
- **Localisation**: Flutter Localizations (fr/en)

## 🚀 Démarrage Rapide

### Prérequis
- Flutter SDK >= 3.7.0
- Dart SDK >= 3.1.0
- Backend SenFuelHub démarré (http://localhost:8080)

### Installation
```bash
# Cloner le dépôt
git clone <repository-url>
cd station_mobile

# Installer les dépendances
flutter pub get

# Générer les classes JSON
dart run build_runner build

# Lancer l'application
flutter run
```

### Configuration Backend
Assurez-vous que le backend est accessible sur `http://localhost:8080` avec les endpoints suivants :
- `POST /api/v1/auth/login` - Authentification
- `GET /api/v1/stations` - Liste des stations
- etc.

## 📱 Fonctionnalités

### ✅ Implémentées
- [x] Architecture Clean Architecture
- [x] Configuration multi-tenant
- [x] Authentification JWT avec refresh tokens
- [x] Page de connexion
- [x] Client API généré automatiquement
- [x] Stockage sécurisé des tokens

### 🚧 En Développement
- [ ] Tableau de bord
- [ ] Liste des stations
- [ ] Gestion des pompes
- [ ] Transactions
- [ ] Rapports
- [ ] Mode hors-ligne

### 📋 Planifiées
- [ ] Notifications push
- [ ] Géolocalisation
- [ ] Export PDF
- [ ] Camera pour documents
- [ ] Synchronisation automatique

## 🔧 Configuration

### Variables d'Environnement
Créez un fichier `.env` à la racine :
```env
BASE_URL=http://localhost:8080
API_VERSION=/api/v1
```

### Comptes de Test
- **Tenant ID**: `total`
- **Username**: `mamadou.diop`
- **Password**: `Dakar2024!`

## 🧪 Tests

### Lancer les tests
```bash
flutter test
```

### Tests avec couverture
```bash
flutter test --coverage
```

## 📦 Déploiement

### Android
```bash
flutter build apk --release
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

## 🤝 Contribution

1. Fork le projet
2. Créer une branche feature (`git checkout -b feature/amazing-feature`)
3. Commit les changements (`git commit -m 'Add amazing feature'`)
4. Push vers la branche (`git push origin feature/amazing-feature`)
5. Ouvrir une Pull Request

## 📝 Licence

Ce projet est sous licence MIT - voir le fichier [LICENSE](LICENSE) pour détails.

## 📞 Support

Pour toute question ou support :
- Backend: http://localhost:8080/swagger-ui/index.html
- Documentation: `/docs`
- Issues: GitHub Issues

---

**Développé avec ❤️ pour SenFuelHub**
