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
      body: Container(
        width: 200,
        height: 200,
         decoration: BoxDecoration(
           image: DecorationImage(image: NetworkImage("https://firebasestorage.googleapis.com/v0/b/my-radio-e395b.firebasestorage.app/o/images%2F1765871969485064?alt=media&token=fda0ea31-2ec1-4c40-b4ca-743939335530"),
          fit: BoxFit.fill)
         ),
      )

      
    );
  }
}
