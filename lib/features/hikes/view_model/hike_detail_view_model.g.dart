// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hike_detail_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HikeDetail)
const hikeDetailProvider = HikeDetailFamily._();

final class HikeDetailProvider
    extends $AsyncNotifierProvider<HikeDetail, Hike?> {
  const HikeDetailProvider._({
    required HikeDetailFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'hikeDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$hikeDetailHash();

  @override
  String toString() {
    return r'hikeDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  HikeDetail create() => HikeDetail();

  @override
  bool operator ==(Object other) {
    return other is HikeDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$hikeDetailHash() => r'eda4ef633a8e76b2b89143d5dd6d00778da81453';

final class HikeDetailFamily extends $Family
    with
        $ClassFamilyOverride<
          HikeDetail,
          AsyncValue<Hike?>,
          Hike?,
          FutureOr<Hike?>,
          int
        > {
  const HikeDetailFamily._()
    : super(
        retry: null,
        name: r'hikeDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  HikeDetailProvider call(int id) =>
      HikeDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'hikeDetailProvider';
}

abstract class _$HikeDetail extends $AsyncNotifier<Hike?> {
  late final _$args = ref.$arg as int;
  int get id => _$args;

  FutureOr<Hike?> build(int id);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref = this.ref as $Ref<AsyncValue<Hike?>, Hike?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Hike?>, Hike?>,
              AsyncValue<Hike?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
