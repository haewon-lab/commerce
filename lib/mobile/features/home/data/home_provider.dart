import 'package:commerce/mobile/features/home/data/home_api.dart';
import 'package:commerce/mobile/features/home/data/home_repository.dart';
import 'package:commerce/networks/client_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final homeProvider = Provider<HomeRepository>((ref) {
  final client = ref.read(dioProvider);
  final api = HomeApi(client);
  return HomeRepositoryImpl(api);
});

final categoriesProvider = FutureProvider((ref) async {
  return ref.read(homeProvider).getCategories();
});