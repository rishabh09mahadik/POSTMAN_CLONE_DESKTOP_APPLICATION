import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/environment_model.dart';
import 'core_providers.dart';
import 'workspace_provider.dart';

final environmentListProvider = StreamProvider<List<EnvironmentModel>>((ref) {
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (workspaceId == null) return Stream.value([]);
  return ref.watch(apiRepositoryProvider).watchEnvironments(workspaceId);
});

final activeEnvironmentIdProvider = NotifierProvider<ActiveEnvironmentId, String?>(ActiveEnvironmentId.new);

class ActiveEnvironmentId extends Notifier<String?> {
  @override
  String? build() => null;
  void set(String? id) => state = id;
}

final activeEnvironmentProvider = FutureProvider.autoDispose<EnvironmentModel?>((ref) async {
  final id = ref.watch(activeEnvironmentIdProvider);
  if (id == null) return null;
  return ref.watch(apiRepositoryProvider).getEnvironment(id);
});
