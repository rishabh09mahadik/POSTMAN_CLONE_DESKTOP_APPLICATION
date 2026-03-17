import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../infrastructure/database/database.dart';
import 'core_providers.dart';
import 'workspace_provider.dart';

final collectionStreamProvider = StreamProvider<List<Collection>>((ref) {
  final repo = ref.watch(apiRepositoryProvider);
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (workspaceId == null) return Stream.value([]);
  return repo.watchCollections(workspaceId);
});

final foldersInCollectionProvider = StreamProvider.family<List<RequestFolder>, String>((ref, collectionId) {
  final repo = ref.watch(apiRepositoryProvider);
  return repo.watchFolders(collectionId);
});
