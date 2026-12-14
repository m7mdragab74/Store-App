import 'package:store_app/cart/cart_model.dart';

sealed class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<ProductsModel> cart;
  CartLoaded(this.cart);
}

class CartError extends CartState {
  final String errorMessage;
  CartError(this.errorMessage);
}
