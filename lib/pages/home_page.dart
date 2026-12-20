import 'package:flutter/material.dart';

import '../widgets/category_cart.dart';
import '../widgets/company.dart';
import '../widgets/navbar.dart';
import '../widgets/search_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController = TextEditingController();

  String selectedCategory = 'Semua';
  int selectedIndex = 0;

  final List<String> categories = ['Semua', 'PPLG', 'TJKT', 'DKV', 'AKL'];

  final List<Map<String, dynamic>> companies = [
    {
      'name': 'PT. Digital Kreatif',
      'location': 'Makassar',
      'category': 'PPLG',
      'icon': Icons.apartment,
    },
    {
      'name': 'PT. Teknologi Maju',
      'location': 'Gowa',
      'category': 'TJKT',
      'icon': Icons.factory,
    },
    {
      'name': 'Creative Studio',
      'location': 'Makassar',
      'category': 'DKV',
      'icon': Icons.palette,
    },
    {
      'name': 'OJK SulSel SulBar',
      'location': 'Makassar',
      'category': 'AKL',
      'icon': Icons.account_balance,
    },
    {
      'name': 'PT. Inovasi Digital',
      'location': 'Makassar',
      'category': 'PPLG',
      'icon': Icons.computer,
    },
    {
      'name': 'PT. Solusi Teknologi',
      'location': 'Gowa',
      'category': 'TJKT',
      'icon': Icons.devices,
    },
    {
      'name': 'Nolins Creative Agency',
      'location': 'Tamalate, Makassar',
      'category': 'DKV',
      'icon': Icons.brush,
    },
    {
      'name': 'Catalist Creative',
      'location': 'Makassar',
      'category': 'AKL',
      'icon': Icons.account_balance_wallet,
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Widget buildHowItWorks() {
    final steps = [
      {
        'icon': Icons.search,
        'title': 'Cari Perusahaan',
        'desc': 'Temukan perusahaan yang menyediakan kesempatan PKL.',
      },
      {
        'icon': Icons.filter_alt_outlined,
        'title': 'Pilih Kategori',
        'desc': 'Sesuaikan perusahaan dengan jurusan SMK kamu.',
      },
      {
        'icon': Icons.business,
        'title': 'Lihat Detail',
        'desc': 'Pelajari informasi dan lokasi perusahaan.',
      },
      {
        'icon': Icons.assignment_turned_in_outlined,
        'title': 'Daftar PKL',
        'desc': 'Lanjutkan proses pendaftaran sesuai ketentuan.',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Bagaimana MagangIn Bekerja?',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF17143A),
          ),
        ),
        const SizedBox(height: 5),
        const Text(
          'Ikuti 4 langkah mudah untuk menemukan tempat PKL.',
          style: TextStyle(fontSize: 13, color: Colors.grey),
        ),
        const SizedBox(height: 15),

        ...steps.asMap().entries.map((entry) {
          final index = entry.key;
          final step = entry.value;

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEE7FF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    step['icon'] as IconData,
                    color: const Color(0xFF713DE3),
                    size: 25,
                  ),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${index + 1}. ${step['title']}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF17143A),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        step['desc'] as String,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredCompanies = companies.where((company) {
      final matchesCategory =
          selectedCategory == 'Semua' ||
          company['category'] == selectedCategory;

      final matchesSearch = company['name'].toString().toLowerCase().contains(
        searchController.text.toLowerCase(),
      );

      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                children: const [
                  Icon(Icons.work, color: Color(0xFF713DE3), size: 42),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'MagangIn',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF17143A),
                          ),
                        ),
                        Text(
                          'Portal Informasi PKL SMK Basis Informasi',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.notifications_none, size: 28),
                ],
              ),

              const SizedBox(height: 30),

              // BANNER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFE9DEFF), Color(0xFFD4C2FF)],
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Temukan Tempat\nPKL Terbaik!',
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF17143A),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Persiapkan masa depanmu\nbersama MagangIn.',
                      style: TextStyle(fontSize: 14, color: Color(0xFF51466F)),
                    ),
                    SizedBox(height: 18),
                    Icon(
                      Icons.work_outline,
                      size: 45,
                      color: Color(0xFF713DE3),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // SEARCH
              CustomSearchBar(
                controller: searchController,
                onChanged: (_) => setState(() {}),
              ),

              const SizedBox(height: 28),

              // KATEGORI
              const Text(
                'Kategori Jurusan',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF17143A),
                ),
              ),

              const SizedBox(height: 15),

              CategoryCart(
                categories: categories,
                selectedCategory: selectedCategory,
                onSelected: (category) {
                  setState(() {
                    selectedCategory = category;
                  });
                },
              ),

              const SizedBox(height: 28),

              // REKOMENDASI
              const Text(
                'Rekomendasi PKL',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF17143A),
                ),
              ),

              const SizedBox(height: 15),

              // DAFTAR PERUSAHAAN
              if (filteredCompanies.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(25),
                    child: Text('Perusahaan tidak ditemukan.'),
                  ),
                ),

              ...filteredCompanies.map(
                (company) => CompanyCard(company: company),
              ),
            ],
          ),
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: NavBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}
