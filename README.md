# Smart Pet Manager (BIM493 Assignment #2)

A simple Flutter app demonstrating OOP concepts via a pet list (Dog, Cat, Bird).

## Features
- Abstract base class `Pet` with abstract method `makeSound()`
- Inheritance: `Dog`, `Cat`, `Bird` extend `Pet`
- Interface: `Friendly` implemented by pets
- Mixin: `Flyable` mixed into `Bird`
- Constructors: default and named (e.g., `Dog.puppy`, `Cat.kitten`, `Bird.chick`)
- Keywords: uses `static` (total pet count), `super`, and `this`
- UI: List of pet cards and bottom text showing total number of pets

## Run
```bash
flutter pub get
flutter run
```

## Structure
```
lib/
  main.dart            # UI: list + bottom total
  models/
    pet.dart           # OOP model: Pet, Dog, Cat, Bird, Friendly, Flyable
```

## Notes
- Total pet count is tracked via `Pet.totalPets` and displayed at the bottom.
- Analyzer is clean: `flutter analyze` -> No issues found.

# smart_pet_manager

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
