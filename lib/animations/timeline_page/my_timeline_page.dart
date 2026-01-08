import 'package:animations/animations/timeline_page/my_timeline_tile.dart';
import 'package:flutter/material.dart';

class MyTimelinePage extends StatefulWidget {
  const MyTimelinePage({super.key});

  @override
  State<MyTimelinePage> createState() => _MyTimelinePageState();
}

class _MyTimelinePageState extends State<MyTimelinePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Timeline Widget"),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40) ,
        child: ListView(
          children: const [
            // start timeline
            MyTimelineTile(
              isFirst: true,
              isLast: false,
              isPast: true,
              eventCard: Text("Order Placed"),
            ),
            // middle timeline
        
            MyTimelineTile(
              isFirst: false,
              isLast: false,
              isPast: true,
              eventCard: Text("Order Confirmed"),
            ),

            MyTimelineTile(
              isFirst: false,
              isLast: false,
              isPast: true,
              eventCard: Text("Order Shipped"),
            ),
            
        
            // last timeline
            MyTimelineTile(
              isFirst: false,
              isLast: true,
              isPast: false,
              eventCard: Text("Delivered"),
            ),
          ],
        ),
      ),
    );
  }
}