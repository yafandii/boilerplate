part of 'home_bloc.dart';

class HomeState extends Equatable {
  final FormzSubmissionStatus productStatus;
  final List<Product> products;

  const HomeState({
    this.productStatus = FormzSubmissionStatus.initial,
    this.products = const [],
  });

  HomeState copyWith({
    FormzSubmissionStatus? productStatus,
    List<Product>? products,
  }) =>
      HomeState(
        productStatus: productStatus ?? this.productStatus,
        products: products ?? this.products,
      );

  @override
  List<Object?> get props => [
        productStatus,
        products,
      ];
}
