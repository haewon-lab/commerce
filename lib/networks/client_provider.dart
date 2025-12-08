import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'http://127.0.0.1:3000',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  // dio.interceptors.add(
  //   LogInterceptor(
  //     request: true,
  //     requestHeader: true,
  //     responseHeader: false,
  //     requestBody: true,
  //     responseBody: true,
  //   ),
  // );

  return dio;
});