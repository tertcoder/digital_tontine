# 💰 Digital Tontine

> A modern **Group Savings & Lending Application** built with Flutter using Clean Architecture + BLoC.

![Flutter](https://img.shields.io/badge/Flutter-3.22+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.6+-0175C2?logo=dart)
![Architecture](https://img.shields.io/badge/Architecture-Clean-brightgreen)
![State](https://img.shields.io/badge/State-BLoC-purple)

---

## 📱 About

Digital Tontine is a community-based savings and lending platform that enables users to:

- 👥 **Create & manage savings groups**
- 💵 **Make regular contributions**
- 🏦 **Request and manage loans**
- 📊 **Track savings and transactions**

---

## 🏛 Architecture

This project follows **Clean Architecture** with three main layers:

```
┌─────────────────────────────────────────┐
│           PRESENTATION                   │
│    (BLoC, Pages, Widgets)               │
├─────────────────────────────────────────┤
│              DOMAIN                      │
│    (Entities, UseCases, Repositories)   │
├─────────────────────────────────────────┤
│               DATA                       │
│    (Models, DataSources, Repositories)  │
└─────────────────────────────────────────┘
```

### Key Patterns Used

- **BLoC** for state management
- **Dependency Injection** with GetIt
- **Either** for functional error handling
- **Repository Pattern** for data abstraction
- **SOLID Principles** throughout

---

## 📁 Project Structure

```
lib/
├── core/                    # Shared code & utilities
│   ├── config/              # API configuration
│   ├── constants/           # App constants
│   ├── di/                  # Dependency injection
│   ├── errors/              # Exceptions & Failures
│   ├── network/             # HTTP client
│   ├── router/              # Navigation routes
│   ├── theme/               # App theming
│   ├── usecases/            # Base usecase
│   ├── utils/               # Helpers & validators
│   └── widgets/             # Reusable widgets
│
├── features/                # Feature modules
│   ├── auth/                # Authentication
│   ├── groups/              # Savings groups
│   ├── savings/             # Contributions
│   └── loans/               # Loan management
│
├── app.dart                 # App widget
├── main.dart                # Entry point
└── main_screen.dart         # Main navigation shell
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK >= 3.22.0
- Dart SDK >= 3.6.0

### Installation

```bash
# Clone the repository
git clone <repository-url>
cd digital_tontine

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Build

```bash
# Android APK
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web --release
```

---

## 📦 Dependencies

| Package              | Purpose                         |
| -------------------- | ------------------------------- |
| `flutter_bloc`       | State management                |
| `get_it`             | Dependency injection            |
| `dartz`              | Functional programming (Either) |
| `equatable`          | Value equality                  |
| `go_router`          | Navigation                      |
| `http`               | API calls                       |
| `shared_preferences` | Local storage                   |
| `google_fonts`       | Typography                      |
| `intl`               | Formatting                      |
| `fl_chart`           | Charts & graphs                 |

---

## 🎨 Features

### Authentication

- User login & registration
- Session management
- Profile management

### Groups

- Create savings groups
- Manage group members
- Set contribution schedules

### Savings

- Make contributions
- Track contribution history
- View savings summary

### Loans

- Request loans from group funds
- Track loan status
- Manage repayments

---

## 📚 Documentation

Comprehensive architecture documentation is available in the `docs/` folder:

| Document                                                   | Description                                          |
| ---------------------------------------------------------- | ---------------------------------------------------- |
| [ARCHITECTURE_GUIDE.md](docs/ARCHITECTURE_GUIDE.md)        | Complete architecture guide & patterns               |
| [QUICK_REFERENCE.md](docs/QUICK_REFERENCE.md)              | Copy-paste templates for rapid development           |
| [DATA_LAYER.md](docs/layers/DATA_LAYER.md)                 | Data layer guide (Models, DataSources, Repositories) |
| [DOMAIN_LAYER.md](docs/layers/DOMAIN_LAYER.md)             | Domain layer guide (Entities, UseCases)              |
| [PRESENTATION_LAYER.md](docs/layers/PRESENTATION_LAYER.md) | Presentation layer guide (BLoC, Pages, Widgets)      |

---

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```

---

## 📱 Screens

- **Splash Screen** - App initialization
- **Login/Register** - Authentication
- **Dashboard** - Overview & stats
- **Groups List** - All user groups
- **Group Details** - Group management
- **Savings Dashboard** - Contribution tracking
- **Loans Dashboard** - Loan management
- **Profile** - User settings

---

## 🛠 Development

### Adding a New Feature

1. Create the feature folder structure:

```bash
mkdir -p features/new_feature/{data/{datasources,models,repositories},domain/{entities,repositories,usecases},presentation/{bloc,pages,widgets}}
```

2. Follow the [QUICK_REFERENCE.md](docs/QUICK_REFERENCE.md) for templates

3. Register in dependency injection (`core/di/injection_container.dart`)

4. Add routes (`core/router/app_router.dart`)

5. Add BLoC provider (`app.dart`)

### Code Style

- Follow Dart/Flutter conventions
- Use `flutter analyze` before committing
- Format with `dart format .`

---

## 📄 License

This project is licensed under the MIT License.

---

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

---

> Built with ❤️ using Flutter and Clean Architecture
