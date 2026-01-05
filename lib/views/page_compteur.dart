import 'package:app_2_ssim_wallet/components/drawer_perso.dart';
import 'package:flutter/material.dart';

class PageCompteur extends StatefulWidget {
  const PageCompteur({super.key});

  @override
  State<PageCompteur> createState() => _PageCompteurState();
}

class _PageCompteurState extends State<PageCompteur> {
  int _val = 0;

  @override
  Widget build(BuildContext context) {
    print("Construction de la page de compteur");

    return Scaffold(
      drawer: DrawerPerso(),
      appBar: AppBar(title: Text("Compteur")),
      body: Center(
        child: SafeArea(
          bottom: true,
          child: Container(
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 3,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("$_val", style: Theme.of(context).textTheme.headlineLarge),
                Text("Cliquer sur le bouton 'plus' pour incrémenter"),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("Ajout d'une valeur");
          _val++;
          setState(() {});
          print("La valeur est : $_val");
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
