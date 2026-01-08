import 'package:animations/animations/hidden_drawer/home_page.dart';
import 'package:animations/animations/hidden_drawer/settings_page.dart';
import 'package:flutter/material.dart';
import 'package:hidden_drawer_menu/hidden_drawer_menu.dart';

class MyHiddenDrawer extends StatefulWidget {
  const MyHiddenDrawer({super.key});

  @override
  State<MyHiddenDrawer> createState() => _MyHiddenDrawerState();
}

class _MyHiddenDrawerState extends State<MyHiddenDrawer> {

  List<ScreenHiddenDrawer> _pages = [];

  final drawerTextStyle = TextStyle(
    fontWeight: FontWeight.bold,
    // color: Colors.white,
    fontSize: 18
  );

  @override
  void initState() {
    // TODO: implement initState

    _pages = [
      ScreenHiddenDrawer(
        ItemHiddenMenu(
          name: "Home Page",
          selectedStyle: drawerTextStyle,
          baseStyle: drawerTextStyle,
        ),
        HomePage(),
      ),

      ScreenHiddenDrawer(
        ItemHiddenMenu(
          name: "Settings Page",
          selectedStyle: drawerTextStyle,
          baseStyle: drawerTextStyle,
        ),
        SettingsPage(),
      ),
    ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return HiddenDrawerMenu(
      backgroundColorMenu: Theme.of(context).colorScheme.inversePrimary,
      initPositionSelected: 0,
      screens: _pages,
      slidePercent: 48,
    );
  }
}