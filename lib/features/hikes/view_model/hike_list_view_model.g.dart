// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hike_list_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HikeList)
const hikeListProvider = HikeListProvider._();

final class HikeListProvider extends $NotifierProvider<HikeList, List<Hike>> {
  const HikeListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hikeListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hikeListHash();

  @$internal
  @override
  HikeList create() => HikeList();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Hike> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Hike>>(value),
    );
  }
}

String _$hikeListHash() => r'ccb1ad2efe71d1da9f5f3b6649cb9522aaadb6d5';

abstract class _$HikeList extends $Notifier<List<Hike>> {
  List<Hike> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<Hike>, List<Hike>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Hike>, List<Hike>>,
              List<Hike>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
