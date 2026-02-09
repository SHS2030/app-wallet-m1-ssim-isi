import 'package:flutter/material.dart';

class PageDetailProfil extends StatefulWidget {
  const PageDetailProfil({super.key});

  @override
  State<PageDetailProfil> createState() => _PageDetailProfilState();
}

class _PageDetailProfilState extends State<PageDetailProfil> {
  @override
  Widget build(BuildContext context) {
    // Récupération des données transmises en paramètre
    Map<String, dynamic> paramRecu =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    print("Les données reçu en paramètres : ");
    print(paramRecu["id"]);
    print(paramRecu["image"]);
    print(paramRecu["name"]);
    print(paramRecu["email"]);

    return Scaffold(
      appBar: AppBar(
        title: Text("Profil - ${paramRecu["name"]}"),
      ),
    );
  }
}
