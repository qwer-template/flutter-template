# Contributing to Flutter Template

Thank you for considering contributing to this Flutter template! This document outlines the process and guidelines for contributing.

## Getting Started

1. Fork the repository
2. Clone your fork: `git clone https://github.com/YOUR_USERNAME/flutter-template.git`
3. Create a new branch: `git checkout -b feature/your-feature-name`
4. Make your changes
5. Run tests and ensure code quality
6. Commit your changes
7. Push to your fork
8. Create a Pull Request

## Development Setup

### Prerequisites

- Flutter SDK (>= 3.9.0)
- Dart SDK (>= 3.9.0)

### Initial Setup

```bash
# Install dependencies
flutter pub get

# Generate code
flutter pub run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

### Using Makefile (Recommended)

```bash
# Complete setup
make setup

# Watch for changes
make watch

# Run tests
make test

# Analyze code
make analyze
```

## Code Standards

### Dart Style Guide

- Follow the [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Use `dart format` before committing
- Run `flutter analyze` to check for issues

### Architecture Guidelines

This template follows Clean Architecture principles:

1. **Domain Layer**: Business logic, models, and repository interfaces
2. **Data Layer**: Repository implementations, data sources, and API clients
3. **Presentation Layer**: UI, widgets, and state management

### Naming Conventions

- **Files**: Use snake_case (e.g., `user_repository.dart`)
- **Classes**: Use PascalCase (e.g., `UserRepository`)
- **Variables/Functions**: Use camelCase (e.g., `getUserData`)
- **Constants**: Use lowerCamelCase (e.g., `maxRetryAttempts`)

### Code Organization

```
lib/
├── domain/        # Business logic
├── data/          # Data layer
├── presentation/  # UI layer
├── di/            # Dependency injection
└── routes/        # Routing
```

## Commit Message Guidelines

Follow the [Conventional Commits](https://www.conventionalcommits.org/) specification:

- `feat:` New feature
- `fix:` Bug fix
- `docs:` Documentation changes
- `style:` Code style changes (formatting, etc.)
- `refactor:` Code refactoring
- `test:` Adding or updating tests
- `chore:` Maintenance tasks

Example:
```
feat: add user authentication feature
fix: resolve navigation issue on home page
docs: update README with setup instructions
```

## Pull Request Process

1. Ensure your code passes all tests: `make test`
2. Run code analysis: `make analyze`
3. Format your code: `make format`
4. Update documentation if needed
5. Update CHANGELOG.md with your changes
6. Create a Pull Request with a clear description of changes

## Code Review

All submissions require review. We use GitHub pull requests for this purpose.

### Review Criteria

- Code quality and consistency
- Test coverage
- Documentation completeness
- Performance considerations
- Security best practices

## Testing

- Write tests for new features
- Ensure existing tests pass
- Aim for good test coverage
- Include unit tests, widget tests, and integration tests where appropriate

```bash
# Run all tests
flutter test

# Run specific test
flutter test test/path/to/test_file.dart
```

## Questions or Issues?

If you have questions or encounter issues:

1. Check existing issues and pull requests
2. Create a new issue with detailed information
3. Join our community discussions

## License

By contributing, you agree that your contributions will be licensed under the same license as the project.

Thank you for contributing!
