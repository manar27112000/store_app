import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/features/home_screen/cubit/home_state.dart';
import 'package:store_app/features/home_screen/data/product_model.dart';


class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitialState());
  final Dio dio = Dio();
  List<ProductModel> allProducts = [];

  Future<void> getAllProducts() async {
    try {
      emit(HomeLoadingState());

      final response = await dio.get('https://dummyjson.com/products');

      if (response.statusCode == 200) {
        final data = response.data;

        final List productsList = data['products'];

        final products = productsList
            .map((json) => ProductModel.fromJson(json))
            .toList();

        emit(HomeSuccessState(products));
      } else {
        emit(HomeErrorState('Failed to fetch products'));
      }
    } catch (e) {
      if (e is DioException) {
        emit(HomeErrorState(e.response?.data['message'] ?? 'Network error'));
      } else {
        emit(HomeErrorState('Unexpected error'));
      }
    }
  }



}
