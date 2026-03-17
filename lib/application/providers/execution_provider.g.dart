// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'execution_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$lastResponseHash() => r'7fa722d05d9eebe283518798059dd16f1323a966';

/// See also [LastResponse].
@ProviderFor(LastResponse)
final lastResponseProvider =
    NotifierProvider<LastResponse, ResponseModel?>.internal(
  LastResponse.new,
  name: r'lastResponseProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$lastResponseHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$LastResponse = Notifier<ResponseModel?>;
String _$requestExecutorHash() => r'f4242c2cfa9a152178d6cf78a60103500b7ce6bc';

/// See also [RequestExecutor].
@ProviderFor(RequestExecutor)
final requestExecutorProvider =
    AutoDisposeAsyncNotifierProvider<RequestExecutor, void>.internal(
  RequestExecutor.new,
  name: r'requestExecutorProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$requestExecutorHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$RequestExecutor = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
