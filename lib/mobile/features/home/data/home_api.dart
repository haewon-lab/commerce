import 'package:commerce/mobile/models/category.dart';
import 'package:dio/dio.dart';

class HomeApi {
  final Dio client;
  HomeApi(this.client);

  Future<List<Category>> fetchCategory() async {
    final result = await client.get("/api/mobile/products/home-categories");
    return (result.data as List)
        .map((e) => Category.fromJson(e))
        .toList();
  }
}