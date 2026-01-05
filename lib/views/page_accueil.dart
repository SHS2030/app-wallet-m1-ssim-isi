import 'dart:convert';

import 'package:app_2_ssim_wallet/components/drawer_perso.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  List<Map<String, dynamic>> utilisateurs = [];

  @override
  void initState() {
    super.initState();
    // Chargement des utilisateurs depuis une source externe(API, base de données firestore, etc.)
    // response = await http.get()....
    // D'autres instructions
    http.get(Uri.parse("https://jsonplaceholder.typicode.com/users")).then((
      response,
    ) {
      // Traitement de la réponse
      if (response.statusCode == 200) {
        print(response.body);
        var resultat = jsonDecode(response.body);
        utilisateurs = List<Map<String, dynamic>>.from(resultat);
        setState(() {});
      } else {
        print("Un problème est survenu : code : ${response.statusCode}");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerPerso(),
      appBar: AppBar(title: Text("Accueil")),
      body: Center(
        child: ListView.builder(
          itemBuilder: (context, index) {
            return ListTile(
              leading: CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(
                  "https://i.pravatar.cc/150?img=${utilisateurs[index]["id"]}",
                ),
              ),
              title: Text(utilisateurs[index]["name"]),
              subtitle: Text(utilisateurs[index]["email"]),
            );
          },
          itemCount: utilisateurs.length,
        ),
      ),
    );
  }
}
