import 'package:flutter/material.dart';
import 'package:flutter_carousel_slider/carousel_slider.dart';

class CubicPageView extends StatefulWidget {
  const CubicPageView({super.key});

  @override
  State<CubicPageView> createState() => _CubicPageViewState();
}

class _CubicPageViewState extends State<CubicPageView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: CarouselSlider(
        slideTransform: CubeTransform(),
        slideIndicator: CircularSlideIndicator(
          padding: EdgeInsets.only(bottom: 20),
          currentIndicatorColor: Colors.white,
          indicatorBackgroundColor: Colors.black.withOpacity(.2),
        ),
        children: [
          // page 1
          Container(
            color: Colors.pink,
          ),

          // page 2
          Container(
            color: Colors.deepPurple,
          ),

          // page 3
          Container(
            color: Colors.green,
          ),
        ]
      ),
    );
  }
}