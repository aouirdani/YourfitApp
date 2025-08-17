.PHONY: help get clean build run test server install setup analyze format

# Default target
help:
	@echo "Fitness Coach App - Available Commands:"
	@echo ""
	@echo "  make setup      - Complete setup (install deps for Flutter and server)"
	@echo "  make get        - Install Flutter dependencies"
	@echo "  make build      - Generate code with build_runner"
	@echo "  make run        - Run Flutter app on default device"
	@echo "  make run-ios    - Run Flutter app on iOS simulator"
	@echo "  make run-macos  - Run Flutter app on macOS"
	@echo "  make server     - Start mock API server"
	@echo "  make test       - Run Flutter tests"
	@echo "  make analyze    - Run Flutter analyzer"
	@echo "  make format     - Format Dart code"
	@echo "  make clean      - Clean Flutter build artifacts"
	@echo ""

# Complete setup
setup:
	@echo "🚀 Setting up Fitness Coach App..."
	@echo "📦 Installing Flutter dependencies..."
	@flutter pub get
	@echo "🔨 Generating code..."
	@dart run build_runner build --delete-conflicting-outputs
	@echo "📦 Installing server dependencies..."
	@cd server && npm install
	@echo "✅ Setup complete!"
	@echo ""
	@echo "To start developing:"
	@echo "  1. Terminal 1: make server"
	@echo "  2. Terminal 2: make run"

# Flutter dependencies
get:
	flutter pub get

# Generate code
build:
	dart run build_runner build --delete-conflicting-outputs

# Watch and generate code
watch:
	dart run build_runner watch --delete-conflicting-outputs

# Run app on default device
run:
	flutter run

# Run app on iOS simulator
run-ios:
	flutter run -d ios

# Run app on macOS
run-macos:
	flutter run -d macos

# Run app on web
run-web:
	flutter run -d chrome

# Start mock API server
server:
	@echo "🚀 Starting mock API server..."
	@cd server && npm start

# Install server dependencies
install:
	cd server && npm install

# Run tests
test:
	flutter test

# Analyze code
analyze:
	flutter analyze

# Format code
format:
	dart format lib/ test/

# Clean build artifacts
clean:
	flutter clean
	cd ios && rm -rf Pods Podfile.lock
	cd macos && rm -rf Pods Podfile.lock