import 'package:boilerplate/data/models/product_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';

import 'package:retrofit/http.dart';

part 'product_remote.g.dart';

@RestApi(baseUrl: "https://fakestoreapi.com")
abstract class ProductRemote {
  factory ProductRemote(Dio dio,
      {String baseUrl, ParseErrorLogger errorLogger}) = _ProductRemote;
  @GET('/product')
  Future<ProductsModel> getProducts();
}
