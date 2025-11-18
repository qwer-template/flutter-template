# Flutter Template Makefile
# Simplifies common development tasks

.PHONY: help setup get clean build-runner watch test analyze fix format run-dev run-prod clean-all

# Default target
help:
	@echo "Flutter Template - Available commands:"
	@echo "  make setup        - Initial project setup (get dependencies + code generation)"
	@echo "  make get          - Get dependencies"
	@echo "  make clean        - Clean build artifacts"
	@echo "  make build-runner - Run code generation"
	@echo "  make watch        - Watch for changes and regenerate code"
	@echo "  make test         - Run tests"
	@echo "  make analyze      - Analyze code"
	@echo "  make fix          - Fix auto-fixable issues"
	@echo "  make format       - Format code"
	@echo "  make run-dev      - Run app in development mode"
	@echo "  make clean-all    - Deep clean (flutter clean + get + generate)"

# Initial project setup
setup: get build-runner
	@echo "✅ Project setup complete!"

# Get dependencies
get:
	@echo "📦 Getting dependencies..."
	flutter pub get

# Clean build artifacts
clean:
	@echo "🧹 Cleaning build artifacts..."
	flutter clean

# Run code generation
build-runner:
	@echo "🔨 Running code generation..."
	flutter pub run build_runner build --delete-conflicting-outputs

# Watch mode for code generation
watch:
	@echo "👀 Watching for changes..."
	flutter pub run build_runner watch --delete-conflicting-outputs

# Run tests
test:
	@echo "🧪 Running tests..."
	flutter test

# Analyze code
analyze:
	@echo "🔍 Analyzing code..."
	flutter analyze

# Fix auto-fixable issues
fix:
	@echo "🔧 Fixing issues..."
	dart fix --apply

# Format code
format:
	@echo "✨ Formatting code..."
	dart format .

# Run in development mode
run-dev:
	@echo "🚀 Running in development mode..."
	flutter run

# Run in production mode
run-prod:
	@echo "🚀 Running in production mode..."
	flutter run --release

# Deep clean
clean-all: clean get build-runner
	@echo "✅ Deep clean complete!"
