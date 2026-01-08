import 'package:flutter/material.dart';

class EventCard extends StatelessWidget {
  final bool isPast;
  final child;
  const EventCard({super.key, required this.isPast, required this.child });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isPast ? Colors.deepPurple.shade300 : Colors.deepPurple.shade100,
        borderRadius: BorderRadius.circular(8)
      ),
      child: child,
    );
  }
}