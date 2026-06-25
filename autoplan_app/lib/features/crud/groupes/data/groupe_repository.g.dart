// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'groupe_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GroupeRepository)
final groupeRepositoryProvider = GroupeRepositoryProvider._();

final class GroupeRepositoryProvider
    extends $AsyncNotifierProvider<GroupeRepository, List<Groupe>> {
  GroupeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'groupeRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$groupeRepositoryHash();

  @$internal
  @override
  GroupeRepository create() => GroupeRepository();
}

String _$groupeRepositoryHash() => r'ab70777cefc3f9bc173cb4e92cd2fae9a3b08ba3';

abstract class _$GroupeRepository extends $AsyncNotifier<List<Groupe>> {
  FutureOr<List<Groupe>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Groupe>>, List<Groupe>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Groupe>>, List<Groupe>>,
              AsyncValue<List<Groupe>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
