import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorite_provider.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final favProv = Provider.of<FavoriteProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorit"),
        elevation: 0,
      ),
      body: favProv.favorites.isEmpty
          ? const Center(
              child: Text(
                "Belum ada restoran favorit",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: favProv.favorites.length,
              itemBuilder: (context, index) {
                final item = favProv.favorites[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                      vertical: 8, horizontal: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        "https://restaurant-api.dicoding.dev/images/small/${item['pictureId']}",
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      item['name'],
                      style:
                          const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(item['city']),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        await favProv.remove(item['id']);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Dihapus dari favorit"),
                            backgroundColor: Colors.red,
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
