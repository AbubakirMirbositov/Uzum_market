import 'package:flutter/material.dart';
import 'package:uzum_market/src/features/home/repository/repository.dart';

enum HomeStatus { loading, success, error }

class HomeProvider extends ChangeNotifier {
  HomeStatus status = HomeStatus.loading;
  List data = [];

  Future<void> getProducts() async {
    try {
      data = await HomeRepository.getProducts();
      status = HomeStatus.success;
    } catch (e) {
      status = HomeStatus.error;
    }

    notifyListeners();
  }

  Future<void> addProduct(
    String name,
    String image,
    String rating,
    String comments,
    String oldPrice,
    String price,
  ) async {
    await HomeRepository.addProduct({
      "name": name,
      "image": image.trim(),
      "rating": rating,
      "comments": comments,
      "oldPrice": oldPrice,
      "price": price,
    });

    await getProducts();
  }

  Future<void> deleteProduct(String id) async {
    await HomeRepository.deleteProduct(id);
    await getProducts();
  }
}