import 'package:flutter/material.dart';

class DragDropList extends StatefulWidget {
  const DragDropList({super.key});

  @override
  State<DragDropList> createState() => _DragDropListState();
}

class _DragDropListState extends State<DragDropList> {

  final List myTiles = [
    'A',
    'B',
    'C',
    'D',
  ];

  void updateMyTiles(int oldIndex, int newIndex){
    setState(() {
      // an adjustment need when moving the tile down the list
      if (oldIndex < newIndex){
        newIndex--;
      }
      // do swapping operaions
      final tile = myTiles.removeAt(oldIndex);

      // place the tile in the new position
      myTiles.insert(newIndex, tile);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Drag Drop List"),
      ),
      body: ReorderableListView(
        children: [
          for (final tile in myTiles)
            ListTile(
              key: ValueKey(tile),
              title: Text(tile),
            )
        ],
        onReorder: (oldIndex, newIndex) => updateMyTiles(oldIndex, newIndex),
      ),
    );
  }
}