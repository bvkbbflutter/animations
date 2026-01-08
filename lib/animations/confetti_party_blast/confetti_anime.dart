import 'dart:math';

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';

class ConfettiAnime extends StatefulWidget {
  const ConfettiAnime({super.key});

  @override
  State<ConfettiAnime> createState() => _ConfettiAnimeState();
}

class _ConfettiAnimeState extends State<ConfettiAnime> {
  final _controller = ConfettiController();

  bool isPlaying = false;

  @override
  void dispose() {
    // TODO: implement dispose
    _controller.dispose();

    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Scaffold(
          appBar: AppBar(
            title: const Text("Confetti Animation"),
          ),
          body: Center(
            child: ElevatedButton(
              onPressed: (){
                if (isPlaying){
                  _controller.stop();
                } else{
                  _controller.play();
                }
                setState(() {
                  isPlaying = !isPlaying;
                });
              }, child: Text(isPlaying ? "Stop" : "Play")),
          ),
        ),

        ConfettiWidget(
          confettiController: _controller,
          blastDirection: pi / 2,
          emissionFrequency: .1,
          colors: const [
            Colors.deepPurple,
            Colors.green
          ],
          gravity: 1,
        ),
      ],
    );
  }
}