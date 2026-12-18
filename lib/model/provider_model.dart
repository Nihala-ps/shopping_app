class Cartmodel {
  int? id;
  String? name;
  int? price;
  String? image;
  int quantity;
  String? description;
  Cartmodel({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    this.quantity = 1,
    required this.description
  });
}
