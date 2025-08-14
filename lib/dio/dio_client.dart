import 'dart:developer' as developer;

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../env/app_env.dart';
import '../services/token_storage.dart';
import '../routing/app_router.dart';

final dioProvider = Provider<Dio>((ref) {
	final dio = Dio(
		BaseOptions(
			baseUrl: AppEnv.apiBaseUrl,
			connectTimeout: const Duration(seconds: 15),
			receiveTimeout: const Duration(seconds: 20),
			sendTimeout: const Duration(seconds: 20),
			headers: {'Content-Type': 'application/json'},
		),
	);

	dio.interceptors.add(
		InterceptorsWrapper(
			onRequest: (options, handler) async {
				try {
					final token = await ref.read(tokenStorageProvider).readToken();
					if (token != null && token.isNotEmpty) {
						options.headers['Authorization'] = 'Bearer ' + token;
					}
				} catch (_) {}
				handler.next(options);
			},
			onError: (e, handler) async {
				final status = e.response?.statusCode;
				if (status == 401) {
					await ref.read(tokenStorageProvider).clearToken();
					// trigger a router refresh
					ref.read(authGateNotifierProvider).notifyAuthChanged();
				}
				handler.next(e);
			},
		),
	);

	// Basic logging
	dio.interceptors.add(
		LogInterceptor(
			request: true,
			requestHeader: false,
			requestBody: true,
			responseHeader: false,
			responseBody: false,
			logPrint: (obj) => developer.log(obj.toString(), name: 'DIO'),
		),
	);

	return dio;
});