import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profil Saya',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF713DE3),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 55,
              backgroundColor: Color(0xFFE9DFFF),
              child: Icon(
                Icons.person,
                size: 65,
                color: Color(0xFF713DE3),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Nama Pengguna',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Text(
              'Mahasiswa',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 30),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Informasi Profil',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            Card(
              color: Colors.white,
              child: Column(
                children: const [
                  ListTile(
                    leading: Icon(
                      Icons.person_outline,
                      color: Color(0xFF713DE3),
                    ),
                    title: Text('Nama Lengkap'),
                    subtitle: Text('Nama Pengguna'),
                  ),

                  Divider(height: 1),

                  ListTile(
                    leading: Icon(
                      Icons.email_outlined,
                      color: Color(0xFF713DE3),
                    ),
                    title: Text('Email'),
                    subtitle: Text('email@example.com'),
                  ),

                  Divider(height: 1),

                  ListTile(
                    leading: Icon(
                      Icons.phone_outlined,
                      color: Color(0xFF713DE3),
                    ),
                    title: Text('Nomor Telepon'),
                    subtitle: Text('08xxxxxxxxxx'),
                  ),

                  Divider(height: 1),

                  ListTile(
                    leading: Icon(
                      Icons.school_outlined,
                      color: Color(0xFF713DE3),
                    ),
                    title: Text('Institusi'),
                    subtitle: Text('Nama Universitas'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}