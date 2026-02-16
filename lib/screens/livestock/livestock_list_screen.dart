import 'package:ceres_app/models/animals.dart';
import 'package:flutter/material.dart';

class LivestockListScreen extends StatelessWidget {
  final List<Animal> animals = [
    Animal(id: '1', tag: '2314', species: 'cattle', status: 'Healthy', battery: '85', latitude: '0', longitude: '0'),
    Animal(id: '2', tag: '9451', species: 'Goat', status: 'Sick', battery: '45', latitude: '0', longitude: '0'),
    Animal(id: '3', tag: '1002', species: 'Sheep', status: 'Healthy', battery: '92', latitude: '0', longitude: '0'),
    Animal(id: '4', tag: '0082', species: 'Pig', status: 'Healthy', battery: '78', latitude: '0', longitude: '0'),
  ];

   LivestockListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final grouped = <String, List<Animal>>{};
    for (var animal in animals){
      grouped.putIfAbsent(animal.species, () => []).add(animal);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Livestock by Section')),
      body: ListView(
        children: grouped.entries.map((entry) {
          return ExpansionTile(
            title: Text(entry.key),
            children: entry.value.map((animal){
              return ListTile(
                title: Text(animal.tag),
                subtitle: Text("Battery: ${animal.battery}%, Status: ${animal.status}"),
                trailing: Text(animal.status),
              );
            }).toList(),
          );
        }).toList(),
      ),
    );}
  }
