// ignore_for_file: prefer_interpolation_to_compose_strings

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/detail_provider.dart';
import '../providers/favorite_provider.dart';

class DetailPage extends StatefulWidget {
  final String id;
  final String name;
  final String pictureId;

  const DetailPage({
    super.key,
    required this.id,
    required this.name,
    required this.pictureId,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isFav = false;

  @override
  void initState() {
    super.initState();
    final prov = Provider.of<DetailProvider>(context, listen: false);
    prov.fetchDetail(widget.id);
    _checkFav();
  }

  Future<void> _checkFav() async {
    final fav = Provider.of<FavoriteProvider>(context, listen: false);
    final exist = await fav.exists(widget.id);
    setState(() => isFav = exist);
  }

  @override
  Widget build(BuildContext context) {
    final detailProv = Provider.of<DetailProvider>(context);
    final favProv = Provider.of<FavoriteProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
        actions: [
          IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : Colors.white,
            ),
            onPressed: () async {
              final detail = detailProv.detail;
              if (detail == null) return;

              final data = {
                'id': detail.id,
                'name': detail.name,
                'city': detail.city,
                'pictureId': detail.pictureId,
                'rating': detail.rating,
              };

              if (!isFav) {
                await favProv.add(data);
                setState(() => isFav = true);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Ditambahkan ke favorit"),
                    backgroundColor: Colors.green,
                  ),
                );
              } else {
                await favProv.remove(detail.id);
                setState(() => isFav = false);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Dihapus dari favorit"),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
          )
        ],
      ),
      body: detailProv.loading
          ? const Center(child: CircularProgressIndicator())
          : detailProv.detail == null
              ? const Center(child: Text("Tidak ada detail"))
              : _buildDetail(detailProv),
    );
  }

  Widget _buildDetail(DetailProvider prov) {
    final d = prov.detail!;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Banner
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                "https://restaurant-api.dicoding.dev/images/medium/${d.pictureId}",
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 16),
            Text(d.name, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 6),

            Text("${d.city} • ${d.address}",
                style: const TextStyle(color: Colors.grey)),

            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.orange, size: 20),
                const SizedBox(width: 4),
                Text(d.rating.toString(),
                    style: const TextStyle(fontSize: 16)),
              ],
            ),

            const SizedBox(height: 20),

            Text("Kategori", style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: d.categories
                  .map((c) => Chip(label: Text(c["name"])))
                  .toList()
                  .cast<Widget>(),
            ),

            const SizedBox(height: 20),

            Text("Menu", style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),

            Text(
              "Foods: " +
                  (d.menus["foods"] as List)
                      .map((e) => e["name"])
                      .join(", "),
            ),
            const SizedBox(height: 6),

            Text(
              "Drinks: " +
                  (d.menus["drinks"] as List)
                      .map((e) => e["name"])
                      .join(", "),
            ),

            const SizedBox(height: 20),
            Text("Deskripsi", style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(d.description),

            const SizedBox(height: 20),

            Text("Customer Reviews",
              style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),

            ...d.customerReviews
                .map(
                  (r) => Card(
                    child: ListTile(
                      title: Text(r["name"]),
                      subtitle: Text(r["review"]),
                    ),
                  ),
                )
                .toList()
          ],
        ),
      ),
    );
  }
}
