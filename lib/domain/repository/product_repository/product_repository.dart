import 'package:boilerplate/data/models/product_model.dart';
import 'package:boilerplate/domain/network/failure.dart';
import 'package:fpdart/fpdart.dart';

abstract class ProductRepository {
  Future<Either<Failure, ProductsModels>> getProducts();
}
