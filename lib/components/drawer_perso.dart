import 'package:flutter/material.dart';

class DrawerPerso extends StatelessWidget {
  const DrawerPerso({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          // Entête
          SizedBox(height: 100, child: DrawerHeader(child: Text("Menu"))),
          // Corps
          ListTile(
            tileColor: Theme.of(context).colorScheme.onPrimary,
            title: Text("Accueil"),
            leading: Icon(Icons.home),
            trailing: Icon(Icons.chevron_right),
            onTap: () {
              print("Navigation vers la page d'accueil");
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/page-accueil',
                (predicate) => false,
              );
            },
          ),
          SizedBox(height: 20),
          ListTile(
            tileColor: Theme.of(context).colorScheme.onPrimary,
            title: Text("Compteur"),
            leading: Icon(Icons.countertops),
            trailing: Icon(Icons.chevron_right),
            onTap: () {
              print("Navigation vers la page de compteur");
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/page-compteur',
                (predicate) => false,
              );
            },
          ),
          SizedBox(height: 20),
          ListTile(
            tileColor: Theme.of(context).colorScheme.onPrimary,
            title: Text("Wallet"),
            leading: Icon(Icons.wallet),
            trailing: Icon(Icons.chevron_right),
            onTap: () {
              print("Navigation vers la page de Wallet");
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/page-wallet',
                (predicate) => false,
              );
            },
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
