import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/request_model.dart';
import 'core_providers.dart';

final requestsInCollectionProvider = StreamProvider.family<List<RequestModel>, String>((ref, collectionId) {
  final repo = ref.watch(apiRepositoryProvider);
  return repo.watchRequestsInCollection(collectionId);
});
