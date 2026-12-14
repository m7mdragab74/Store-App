class CartModel {
  final int id;
  final int userId;
  final List<ProductsModel> products;
  CartModel({required this.id, required this.userId, required this.products});
  factory CartModel.fromjson(Map<String, dynamic> json) {
    return CartModel(
        id: json["id"],
        userId: json["userId"],
        products: json["products"] as List<ProductsModel>);
  }
  Map<String, dynamic> toJson() {
    return {"id": id, "userId": userId, "products": products};
  }
}

class ProductsModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;

  ProductsModel(
      {required this.id,
      required this.title,
      required this.price,
      required this.description,
      required this.category,
      required this.image});
  factory ProductsModel.fromjson(Map<String, dynamic> json) {
    return ProductsModel(
        id: json["id"],
        title: json["title"],
        price: json["price"],
        description: json["description"],
        category: json["category"],
        image: json["image"]);
  }
}
