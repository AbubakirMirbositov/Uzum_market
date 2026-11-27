
import 'package:flutter/material.dart';
import 'package:uzum_market/src/features/home/repository/repository.dart';

enum HomeStatus { loading, success, error }

class HomeProvider extends ChangeNotifier {
  HomeStatus status = HomeStatus.loading;
  List data = [];

  Future<void> getLaptops() async {
    try {
      data = await HomeRepository.getLaptops();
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
    String price,
  ) async {
    try {
      await HomeRepository.addLaptop({
        "name": name,
        "image": image,
        "rating": rating,
        "comments": comments,
        "price": price,
      });
      await getLaptops();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteProduct(String id) async {
    try {
      await HomeRepository.deleteProduct(id);
      await getLaptops();
    } catch (e) {
      rethrow;
    }
  }
}
