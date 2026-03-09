import 'package:flutter/material.dart';
import '../models/registrant_model.dart';

class RegistrationProvider extends ChangeNotifier {
  final List<Registrant> _items = [];

  List<Registrant> get registrants => List.unmodifiable(_items);

  int get count => _items.length;

  void addRegistrant(Registrant r) {
    _items.add(r);
    notifyListeners();
  }

  void removeRegistrant(String id) {
    _items.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  Registrant? findById(String id) {
    try {
      return _items.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }

  bool emailExists(String email) {
    return _items.any((e) => e.email.toLowerCase() == email.toLowerCase());
  }
}