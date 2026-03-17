import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../infrastructure/database/database.dart';
import 'core_providers.dart';
import 'workspace_provider.dart';

final historyStreamProvider = StreamProvider<List<HistoryEntry>>((ref) {
  final repo = ref.watch(apiRepositoryProvider);
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (workspaceId == null) return Stream.value([]);
  return repo.watchHistory(workspaceId);
});
