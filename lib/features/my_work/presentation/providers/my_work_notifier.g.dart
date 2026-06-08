// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_work_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MyWorkNotifier)
final myWorkProvider = MyWorkNotifierProvider._();

final class MyWorkNotifierProvider
    extends $NotifierProvider<MyWorkNotifier, MyWorkState> {
  MyWorkNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myWorkProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myWorkNotifierHash();

  @$internal
  @override
  MyWorkNotifier create() => MyWorkNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MyWorkState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MyWorkState>(value),
    );
  }
}

String _$myWorkNotifierHash() => r'f5bb9fecc1704083c890e5123eec0dd5f0e6cca1';

abstract class _$MyWorkNotifier extends $Notifier<MyWorkState> {
  MyWorkState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<MyWorkState, MyWorkState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MyWorkState, MyWorkState>,
              MyWorkState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
