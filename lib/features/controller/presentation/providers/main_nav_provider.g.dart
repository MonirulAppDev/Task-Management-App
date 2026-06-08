// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'main_nav_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MainNav)
final mainNavProvider = MainNavProvider._();

final class MainNavProvider extends $NotifierProvider<MainNav, int> {
  MainNavProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mainNavProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mainNavHash();

  @$internal
  @override
  MainNav create() => MainNav();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$mainNavHash() => r'7ee697e318a55fbd4b5f34ce29ff2eb5f0c41976';

abstract class _$MainNav extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
