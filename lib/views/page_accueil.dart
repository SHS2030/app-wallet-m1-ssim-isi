import 'dart:convert';

import 'package:app_2_ssim_wallet/app_state.dart';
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
    // http.get(Uri.parse("https://jsonplaceholder.typicode.com/users")).then((
    //   response,
    // ) {
    //   // Traitement de la réponse
    //   if (response.statusCode == 200) {
    //     print(response.body);
    //     var resultat = jsonDecode(response.body);
    //     utilisateurs = List<Map<String, dynamic>>.from(resultat);
    //     setState(() {});
    //   } else {
    //     print("Un problème est survenu : code : ${response.statusCode}");
    //   }
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerPerso(),
      appBar: AppBar(
        title: Text("Accueil"),
        actions: [
          IconButton(
            onPressed: () {
              AppState().update(() {
                AppState().themeChoisi = "ModeClair";
              });
            },
            icon: Icon(Icons.light_mode),
          ),
          IconButton(
            onPressed: () {
              AppState().update(() {
                AppState().themeChoisi = "ModeSombre";
              });
            },
            icon: Icon(Icons.dark_mode),
          ),
        ],
      ),
      body: Center(
        child: ListView.builder(
          itemBuilder: (context, i) {
            return ListTile(
              onTap: () {
                print(
                  "Transmission de paramètres et navigation vers la page détail du profil",
                );
                print("Les données à transmettre sont : ");
                print(utilisateurs[i]["id"]);
                print(
                  "Image : https://i.pravatar.cc/150?img=${utilisateurs[i]["id"]}",
                );
                print(utilisateurs[i]["name"]);
                print(utilisateurs[i]["email"]);
                // Transmission de paramètre dans une page à la navigation
                Navigator.pushNamed(
                  context,
                  '/page-detail-profil',
                  arguments: {
                    "id": utilisateurs[i]["id"],
                    "image":
                        "https://i.pravatar.cc/150?img=${utilisateurs[i]["id"]}",
                    "name": utilisateurs[i]["name"],
                    "email": utilisateurs[i]["email"],
                  },
                );
              },
              leading: CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(
                  "https://i.pravatar.cc/150?img=${utilisateurs[i]["id"]}",
                ),
              ),
              title: Text(utilisateurs[i]["name"]),
              subtitle: Text(utilisateurs[i]["email"]),
            );
          },
          itemCount: utilisateurs.length,
        ),
      ),
    );
  }
}
