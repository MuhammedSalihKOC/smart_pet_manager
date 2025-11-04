abstract class Pet {
  static int totalPets = 0;

  final String name;
  final int age;

  Pet(this.name, this.age) {
    // Count every created pet instance
    Pet.totalPets++;
  }

  Pet.named({required this.name, required this.age}) {
    Pet.totalPets++;
  }

  String info() => '$name is $age year(s) old';

  String makeSound();
}

// Interface (Dart uses abstract classes as interfaces)
abstract class Friendly {
  String interact();
}

// Mixin
mixin Flyable {
  String fly() => 'I am flying high!';
}

class Dog extends Pet implements Friendly {
  final String breed;

  // Default constructor uses super parameters
  Dog(super.name, super.age, this.breed);

  // Named constructor example using this and forwarding to super.named
  Dog.puppy({required String petName, this.breed = 'Mixed'})
      : super.named(name: petName, age: 1);

  @override
  String makeSound() => 'Woof Woof!';

  @override
  String interact() => 'Wags tail and plays fetch';

  @override
  String info() => '${super.info()} (Dog, $breed)';
}

class Cat extends Pet implements Friendly {
  final bool isIndoor;

  // Default constructor using super parameters
  Cat(super.name, super.age, {this.isIndoor = true});

  // Named constructor
  Cat.kitten({required String petName})
      : isIndoor = true,
        super.named(name: petName, age: 1);

  @override
  String makeSound() => 'Meow!';

  @override
  String interact() => 'Purrs and rubs against you';

  @override
  String info() => '${super.info()} (Cat, ${isIndoor ? 'Indoor' : 'Outdoor'})';
}

class Bird extends Pet with Flyable implements Friendly {
  final String species;

  Bird(super.name, super.age, this.species);

  Bird.chick({required String petName, this.species = 'Sparrow'})
      : super.named(name: petName, age: 0);

  @override
  String makeSound() => 'Chirp Chirp!';

  @override
  String interact() => 'Sings a tune and hops around';

  @override
  String info() => '${super.info()} (Bird, $species)';
}


