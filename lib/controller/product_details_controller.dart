// controller/product_details_controller.dart
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:shopping_cart/model/product_model.dart';
import 'package:shopping_cart/service/api_services/api_services.dart';


class ProductDetailsController with ChangeNotifier {
  bool isLoading = false;
  ProductDetailsResModel? productDetails;

  Future<void> getProductDetails({required String pdId}) async {
    isLoading = true;
    notifyListeners();
    final data = await ApiServices.getData("products/$pdId");
    if (data != null) {
      log(data);
      productDetails = productDetailsResModelFromJson(data);
    } else {
      print("Failed to fetch Categories");
    }

    isLoading = false;
    notifyListeners();
  }
}