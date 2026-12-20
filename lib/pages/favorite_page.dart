import 'package:flutter/material.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  static const Color primaryColor = Color(0xFF713DE3);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF9FF),

      appBar: AppBar(
        backgroundColor: const Color(0xFFFAF9FF),
        elevation: 0,
        title: const Text(
          'Favorit Saya',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF25213A),
          ),
        ),
        centerTitle: false,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Deskripsi halaman
            const Text(
              'Tempat PKL yang kamu simpan.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 20),

            // Jumlah favorit
            Row(
              children: [
                const Icon(
                  Icons.favorite,
                  color: primaryColor,
                  size: 20,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Tempat Favorit',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Text(
                  '2 Tersimpan',
                  style: TextStyle(
                    color: primaryColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Daftar favorit
            Expanded(
              child: ListView(
                children: const [

                  FavoriteCard(
                    nama: 'PT. Telkom Indonesia',
                    bidang: 'Teknologi Informasi',
                    lokasi: 'Makassar, Sulawesi Selatan',
                    icon: Icons.computer,
                  ),

                  SizedBox(height: 14),

                  FavoriteCard(
                    nama: 'CV. Digital Kreatif',
                    bidang: 'Web Development',
                    lokasi: 'Gowa, Sulawesi Selatan',
                    icon: Icons.code,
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

// Widget kartu favorit
class FavoriteCard extends StatelessWidget {
  final String nama;
  final String bidang;
  final String lokasi;
  final IconData icon;

  const FavoriteCard({
    super.key,
    required this.nama,
    required this.bidang,
    required this.lokasi,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFECE7F8),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0EAFE),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  color: const Color(0xFF713DE3),
                  size: 26,
                ),
              ),

              const Spacer(),

              const Icon(
                Icons.favorite,
                color: Color(0xFF713DE3),
                size: 23,
              ),
            ],
          ),

          const SizedBox(height: 15),

          Text(
            nama,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF25213A),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            bidang,
            style: const TextStyle(
              color: Color(0xFF713DE3),
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 17,
                color: Colors.grey,
              ),

              const SizedBox(width: 5),

              Expanded(
                child: Text(
                  lokasi,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}