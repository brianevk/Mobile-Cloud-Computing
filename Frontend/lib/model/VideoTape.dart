class VideoTape {
  final String name;
  final double price;
  final int quantity;
  final String description;
  final String image;
  final String banner;
  final int tahunTerbit; // Year of release
  final int durasiFilm; // Duration in minutes
  final String rating;

  VideoTape({
    required this.name,
    required this.price,
    required this.quantity,
    required this.description,
    required this.image,
    required this.banner,
    required this.tahunTerbit,
    required this.durasiFilm,
    required this.rating
  });

  // Example: Method to convert object to a map (useful for serialization)
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'price': price,
      'quantity': quantity,
      'description': description,
      'image': image,
      'banner': banner,
      'tahunTerbit': tahunTerbit,
      'durasiFilm': durasiFilm,
      'rating': rating
    };
  }

  // Example: Factory constructor to create object from a map (useful for deserialization)
  factory VideoTape.fromMap(Map<String, dynamic> map) {
    return VideoTape(
      name: map['name'],
      price: map['price'],
      quantity: map['quantity'],
      description: map['description'],
      image: map['image'],
      banner: map['banner'],
      tahunTerbit: map['tahunTerbit'],
      durasiFilm: map['durasiFilm'],
      rating: map['rating']
    );
  }
}
