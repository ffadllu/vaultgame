/// Model data game.
class Game {
  final String id;
  final String title;
  final String genre;
  final String platform;
  final double rating;
  final int price;
  final int discount; // dalam persen, 0 = tanpa diskon
  final String coverUrl;
  final String tagline;
  final bool isFeatured;

  const Game({
    required this.id,
    required this.title,
    required this.genre,
    required this.platform,
    required this.rating,
    required this.price,
    required this.coverUrl,
    this.tagline = '',
    this.discount = 0,
    this.isFeatured = false,
  });

  bool get hasDiscount => discount > 0;

  int get finalPrice =>
      hasDiscount ? (price - (price * discount / 100)).round() : price;

  String get formattedPrice {
    final value = finalPrice.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < value.length; i++) {
      if (i > 0 && (value.length - i) % 3 == 0) buffer.write('.');
      buffer.write(value[i]);
    }
    return 'Rp $buffer';
  }
}