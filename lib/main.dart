import 'package:flutter/material.dart';

void main() {
  runApp(const PojokKarierApp());
}

class PojokKarierApp extends StatelessWidget {
  const PojokKarierApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PojokKarier',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFAF9FF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF713DE3),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController =
      TextEditingController();

  String selectedCategory = 'Semua';
  int selectedIndex = 0;

  final List<String> categories = [
    'Semua',
    'PPLG',
    'TJKT',
    'DKV',
    'AKL',
  ];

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
    }
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredCompanies = companies.where((company) {
      final matchesCategory = selectedCategory == 'Semua' ||
          company['category'] == selectedCategory;

      final matchesSearch = company['name']
          .toString()
          .toLowerCase()
          .contains(searchController.text.toLowerCase());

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
                children: [
                  const Icon(
                    Icons.work,
                    color: Color(0xFF713DE3),
                    size: 42,
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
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
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.notifications_none,
                    size: 28,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // BANNER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFE9DEFF),
                      Color(0xFFD4C2FF),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Temukan Tempat\nPKL Terbaik!',
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF17143A),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Persiapkan masa depanmu\nbersama PojokKarier.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF51466F),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Icon(
                      Icons.work_outline,
                      size: 45,
                      color: Color(0xFF713DE3),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // SEARCH
              TextField(
                controller: searchController,
                onChanged: (value) {
                  setState(() {});
                },
                decoration: InputDecoration(
                  hintText: 'Cari perusahaan...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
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

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: categories.map((category) {
                    final isSelected =
                        selectedCategory == category;

                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(category),
                        selected: isSelected,
                        selectedColor: const Color(0xFF713DE3),
                        backgroundColor: const Color(0xFFECE5FF),
                        labelStyle: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF17143A),
                          fontWeight: FontWeight.w600,
                        ),
                        onSelected: (selected) {
                          setState(() {
                            selectedCategory = category;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),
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

              ...filteredCompanies.map((company) {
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
                                borderRadius: BorderRadius.circular(20),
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

                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 18,
                        color: Color(0xFF17143A),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: const Color(0xFF713DE3),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Cari',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorit',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}