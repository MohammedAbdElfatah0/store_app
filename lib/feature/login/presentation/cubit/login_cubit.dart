import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:storeapp/feature/login/data/model/login_model.dart';

part 'login_status.dart';

class LoginCubit extends Cubit<LoginStatus> {
  LoginCubit(this.dio) : super(LoginInitial());

  final Dio dio;

  Future<void> login({required String name, required String password}) async {
    emit(LoginLoading());
    try {
      final response = await dio.post(
        'https://dummyjson.com/auth/login',
        data: {'username': name, 'password': password},
        options: Options(headers: {'Content-Type': 'application/json'}),
      );
      if (response.statusCode == 200) {
        log('Login successful: ${response.data}');
        emit(LoginSuccess(LoginModel.fromJson(response.data)));
      } else {
        throw Exception('Failed to login');
      }
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }
}
