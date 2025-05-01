import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:boilerplate/domain/usecases/product_usecases/product_usecases.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:injectable/injectable.dart';

part 'home_event.dart';
part 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final ProductUsecases productUsecases;

  HomeBloc(this.productUsecases) : super(const HomeState()) {
    on<GetProductsEvent>(_getProducts);
  }

  FutureOr<void> _getProducts(
      GetProductsEvent event, Emitter<HomeState> emit) async {
    print("get products");
    final result = await productUsecases.execute();
    print(result);
  }
}
