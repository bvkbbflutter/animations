import 'package:animations/animations/timeline_page/my_timeline_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(AnimationsApp());
}

class AnimationsApp extends StatelessWidget {
  const AnimationsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSwatch(),
        // colorSchemeSeed: Colors.deepPurple
      ),

      /// confetty animation like party blast
      // home: ConfettiAnime(),

      /// my hidden drawer animation
      // home: MyHiddenDrawer(),

      /// slidable actions buttons
      // home: SlidableWidget(),

      /// slide to action button
      // home: SlideToPay(),

      /// drag and drop list
      // home: DragDropList(),

      /// liquid pull to refresh
      // home: MyLiquidPullToRefresh(),

      /// percentage indicator
      // home: PercentIndicatorPage(),

      /// cubit page view
      // home: CubicPageView(),

      /// timeline widget
      home: MyTimelinePage(),
    );
  }
}