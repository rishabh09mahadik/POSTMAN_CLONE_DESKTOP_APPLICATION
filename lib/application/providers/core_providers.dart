import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../infrastructure/database/database.dart';
import '../../infrastructure/http/api_client.dart';
import '../../infrastructure/repositories/api_repository.dart';

part 'core_providers.g.dart';

@Riverpod(keepAlive: true)
AppDatabase database(Ref ref) {
  return AppDatabase();
}

@Riverpod(keepAlive: true)
ApiClient apiClient(Ref ref) {
  return ApiClient();
}

@Riverpod(keepAlive: true)
ApiRepository apiRepository(Ref ref) {
  final db = ref.watch(databaseProvider);
  return ApiRepository(db);
}
