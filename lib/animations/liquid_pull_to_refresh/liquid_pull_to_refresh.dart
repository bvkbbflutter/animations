import 'package:flutter/material.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';

class MyLiquidPullToRefresh extends StatefulWidget {
  const MyLiquidPullToRefresh({super.key});

  @override
  State<MyLiquidPullToRefresh> createState() => _MyLiquidPullToRefreshState();
}

class _MyLiquidPullToRefreshState extends State<MyLiquidPullToRefresh> {

  Future<void> _handleRefresh() async {
    await Future.delayed(Duration(seconds: 2));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Refresh Animation"),
      ),

      body: LiquidPullToRefresh(
        backgroundColor: Colors.green,
        color: Colors.green.shade100,
        height: 120,
        animSpeedFactor: 2,
        showChildOpacityTransition: true,
        springAnimationDurationInMilliseconds: 800,
        onRefresh: _handleRefresh,
        child: ListView.builder(
          itemBuilder: (context, index){
            return Card(
              color: Colors.green.shade100,
              margin: EdgeInsets.all(10),
              child: ListTile(
                title: Text(
                  "Index : $index",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          },
          itemCount: 10,
        ),
      ),
    );
  }
}