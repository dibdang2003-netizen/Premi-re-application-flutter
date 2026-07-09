import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(
        child: ListView(
          children: [
            SizedBox(
              height: 80,
              child: DrawerHeader(
                decoration:  BoxDecoration(
                  color: Colors.blueAccent,
                ),
                child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                Image.asset("assets/images/image-isept.webp"),

                Text("Menu")
              ],
              )),
              
            ),
            ListTile (
              tileColor: Colors.amber,
              trailing: Icon(Icons.chevron_right),
              title: Text("profil"),
              onTap:() {
                  Navigator.pushNamedAndRemoveUntil(
                      context,
                     "/profil",
                      (predicate)=> false,

                      );
              },
                
              ),
                SizedBox(height: 20,),
                ListTile (
              tileColor: Colors.amber,
              trailing: Icon(Icons.chevron_right),
              title: Text("parametres"),
              onTap:() {
                  Navigator.pushNamedAndRemoveUntil(
                      context,
                     "/parametres",
                      (predicate)=> false,

                      );
              },
                
              ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(76, 175, 80, 1),
        foregroundColor: Colors.white,
        title: const Text( "App INGC ESMT"),
        centerTitle: true,
        //leading: Icon(Icons.person),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          tooltip: 'Menu',
          onPressed: () {
            // Action à effectuer lorsque l'icône est pressée
            print("Page de profil ici");
            Navigator.pushNamed(context, '/profil');
          },
        ),
        // actions: [
        //  IconButton(
        //   icon: const Icon(Icons.person),
        //   tooltip: 'Rechercher',
        //   onPressed: () {
        //     Navigator.pushNamed(context, '/profil');
        //   },
        // ),
        // ],
      ),
      body:  Center(
        child: Container(
          margin:EdgeInsets.all(20),
          width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10)),

            border: Border.all(color: Colors.green, width: 4)),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              spacing: 20,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  margin: EdgeInsets.all(10),

                  child: Card(
                    elevation: 10,
                    child: ClipRRect(borderRadius: BorderRadius.circular(50),
                      child: Image.asset("assets/images/image-isept.webp", width: 200, height: 200))),
                ),
                Container(width: 200, height: 200, color: Colors.red,),
                Container(
                  margin: EdgeInsets.all(20),
                  child: ClipRRect( borderRadius: BorderRadius.circular(50),

                    child: Image.asset("assets/images/image-isept.webp", width: 200, height: 200))),
                Container(width: 200,height: 200,color: const Color.fromARGB(255, 12, 203, 124),
            
                ),
                Text("Bienvenue"),
                Text("Ceci est la page d'accueil"),

                 Container(
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    border : Border.all(color: Colors.black, width: 3),
                    borderRadius: BorderRadius.all (Radius.circular(20)),
                    

                  ),
                  child: Image.asset("assets/images/image-isept.webp", width: 200, height: 200)),
              ],
            
            ),
          ),
        )
      )
      
    );

  }
}