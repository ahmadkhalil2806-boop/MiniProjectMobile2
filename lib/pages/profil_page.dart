import 'package:flutter/material.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF9FF),
      appBar: AppBar(
        title: const Text(
          'Profil Saya',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF17143A),
          ),
        ),
        backgroundColor: const Color(0xFFFAF9FF),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 20),

            // FOTO PROFIL
            const CircleAvatar(
              radius: 55,
              backgroundColor: Color(0xFFE9DEFF),
              child: Icon(
                Icons.person,
                size: 65,
                color: Color(0xFF713DE3),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Nama Siswa',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17143A),
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Siswa SMK',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 30),

            // INFORMASI PROFIL
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFEDE7FF),
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    'Informasi Pribadi',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF17143A),
                    ),
                  ),

                  const SizedBox(height: 20),

                  infoProfil(
                    Icons.person_outline,
                    'Nama Lengkap',
                    'Nama Siswa',
                  ),

                  infoProfil(
                    Icons.school_outlined,
                    'Asal Sekolah',
                    'Nama Sekolah',
                  ),

                  infoProfil(
                    Icons.class_outlined,
                    'Jurusan',
                    'PPLG',
                  ),

                  infoProfil(
                    Icons.location_on_outlined,
                    'Alamat',
                    'Alamat Siswa',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // TENTANG APLIKASI
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFEDE7FF),
                ),
              ),

              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    'Tentang PojokKarier',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF17143A),
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    'PojokKarier merupakan aplikasi portal '
                    'informasi PKL yang membantu siswa SMK '
                    'menemukan rekomendasi tempat Praktik '
                    'Kerja Lapangan sesuai dengan jurusan '
                    'dan kebutuhan mereka.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      height: 1.6,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget infoProfil(
    IconData icon,
    String judul,
    String isi,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        children: [

          Icon(
            icon,
            color: const Color(0xFF713DE3),
            size: 25,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  judul,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  isi,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF17143A),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

