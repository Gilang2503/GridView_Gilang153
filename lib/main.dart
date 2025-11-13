import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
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

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Belajar GridView, Card & ListTile'),
            SizedBox(height: 4),
            Text(
              'Gilang Muhammad - 221080200153',
              style: TextStyle(fontSize: 12, color: Colors.black),
            ),
          ],
        ),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.dashboard_customize), text: 'GridView'),
            Tab(icon: Icon(Icons.credit_card), text: 'Card'),
            Tab(icon: Icon(Icons.contact_page), text: 'ListTile'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          GridViewExample(),
          CardMahasiswaPage(),
          ListTileKontakPage(),
        ],
      ),
    );
  }
}

// =======================
// HALAMAN GRIDVIEW PRODUK
// =======================
class GridViewExample extends StatelessWidget {
  const GridViewExample({super.key});

  final List<Map<String, dynamic>> products = const [
    {
      'name': 'Kopi Arabika',
      'price': 'Rp 25.000',
      'icon': Icons.local_cafe,
      'color': Colors.brown,
    },
    {
      'name': 'Teh Hijau',
      'price': 'Rp 15.000',
      'icon': Icons.emoji_food_beverage,
      'color': Colors.green,
    },
    {
      'name': 'Susu Almond',
      'price': 'Rp 30.000',
      'icon': Icons.local_drink,
      'color': Colors.amber,
    },
    {
      'name': 'Air Mineral',
      'price': 'Rp 5.000',
      'icon': Icons.water_drop,
      'color': Colors.blue,
    },
    {
      'name': 'Coklat Panas',
      'price': 'Rp 20.000',
      'icon': Icons.coffee,
      'color': Colors.deepOrange,
    },
    {
      'name': 'Jus Mangga',
      'price': 'Rp 18.000',
      'icon': Icons.local_bar,
      'color': Colors.orange,
    },
    {
      'name': 'Smoothie Stroberi',
      'price': 'Rp 22.000',
      'icon': Icons.blender,
      'color': Colors.pink,
    },
    {
      'name': 'Es Lemon',
      'price': 'Rp 12.000',
      'icon': Icons.icecream,
      'color': Colors.yellow,
    },
    {
      'name': 'Matcha Latte',
      'price': 'Rp 28.000',
      'icon': Icons.local_cafe,
      'color': Colors.lightGreen,
    },
    {
      'name': 'Jus Alpukat',
      'price': 'Rp 19.000',
      'icon': Icons.local_bar,
      'color': Colors.teal,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 3 / 2,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            color: (product['color'] as Color).withOpacity(0.2),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Kamu memilih ${product['name']}')),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(product['icon'], size: 40, color: product['color']),
                    const SizedBox(height: 8),
                    Text(
                      product['name'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      product['price'],
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// =======================
// HALAMAN CARD MAHASISWA
// =======================
class CardMahasiswaPage extends StatelessWidget {
  const CardMahasiswaPage({super.key});

  final List<Map<String, dynamic>> mahasiswa = const [
    {
      'name': 'Gilang Muhammad',
      'nim': '221080200153',
      'icon': Icons.person,
      'color': Colors.blue,
    },
    {
      'name': 'Dina Azzahra',
      'nim': '221080200099',
      'icon': Icons.person,
      'color': Colors.green,
    },
    {
      'name': 'Reyhan Akbar',
      'nim': '221080200010',
      'icon': Icons.person,
      'color': Colors.orange,
    },
    {
      'name': 'Marina Adissa',
      'nim': '221080200082',
      'icon': Icons.person,
      'color': Colors.purple,
    },
    {
      'name': 'Fredieq Nur',
      'nim': '221080200019',
      'icon': Icons.person,
      'color': Colors.red,
    },
    {
      'name': 'Rizky Ramadhan',
      'nim': '221080200121',
      'icon': Icons.person,
      'color': Colors.teal,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: mahasiswa.length,
      itemBuilder: (context, index) {
        final mhs = mahasiswa[index];
        return Card(
          elevation: 5,
          margin: const EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          color: (mhs['color'] as Color).withOpacity(0.1),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: mhs['color'],
              child: Icon(mhs['icon'], color: Colors.white),
            ),
            title: Text(
              mhs['name'],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              'NIM: ${mhs['nim']}',
              style: TextStyle(color: Colors.grey[700]),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 18,
              color: Colors.grey,
            ),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Lihat detail: ${mhs['name']}')),
              );
            },
          ),
        );
      },
    );
  }
}

// =======================
// HALAMAN LISTTILE KONTAK
// =======================
class ListTileKontakPage extends StatelessWidget {
  const ListTileKontakPage({super.key});

  final List<Map<String, dynamic>> kontak = const [
    {
      'name': 'Gilang Muhammad',
      'phone': '081234567890',
      'status': 'Online',
      'color': Colors.green,
    },
    {
      'name': 'Dina Azzahra',
      'phone': '082112233445',
      'status': 'Offline',
      'color': Colors.grey,
    },
    {
      'name': 'Reyhan Akbar',
      'phone': '085566778899',
      'status': 'Away',
      'color': Colors.orange,
    },
    {
      'name': 'Marina Adissa',
      'phone': '087712345678',
      'status': 'Online',
      'color': Colors.green,
    },
    {
      'name': 'Fredieq Nur',
      'phone': '089998877665',
      'status': 'Offline',
      'color': Colors.grey,
    },
    {
      'name': 'Rizky Ramadhan',
      'phone': '081122334455',
      'status': 'Away',
      'color': Colors.orange,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: kontak.length,
      itemBuilder: (context, index) {
        final item = kontak[index];
        return Card(
          elevation: 3,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: item['color'].withOpacity(0.2),
                  child: const Icon(Icons.person, color: Colors.black54),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['phone'],
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: item['color'],
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            item['status'],
                            style: TextStyle(
                              color: item['color'],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.call, color: Colors.blue),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Memanggil ${item['name']}...')),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
