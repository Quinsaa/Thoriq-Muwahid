import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thoriq Muwahid - Menu Navigasi'),
        backgroundColor: Colors.blue,
      ),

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
      body: Center(
      child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
      const Text(''),
      const SizedBox(height: 16),
      Image.asset(
      'assets/images/kpr_logo_hd.png',
      width: 200,
      height: 200,
      fit: BoxFit.cover,
),
      const SizedBox(height: 16),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Card(
          elevation: 5,
          child: Column(
            children: [
              const ListTile(
                leading: Icon(
                  Icons.rocket_launch,
                  color: Colors.deepOrange,
                ),
                title: Text("Tentang KPR"),
                subtitle: Text(
                  "Kelompok Penerbang Roket adalah grup musik rock asal Jakarta yang dibentuk pada akhir tahun 2011",
                ),
              ),
              const Divider(height: 1),
              const ListTile(
                leading: Icon(
                  Icons.groups,
                  color: Colors.blue,
                ),
                title: Text("Anggota"),
                subtitle: Text(
                  "Terdiri dari:\n 1.Coki (John Paul Patton) \n 2.Viki  (I Gusti Gede Vikranta) \n 3.Rey Marshall",
                ),
              ),
              const Divider(height: 1),
              const ListTile(
                leading: Icon(
                  Icons.emoji_events,
                  color: Colors.amber,
                ),
                title: Text("Kegiatan"),
                subtitle: Text(
                  "Rutin mengikuti kompetisi roket air tingkat sekolah maupun nasional.",
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  ),
), // 
    );
  }
}