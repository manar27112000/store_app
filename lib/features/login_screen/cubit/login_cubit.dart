import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store_app/features/login_screen/cubit/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({required this.dio}) : super(LoginInitial());

  final Dio dio;
  final String baseUrl = 'https://dummyjson.com/auth/login';

  Future<void> login({required String name, required String password}) async {
    emit(LoginLoading());

    try {
      final response = await dio.post(
        baseUrl,
        data: {"username": name, "password": password},
        options: Options(headers: {'Content-Type': 'application/json'}),
      );

      final String token = response.data['accessToken'];
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      if (response.statusCode == 200) {
        await prefs.setString('auth_token', token);
        print("TOKEN FROM API is : $token");
        emit(LoginSuccess());

      } else {
        emit(LoginError(response.data['message']));
      }
    } on DioException catch (e) {
      emit(LoginError(e.message ?? "Network Error"));
    } catch (e) {
      emit(LoginError(e.toString()));
    }
  }


}
