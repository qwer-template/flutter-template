# Flutter Template

A production-ready Flutter template with clean architecture, dependency injection, and comprehensive UI components.

## Features

- **Clean Architecture**: Separation of concerns with Domain, Data, and Presentation layers
- **Dependency Injection**: Using `get_it` and `injectable` for managing dependencies
- **State Management**: Combines Provider for UI state with get_it for business logic
- **Routing**: Declarative routing with `go_router`
- **Database**: Local data persistence with `Drift`
- **Network**: Type-safe API calls with `Retrofit` and `Dio`
- **UI Components**: Comprehensive library of reusable custom widgets
- **Code Generation**: Automated code generation for serialization, DI, and API clients

## Project Structure

```
lib/
├── di/                         # Dependency Injection
│   ├── injection.dart         # DI configuration
│   ├── injection.config.dart  # Generated DI code
│   └── app_module.dart        # Module definitions
├── domain/                     # Domain Layer (Business Logic)
│   ├── model/                 # Domain models
│   ├── repository/            # Repository interfaces
│   └── usecase/               # Use cases
├── data/                       # Data Layer
│   ├── infrastructure/
│   │   ├── mapper/           # Data <-> Domain mappers
│   │   └── repository/       # Repository implementations
│   └── source/
│       ├── local/            # Local data sources (DB, Preferences)
│       └── remote/           # Remote data sources (API)
├── presentation/               # Presentation Layer
│   ├── page/                 # App pages/screens
│   ├── state/                # State notifiers
│   ├── theme/                # Theme configuration
│   └── ui/
│       └── widgets/          # Reusable UI components
└── routes/                    # Routing configuration
```

## Architecture

```
┌─────────────────────────────────────────┐
│           Presentation Layer            │
│  (Widget + ChangeNotifier/Notifier)     │
│         ↓ Provider manages state        │
└─────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────┐
│           Domain Layer                  │
│         (UseCase + Repository)          │
│         ↓ get_it dependency injection   │
└─────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────┐
│            Data Layer                   │
│  (Repository Impl + DataSource + API)   │
│         ↓ get_it dependency injection   │
└─────────────────────────────────────────┘
```

### Responsibilities

1. **get_it (injectable)** - Manages all business layer dependencies
   - Repository
   - UseCase
   - DataSource
   - Services

2. **Provider (ChangeNotifier)** - Manages UI state
   - Page state
   - Reactive updates
   - Widget communication

3. **Direct getIt usage** - Simple scenarios
   - Stateless pages
   - Utilities and services

## Getting Started

### Prerequisites

- Flutter SDK (>= 3.9.0)
- Dart SDK (>= 3.9.0)

### Installation

1. Clone the repository
```bash
git clone <repository-url>
cd flutter-template
```

2. Install dependencies
```bash
flutter pub get
```

3. Generate code
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. Configure environment
   - Update `lib/di/app_module.dart` with your API base URL and app ID
   - Or create environment-specific configuration files

5. Run the app
```bash
flutter run
```

## Usage Examples

### Simple Page - Direct UseCase (No State Management)

```dart
class AgreementPage extends StatefulWidget {
  @override
  State<AgreementPage> createState() => _AgreementPageState();
}

class _AgreementPageState extends State<AgreementPage> {
  late final GetAgreementUseCase _getAgreementUseCase;

  @override
  void initState() {
    super.initState();
    _getAgreementUseCase = getIt<GetAgreementUseCase>();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _getAgreementUseCase.call('privacy_policy'),
      builder: (context, snapshot) {
        // UI implementation
      },
    );
  }
}
```

### Complex Page - With ChangeNotifier (State Management)

```dart
// 1. Create Notifier
@injectable
class AgreementNotifier extends ChangeNotifier {
  final GetAgreementUseCase _getAgreementUseCase;

  AgreementNotifier(this._getAgreementUseCase);

  AgreementDetail? _agreement;
  AgreementDetail? get agreement => _agreement;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadAgreement(String code) async {
    _isLoading = true;
    notifyListeners();

    _agreement = await _getAgreementUseCase.call(code);
    _isLoading = false;
    notifyListeners();
  }
}

// 2. Use in Widget
class AgreementPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => getIt<AgreementNotifier>()..loadAgreement('privacy_policy'),
      child: Consumer<AgreementNotifier>(
        builder: (context, notifier, child) {
          if (notifier.isLoading) return CircularProgressIndicator();
          return Text(notifier.agreement?.title ?? '');
        },
      ),
    );
  }
}
```

## Development

### Code Generation

Run code generation after modifying:
- API service definitions
- JSON serializable models
- Injectable dependencies
- Database tables

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Watch mode for continuous generation:
```bash
flutter pub run build_runner watch --delete-conflicting-outputs
```

### Adding New Features

1. **Define domain model** in `lib/domain/model/`
2. **Create repository interface** in `lib/domain/repository/`
3. **Implement use case** in `lib/domain/usecase/`
4. **Implement repository** in `lib/data/infrastructure/repository/`
5. **Create data sources** in `lib/data/source/`
6. **Build UI** in `lib/presentation/page/`

## UI Components

The template includes a comprehensive set of custom widgets:
- Buttons (Primary, Secondary, Outlined, Text, Destructive)
- Form Controls (TextField, Checkbox, Radio, Switch, Slider)
- Navigation (TopBar, NavigationBar, Tabs)
- Feedback (Dialog, Toast, Snackbar, Progress, Skeleton)
- Layout (Card, Surface, Divider)
- And more...

Visit `/` route to see the components showcase.

## License

This project is licensed under the MIT License - see the LICENSE file for details.
