class Food {
  final String name;
  final String price;
  final String asset;
  final String? priceOf;
  final String? offer;

  const Food({
    required this.name,
    required this.price,
    required this.asset,
    this.priceOf,
    this.offer,
  });

  Food copyWith({
    String? name,
    String? price,
    String? asset,
    String? priceOf,
    String? offer,
  }) {
    return Food(
      name: name ?? this.name,
      price: price ?? this.price,
      asset: asset ?? this.asset,
      priceOf: priceOf ?? this.priceOf,
      offer: offer ?? this.offer,
    );
  }

  @override
  String toString() {
    return 'Food(name: $name, price: $price, asset: $asset, priceOf: $priceOf, offer: $offer)';
  }
}
