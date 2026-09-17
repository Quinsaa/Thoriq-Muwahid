import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Kontak'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: const Placeholder(),
            drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.blue,
              ),
              child: const Text(
                'Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),

            // Beranda
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Beranda'),
              onTap: () {
                Navigator.pop(context);
                Navigator.popAndPushNamed(context, '/home');
              },
            ),

            // Tentang
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('Tentang Kami'),
              onTap: () {
                Navigator.pop(context);
                Navigator.popAndPushNamed(context, '/about');
              },
            ),

            // Kontak
            ListTile(
              leading: const Icon(Icons.phone),
              title: const Text('Kontak Kami'),
              onTap: () {
                Navigator.pop(context);
                Navigator.popAndPushNamed(context, '/contact');
              },
            ),

            // Gallery
            ListTile(
              leading: const Icon(Icons.photo),
              title: const Text('Gallery'),
              onTap: () {
                Navigator.pop(context);
                Navigator.popAndPushNamed(context, '/gallery');
              },
            ),
          ],
        ),
      ),
    );
  }
}