import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../infrastructure/database/database.dart';
import 'core_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// part 'workspace_provider.g.dart';

final workspaceListProvider = StreamProvider<List<Workspace>>((ref) {
  return ref.watch(apiRepositoryProvider).watchWorkspaces();
});

final activeWorkspaceIdProvider = NotifierProvider<ActiveWorkspaceId, String?>(ActiveWorkspaceId.new);

class ActiveWorkspaceId extends Notifier<String?> {
  @override
  String? build() {
    return null;
  }
  
  void set(String id) {
    state = id;
  }
}
