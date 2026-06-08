import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'main_nav_provider.g.dart';

@riverpod
class MainNav extends _$MainNav {
  @override
  int build() => 2;

  void setIndex(int index) {
    state = index;
  }
}
