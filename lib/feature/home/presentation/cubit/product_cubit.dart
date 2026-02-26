import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:storeapp/feature/home/data/model/product_model.dart';
part 'product_status.dart';

class ProductCubit extends Cubit<ProductStatus> {
  ProductCubit(this.dio) : super(ProductInitial());
  final Dio dio;
  Future<void> getProduct() async {
    emit(ProductLoading());
    try {
      //get data from api
      final response = await dio.get('https://dummyjson.com/products');
      final List<dynamic> data = response.data['products'];
      final List<ProductModel> products =
          data.map((e) => ProductModel.fromJson(e)).toList();
      log(products.map((e) => e.title).toString());
      emit(ProductLoaded(products));
    } catch (e) {
      emit(ProductFailure(e.toString()));
    }
  }
}
