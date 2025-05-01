import 'package:boilerplate/data/models/product_model.dart';

abstract class ProductRepository {
  Future<ProductsModel> getProducts();
}
