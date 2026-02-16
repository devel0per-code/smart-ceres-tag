import 'package:flutter/foundation.dart';
import 'package:ceres_app/models/animals.dart';

class AnimalProvider extends ChangeNotifier{
  List<Animal> _animals = [];

  List<Animal> get animals => _animals;

  void setAnimals(List<Animal> animals){
    _animals = animals;
    notifyListeners();
  }

  List<Animal> getAnimalsByStatus(String sections){
    return _animals.where((animal) => animal.status == sections).toList();
  }
}