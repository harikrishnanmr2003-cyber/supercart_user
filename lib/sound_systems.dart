import 'package:final_project/product_payments/bluetooth.dart';
import 'package:flutter/material.dart';

class Sound extends StatefulWidget {
  const Sound({super.key});

  @override
  State<Sound> createState() => _SoundState();
}

class _SoundState extends State<Sound> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          bottom: TabBar(
              indicatorColor: Colors.indigo,
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.amberAccent,
              labelColor: Colors.red,
              unselectedLabelColor: Colors.blueAccent.shade200,


              tabs: [
            Tab(
              child: Text("blutooth speaker"),
            ),
                Tab(
                  child: Text("home theatres"),
                ),
                Tab(
                  child: Text("Tower speakers"),
                ),


          ]),
        ),
        body: TabBarView(children: [
         Blue(),
          Blue(),
          Blue()
          // Container(
          //   width: 100,
          //   height: 100,
          //   color: Colors.green,
          // ),
          // Container(
          //   width: 100,
          //   height: 100,
          //   color: Colors.red,
          // )
        ]),
      ),
    );
  }
}
