import 'package:boilerplate/data/models/product_model.dart';
import 'package:boilerplate/data/remote/product_remote.dart';
import 'package:boilerplate/domain/network/exceptions/exceptions.dart';
import 'package:boilerplate/domain/repository/product_repository/product_repository.dart';
import 'package:dio/dio.dart';

import 'package:injectable/injectable.dart';

@LazySingleton(as: ProductRepository)
class ProductRepositoryImpl extends ProductRepository {
  final ProductRemote _productRemote;

  ProductRepositoryImpl(this._productRemote);

  @override
  Future<ProductsModel> getProducts() async {
    try {
      final result = await _productRemote.getProducts();
      return result;
    } on DioException catch (e) {
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          throw TimeOutException();
        case DioExceptionType.sendTimeout:
          throw TimeOutException();
        case DioExceptionType.receiveTimeout:
          throw TimeOutException();
        case DioExceptionType.connectionError:
          throw ServerException(
            code: e.response?.statusCode,
            message: e.response?.statusMessage,
          );
        case DioExceptionType.badCertificate:
          throw ServerException(
            code: e.response?.statusCode,
            message: e.response?.statusMessage,
          );
        case DioExceptionType.badResponse:
          throw ServerException(
            code: e.response?.statusCode,
            message: e.response?.statusMessage,
          );
        case DioExceptionType.cancel:
          throw ServerException(
            code: e.response?.statusCode,
            message: e.response?.statusMessage,
          );
        default:
          if (e.response?.statusCode == 401) {
            throw AuthException(
              message: e.response?.statusMessage,
            );
          } else {
            throw ServerException(
              code: e.response?.statusCode,
              message: e.response?.statusMessage,
            );
          }
      }
    }
  }
}
