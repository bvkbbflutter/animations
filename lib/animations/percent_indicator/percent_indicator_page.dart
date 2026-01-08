import 'package:flutter/material.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';

class PercentIndicatorPage extends StatefulWidget {
  const PercentIndicatorPage({super.key});

  @override
  State<PercentIndicatorPage> createState() => _PercentIndicatorPageState();
}

class _PercentIndicatorPageState extends State<PercentIndicatorPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Percent Indicator"),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CircularPercentIndicator(
              animation: true,
              animationDuration: 1000,
              radius: 100,
              lineWidth: 15,
              percent: .4,
              circularStrokeCap: CircularStrokeCap.round,
              backgroundColor: Colors.deepPurple.shade100,
              progressColor: Colors.deepPurple,
              center: const Text(
                "40%",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                  fontSize: 30
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: LinearPercentIndicator(
                animation: true,
                animationDuration: 1000,
                backgroundColor: Colors.deepPurple.shade100,
                progressColor: Colors.deepPurple,
                lineHeight: 20,
                percent: .73,
                linearStrokeCap: LinearStrokeCap.round,
                trailing: Icon(Icons.download, color: Colors.deepPurple,),
                leading: Text("73 %", style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold, fontSize: 25),),
                
              ),
            ),
          ],
        ),
      ),
    );
  }
}