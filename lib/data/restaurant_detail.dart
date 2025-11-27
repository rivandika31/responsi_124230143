class RestaurantDetail {
  final String id;
  final String name;
  final String description;
  final String city;
  final String address;
  final double rating;
  final List<dynamic> categories;
  final Map<String, dynamic> menus;
  final List<dynamic> customerReviews;
  final String pictureId;


  RestaurantDetail({
    required this.id,
    required this.name,
    required this.description,
    required this.city,
    required this.address,
    required this.rating,
    required this.categories,
    required this.menus,
    required this.customerReviews,
    required this.pictureId,
  });


  factory RestaurantDetail.fromJson(Map<String, dynamic> json) {
    return RestaurantDetail(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      city: json['city'] ?? '',
      address: json['address'] ?? '',
      rating: (json['rating'] as num).toDouble(),
      categories: json['categories'] ?? [],
      menus: json['menus'] ?? {},
      customerReviews: json['customerReviews'] ?? [],
      pictureId: json['pictureId'] ?? '',
    );
  }
}