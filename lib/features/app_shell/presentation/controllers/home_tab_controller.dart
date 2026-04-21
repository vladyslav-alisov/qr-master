import 'package:flutter_riverpod/flutter_riverpod.dart';

enum HomeTab { home, scan, create, myCodes, history }

class HomeTabController extends Notifier<HomeTab> {
  @override
  HomeTab build() => HomeTab.home;

  void setTab(HomeTab tab) {
    state = tab;
  }
}

final homeTabControllerProvider = NotifierProvider<HomeTabController, HomeTab>(
  HomeTabController.new,
);
