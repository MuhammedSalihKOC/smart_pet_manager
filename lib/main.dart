import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'models/pet.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Pet Manager',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: false,
      ),
      debugShowCheckedModeBanner: false,
      home: const PetListPage(),
    );
  }
}

class PetListPage extends StatefulWidget {
  const PetListPage({super.key});

  @override
  State<PetListPage> createState() => _PetListPageState();
}

class _PetListPageState extends State<PetListPage> {
  late final List<Pet> pets;

  @override
  void initState() {
    super.initState();
    // Create multiple pet instances using different constructors
    Pet.totalPets = 0; // ensure total count reflects current list only
    pets = [
      Dog('Buddy', 3, 'Golden Retriever'),
      Cat('Mia', 2, isIndoor: false),
      Bird('Tweety', 1, 'Canary'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Pet Manager'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: pets.length,
        itemBuilder: (context, index) {
          final pet = pets[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: _buildLeadingIcon(pet),
              title: _titleFor(pet),
              subtitle: Text(_soundOnly(pet)),
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        color: Colors.transparent,
        padding: const EdgeInsets.all(16),
        child: Text(
          'Total Pets: ${Pet.totalPets}',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }

  Widget _buildLeadingIcon(Pet pet) {
    if (pet is Dog) return Icon(MdiIcons.paw);
    if (pet is Cat) return Icon(MdiIcons.cat);
    if (pet is Bird) return Icon(MdiIcons.bird);
    return const Icon(Icons.help_outline);
  }

  Widget _titleFor(Pet pet) {
    final type = pet is Dog
        ? 'Dog'
        : pet is Cat
            ? 'Cat'
            : pet is Bird
                ? 'Bird'
                : 'Pet';
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: '$type: ', style: const TextStyle(fontWeight: FontWeight.bold)),
          TextSpan(text: pet.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  String _soundOnly(Pet pet) {
    return pet.makeSound();
  }
}
