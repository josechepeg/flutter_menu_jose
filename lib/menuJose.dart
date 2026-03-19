import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      
      appBar: AppBar(
        title: Text(
          "Aplicación de Jose",
          style: GoogleFonts.montserrat(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        elevation: 4,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.indigo],
            ),
          ),
        ),
      ),

      
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [

            DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue, Colors.indigo],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 40, color: Colors.blue),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Menú de la App",
                    style: GoogleFonts.montserrat(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            drawerItem(context, Icons.home, "Inicio", HomePage()),
            drawerItem(context, Icons.person, "Perfil", ProfilePage()),
            drawerItem(context, Icons.settings, "Configuración", SettingsPage()),
            drawerItem(context, Icons.contact_mail, "Contacto", ContactPage()),
          ],
        ),
      ),

      
      body: Stack(
        children: [
          backgroundImage("https://images.unsplash.com/photo-1522202176988-66273c2fd55f"),

          ListView(
            children: [
              menuItem(context, Icons.home, "Inicio", Colors.blue, HomePage()),
              menuItem(context, Icons.person, "Perfil", Colors.green, ProfilePage()),
              menuItem(context, Icons.settings, "Configuración", Colors.orange, SettingsPage()),
              menuItem(context, Icons.contact_mail, "Contacto", Colors.purple, ContactPage()),
            ],
          ),
        ],
      ),
    );
  }

 
  Widget menuItem(BuildContext context, IconData icon, String title, Color color, Widget page) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: GoogleFonts.montserrat(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
      ),
    );
  }

 
  Widget drawerItem(BuildContext context, IconData icon, String title, Widget page) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(
        title,
        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
    );
  }
}



class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return pageTemplate(
      "Inicio",
      "Bienvenido a la página principal",
      "https://images.unsplash.com/photo-1507525428034-b723cf961d3e",
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return pageTemplate(
      "Perfil",
      "Aquí puedes ver mi perfil",
      "https://images.unsplash.com/photo-1500648767791-00dcc994a43e", // hombre
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return pageTemplate(
      "Configuración",
      "Opciones de configuración",
      "https://images.unsplash.com/photo-1518770660439-4636190af475", // tecnología
    );
  }
}

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return pageTemplate(
      "Contacto",
      "313 5293973",
      "https://images.unsplash.com/photo-1521791136064-7986c2920216",
    );
  }
}


Widget backgroundImage(String url) {
  return Container(
    decoration: BoxDecoration(
      image: DecorationImage(
        image: NetworkImage(url),
        fit: BoxFit.cover,
      ),
    ),
    child: Container(
      color: Colors.white.withOpacity(0.85),
    ),
  );
}


Widget pageTemplate(String title, String text, String imageUrl) {
  return Scaffold(
    appBar: AppBar(
      title: Text(
        title,
        style: GoogleFonts.montserrat(
          fontWeight: FontWeight.bold,
        ),
      ),
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.indigo],
          ),
        ),
      ),
    ),
    body: Stack(
      children: [
        backgroundImage(imageUrl),

        Center(
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            margin: EdgeInsets.all(20),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                text,
                style: GoogleFonts.poppins(fontSize: 22),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}