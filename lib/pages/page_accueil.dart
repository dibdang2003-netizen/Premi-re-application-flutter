import 'package:flutter/material.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 8, 87, 12),
        foregroundColor: Colors.white,
        title: const Text('App INGCl'),
        centerTitle: true,
         //leading:  Icon(Icons.person),
         leading: IconButton(
            icon: const Icon(Icons.person),
            tooltip: 'Profil',
            onPressed: () {
             // instruction pour naviguer vers la page de profil
                print('page de profil ici');
                Navigator.pushNamed(context, "/profil");
                },
         ),

        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Recherche',
            onPressed: () {
                // instruction pour naviguer vers la page de recherche
              print('page de recherche ici');
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Paramètres',
            onPressed: () {
              // insruction pour naviguer vers la page de parametre
              print('page de parametre ici');
            },
          ),
        ],
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Text('Bienvenue!!!'),
            Text('Ceci est la page d/accueil de l\'application'),
            Text('Ceci est la page d/accueil de l\'application'),
            Text('Ceci est la page d/accueil de l\'application'),
            Text('Ceci est la page d/accueil de l\'application'),
          ],
        )
      ),
    );
  }
}
