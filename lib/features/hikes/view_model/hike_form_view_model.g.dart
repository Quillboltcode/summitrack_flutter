// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hike_form_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HikeForm)
const hikeFormProvider = HikeFormFamily._();

final class HikeFormProvider extends $AsyncNotifierProvider<HikeForm, Hike?> {
  const HikeFormProvider._({
    required HikeFormFamily super.from,
    required int? super.argument,
  }) : super(
         retry: null,
         name: r'hikeFormProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$hikeFormHash();

  @override
  String toString() {
    return r'hikeFormProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  HikeForm create() => HikeForm();

  @override
  bool operator ==(Object other) {
    return other is HikeFormProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$hikeFormHash() => r'b6cb214c868b8d9f0bbea996c46c3aede521c1dc';

final class HikeFormFamily extends $Family
    with
        $ClassFamilyOverride<
          HikeForm,
          AsyncValue<Hike?>,
          Hike?,
          FutureOr<Hike?>,
          int?
        > {
  const HikeFormFamily._()
    : super(
        retry: null,
        name: r'hikeFormProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  HikeFormProvider call(int? hikeId) =>
      HikeFormProvider._(argument: hikeId, from: this);

  @override
  String toString() => r'hikeFormProvider';
}

abstract class _$HikeForm extends $AsyncNotifier<Hike?> {
  late final _$args = ref.$arg as int?;
  int? get hikeId => _$args;

  FutureOr<Hike?> build(int? hikeId);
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
