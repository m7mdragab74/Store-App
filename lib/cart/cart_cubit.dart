import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/cart/cart_model.dart';
import 'package:store_app/cart/cart_repo.dart';

import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepo _cartRepo;
  CartCubit(this._cartRepo) : super(CartInitial());
  Future<void> addToCart(CartModel cartModel) async {
    emit(CartLoading());
    try {
      final cart = await _cartRepo.addToCart(cartModel);
      emit(CartLoaded(cart));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }
}
