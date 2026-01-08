import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class SlidableWidget extends StatefulWidget {
  const SlidableWidget({super.key});

  @override
  State<SlidableWidget> createState() => _SlidableWidgetState();
}

class _SlidableWidgetState extends State<SlidableWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Slidable Widget"),
      ),

      body: Column(
        children: [
          Slidable(
            startActionPane: ActionPane(
              /// open this plugin documentation for differernt types of motions
              motion: ScrollMotion(),
              children: [
                SlidableAction(
                  onPressed: (context){
                    // do call operation
                    print("calling");
                  },
                  icon: Icons.phone,
                  backgroundColor: Colors.green,
                ),

                SlidableAction(
                  onPressed: (context){
                    // do call operation
                    print("chatting");
                  },
                  icon: Icons.chat,
                  backgroundColor: Colors.blue,
                ),
                
              ]),
            endActionPane: ActionPane(
              motion: ScrollMotion(),
              children: [
                SlidableAction(
                  onPressed: (context){
                    // do delete operation
                    print("deleted");
                  },
                  icon: Icons.delete,
                  backgroundColor: Colors.red,
                )
              ]
            ),
            child: Container(
              color: Colors.grey.shade300,
              child: const ListTile(
                title: Text("Slide me"),
                subtitle: Text("You can slide left and right"),
                leading: Icon(Icons.person),
              ),
            ),
          ),
        ],
      ),

    );
  }
}