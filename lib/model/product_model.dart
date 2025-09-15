class ProductModel {
  final String name;
  final double price;
  ProductModel({required this.name, required this.price});
  static List<ProductModel> pro = [
    ProductModel(name: 'Apple', price: 100),
    ProductModel(name: 'mango', price: 130),
    ProductModel(name: 'Guava', price: 200),
  ];
}
