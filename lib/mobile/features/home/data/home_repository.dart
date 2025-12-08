import 'package:commerce/mobile/features/home/data/home_api.dart';
import 'package:commerce/mobile/models/category.dart';

abstract class HomeRepository {
  Future<List<Category>> getCategories();
}

class HomeRepositoryImpl extends HomeRepository {
  final HomeApi homeApi;

  HomeRepositoryImpl(this.homeApi);

  @override
  Future<List<Category>> getCategories() async {
    final data = await homeApi.fetchCategory();
    return data.map((e) => e.toEntity()).toList();
  }
}