import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  // Stocker l'instance unique de AppState
  static final AppState _instance = AppState._internal();
  // Fournir une méthode d'accès à l'instance unique de AppState
  factory AppState() => _instance;
  // Le constructeur privé de AppState pour empêcher la création d'autres instances
  AppState._internal();
  // Les variables d'état globales de l'application à observer et à modifier
  String? themeChoisi;
  double soldeWallet = 0.0;

  void update(VoidCallback callback) {
    callback();
    notifyListeners(); // Notifier tous les observateurs pour qu'ils se reconstruisent
  }
}
