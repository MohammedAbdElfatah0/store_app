part of 'product_cubit.dart';

sealed class ProductStatus {}

class ProductInitial extends ProductStatus {}

class ProductLoading extends ProductStatus {}

class ProductLoaded extends ProductStatus {
  //model of product
  final List<ProductModel> products;
  ProductLoaded(this.products);
}

class ProductFailure extends ProductStatus {
  final String message;
  ProductFailure(this.message);
}
