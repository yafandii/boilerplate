import 'package:boilerplate/data/models/product_model.dart';
import 'package:boilerplate/domain/repository/product_repository/product_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProductUsecases {
  final ProductRepository _repository;
  ProductUsecases(this._repository);

  Future<ProductsModel> execute() async => await _repository.getProducts();
}
