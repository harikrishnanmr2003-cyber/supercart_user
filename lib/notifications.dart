import 'package:flutter/material.dart';

class Notyfication extends StatefulWidget {
  const Notyfication({super.key});

  @override
  State<Notyfication> createState() => _NotyficationState();
}

class _NotyficationState extends State<Notyfication> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink.shade100,
        title: Text("Notifications",
        style: TextStyle(
          color: Colors.black
        ),),
      ),
      body:
      ListTile(

      ),
      
    );
  }
}
