part of 'home_bloc.dart';

class HomeState extends Equatable {
  final FormzSubmissionStatus productStatus;
  final List<Product> products;
  final int curentIndexCarousel;

  const HomeState({
    this.productStatus = FormzSubmissionStatus.initial,
    this.products = const [],
    this.curentIndexCarousel = 0,
  });

  HomeState copyWith({
    FormzSubmissionStatus? productStatus,
    List<Product>? products,
    int? curentIndexCarousel,
  }) =>
      HomeState(
        productStatus: productStatus ?? this.productStatus,
        products: products ?? this.products,
        curentIndexCarousel: curentIndexCarousel ?? this.curentIndexCarousel,
      );

  @override
  List<Object?> get props => [
        productStatus,
        products,
        curentIndexCarousel,
      ];
}
