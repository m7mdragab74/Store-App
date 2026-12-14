import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:store_app/cart/cart_model.dart';
import 'package:store_app/services/dio_service.dart';
import 'package:store_app/services/endpoints.dart';

class CartRepo {
  final DioService _dioService = DioService();
  Future<List<CartModel>> getAllCarts() async {
    try {
      final response = await _dioService.getData(endpoint: Endpoints.carts);
      final data = response.data as List<dynamic>;
      return data.map((e) => CartModel.fromjson(e)).toList();
    } on DioException catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  Future<List<ProductsModel>> addToCart(CartModel cartModel) async {
    try {
      final response = await _dioService.postData(
          endpoint: Endpoints.carts, data: cartModel.toJson());
      final data = (response.data["products"] as List<dynamic>);
      return data.map((e) => ProductsModel.fromjson(e)).toList();
    } on DioException catch (e) {
      log(e.toString());
      rethrow;
    }
  }
}
