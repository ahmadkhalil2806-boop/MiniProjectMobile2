import 'package:flutter/material.dart';
// HALAMAN FAVORIT
Widget favoritePage() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // HEADER FAVORIT
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 25, 20, 10),
        child: Row(
          children: [
            const Icon(
              Icons.favorite,
              color: Color(0xFF713DE3),
              size: 32,
            ),

            const SizedBox(width: 10),

            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Favorit',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF17143A),
                    ),
                  ),
                  Text(
                    'Perusahaan PKL pilihanmu',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      const SizedBox(height: 20),

      // JUDUL DAFTAR
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Text(
          'Perusahaan Tersimpan',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF17143A),
          ),
        ),
      ),

      const SizedBox(height: 15),

      // DAFTAR FAVORIT
      Expanded(
        child: favoriteCompanies.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.favorite_border,
                      size: 65,
                      color: Color(0xFFD4C2FF),
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      'Belum Ada Favorit',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF17143A),
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Simpan perusahaan yang kamu sukai\n'
                      'dengan menekan ikon hati.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                itemCount: favoriteCompanies.length,
                itemBuilder: (context, index) {
                  final company = favoriteCompanies[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFFEDE7FF),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 65,
                          height: 65,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0E9FF),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Icon(
                            company['icon'],
                            size: 32,
                            color: const Color(0xFF713DE3),
                          ),
                        ),

                        const SizedBox(width: 15),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                company['name'],
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF17143A),
                                ),
                              ),

                              const SizedBox(height: 5),

                              Row(
                                children: [
                                  const Icon(
                                    Icons.location_on,
                                    size: 15,
                                    color: Colors.grey,
                                  ),

                                  const SizedBox(width: 4),

                                  Text(
                                    company['location'],
                                    style: const TextStyle(
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 7),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFECE5FF),
                                  borderRadius:
                                      BorderRadius.circular(20),
                                ),
                                child: Text(
                                  company['category'],
                                  style: const TextStyle(
                                    color: Color(0xFF713DE3),
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        IconButton(
                          onPressed: () {
                            toggleFavorite(company);
                          },
                          icon: const Icon(
                            Icons.favorite,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    ],
  );
}
