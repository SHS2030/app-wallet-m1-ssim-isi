import 'package:app_2_ssim_wallet/app_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PageWallet extends StatelessWidget {
  const PageWallet({super.key});

  @override
  Widget build(BuildContext context) {
    print("Construction de la page Wallet");
    context.watch<AppState>(); // S'abonne à AppState

    return Scaffold(
      appBar: AppBar(title: Text("Mon Wallet")),
      body: ListView(
        children: [
          Text("Votre solde : ${AppState().soldeWallet}"),
          SizedBox(height: 100),
          ElevatedButton(
            onPressed: () {
              AppState().update(() {
                AppState().soldeWallet += 50;
              });
            },
            child: Text("Cliquer pour Ajouter 50 F"),
          ),
        ],
      ),
    );
  }
}
