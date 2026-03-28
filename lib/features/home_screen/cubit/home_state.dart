

import 'package:store_app/features/home_screen/data/product_model.dart';

abstract class HomeState {}

final class HomeInitialState extends HomeState {}
final class HomeLoadingState extends HomeState {}
final class HomeSuccessState extends HomeState {
  final List<ProductModel> products;
  HomeSuccessState(this.products);
}
final class HomeErrorState extends HomeState {
  final String message;
  HomeErrorState(this.message);
}
