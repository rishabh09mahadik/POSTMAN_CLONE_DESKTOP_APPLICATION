import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../infrastructure/repositories/api_repository.dart';
import '../services/import_export_service.dart';
import 'core_providers.dart';

part 'import_export_provider.g.dart';

@riverpod
ImportExportService importExportService(ImportExportServiceRef ref) {
  final repo = ref.watch(apiRepositoryProvider);
  return ImportExportService(repo);
}
