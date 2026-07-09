import 'package:flutter/material.dart';

class PageProfil extends StatelessWidget {
  const PageProfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(
        child: ListView(
          children: [

            SizedBox(
              height: 80,
              child: DrawerHeader(
                decoration: const BoxDecoration(
                  color: Colors.green,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset("assets/images/image-isept.webp"),
                    const Text(
                      'Menu',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            ListTile(

              tileColor: Colors.amber,
              title: const Text('Accueil', style: TextStyle(color: Colors.blue)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.pushNamed(context, '/accueil');
              },
            ),
            // Divider(color: Colors.white),
            SizedBox(height:20),

            ListTile(
              tileColor: Colors.amber,
              title: const Text('Paramètres', style: TextStyle(color: Colors.blue)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.pushNamed(context, '/parametres');
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: const Text('Profil'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Bienvenue sur la page de profil', style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}