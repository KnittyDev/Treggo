/// İlan detay sayfası için veri modeli.
class ListingDetail {
  const ListingDetail({
    required this.id,
    required this.title,
    required this.price,
    required this.location,
    required this.timeAgo,
    required this.condition,
    required this.material,
    required this.category,
    required this.dimensions,
    required this.description,
    this.imageUrls = const [],
    this.negotiable = false,
    this.phoneNumber,
  });

  final String id;
  final String title;
  final String price;
  final String location;
  final String timeAgo;
  final String condition;
  final String material;
  final String category;
  final String dimensions;
  final String description;
  final List<String> imageUrls;
  final bool negotiable;
  final String? phoneNumber;
}
