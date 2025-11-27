// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/restaurant_provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/restaurant_card.dart';
import '../utils/shared_prefs.dart';
import 'favorite_page.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchC = TextEditingController();
  String username = '';
  String? selectedCity;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final prov = Provider.of<RestaurantProvider>(context, listen: false);
    await prov.fetchList();
    final name = await SharedPref.getUsername();
    setState(() => username = name ?? "User");
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<RestaurantProvider>(context);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text('Hai, $username'),
        elevation: 0,
        actions: [
          // Logout button placed next to Favorite icon
          IconButton(
            onPressed: () async {
              final auth = Provider.of<AuthProvider>(context, listen: false);
              await auth.logout();
              if (!mounted) return;
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),

          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritePage()),
              );
            },
            icon: const Icon(Icons.favorite),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // SEARCH BAR
            TextField(
              controller: searchC,
              decoration: InputDecoration(
                hintText: "Cari kategori atau nama...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onSubmitted: (v) {
                if (v.trim().isEmpty) {
                  prov.fetchList();
                } else {
                  prov.search(v.trim());
                }
              },
            ),
            const SizedBox(height: 12),

            // CATEGORY FILTER (by city)
            SizedBox(
              height: 40,
              child: prov.restaurants.isEmpty
                  ? const SizedBox.shrink()
                  : ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        const SizedBox(width: 4),
                        ChoiceChip(
                          label: const Text('All'),
                          selected: selectedCity == null,
                          onSelected: (_) => setState(() => selectedCity = null),
                        ),
                        const SizedBox(width: 8),
                        ...prov.restaurants
                            .map((r) => r.city)
                            .toSet()
                            .map((city) => Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: ChoiceChip(
                                    label: Text(city),
                                    selected: selectedCity == city,
                                    onSelected: (_) => setState(() => selectedCity = city),
                                  ),
                                ))
                            .toList(),
                        const SizedBox(width: 4),
                      ],
                    ),
            ),
            const SizedBox(height: 16),

            // LIST RESTAURANT
            Expanded(
              child: prov.loading
                  ? const Center(child: CircularProgressIndicator())
                  : (() {
                      // apply city filter if selected
                      final list = selectedCity == null
                          ? prov.restaurants
                          : prov.restaurants.where((r) => r.city == selectedCity).toList();

                      if (list.isEmpty) {
                        return const Center(child: Text('Tidak ada data ditemukan'));
                      }

                      return ListView.builder(
                        itemCount: list.length,
                        itemBuilder: (context, i) {
                          return RestaurantCard(
                            restaurant: list[i],
                          );
                        },
                      );
                    }()),
            )
          ],
        ),
      ),
    );
  }
}
