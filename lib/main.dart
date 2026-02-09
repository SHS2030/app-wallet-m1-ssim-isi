import 'package:app_2_ssim_wallet/app_state.dart';
import 'package:app_2_ssim_wallet/utils/routeur.dart';
import 'package:app_2_ssim_wallet/utils/theme_perso.dart';
import 'package:app_2_ssim_wallet/views/page_accueil.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => AppState(),
      child: MonApplication(),
    ),
  );
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  build(BuildContext context) {
    print("Construction de l'application");
    context
        .watch<
          AppState
        >(); // S'abonne aux changements de AppState pour reconstruire l'application

    return MaterialApp(
      initialRoute: Routeur.routeInitiale,
      routes: Routeur.routes,
      //locale: Locale('fr', 'FR'),
      supportedLocales: [Locale('fr', 'FR'), Locale('en', 'US')],
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      debugShowCheckedModeBanner: false,
      theme: ThemePerso.modeClair,
      darkTheme: ThemePerso.modeSombre,
      themeMode: AppState().themeChoisi != null
          ? AppState().themeChoisi == "ModeClair"
                ? ThemeMode.light
                : ThemeMode.dark
          : ThemeMode.system,
      onUnknownRoute: (settings) =>
          MaterialPageRoute(builder: (context) => PageAccueil()),
    );
  }
}
