
import 'package:final_project/Home_pages/home_products.dart';
import 'package:final_project/Home_pages/my%20cart.dart';
import 'package:final_project/notifications.dart';
import 'package:final_project/Home_pages/oders_page.dart';
import 'package:final_project/Home_pages/searchbar.dart';
import 'package:final_project/Home_pages/user.dart';

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class Hom extends StatefulWidget {
  const Hom({super.key});

  @override
  State<Hom> createState() => _HomState();
}

class _HomState extends State<Hom> {

  int selectesd = 0;
  List page = [
    HomeProduct(),
    Searchh(),
    Oderss(),
    Userr()


  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(


      bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.blueGrey,
          selectedItemColor: Colors.red,
          unselectedItemColor: Colors.white,
          currentIndex: 0,
          onTap: (index){
            setState(() {
              selectesd = index;
            });
          },


          items: [
            BottomNavigationBarItem(
                icon: Icon(Icons.home,
                color: Colors.black,),
              label: "Home"
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.search,
                color: Colors.black),
              label: "lightings"
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.backpack,
                    color: Colors.black
                ),
              label: "Oders"
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.person,
                    color: Colors.black),
              label: "user"
            ),



      ]),
      body:page [selectesd],
      backgroundColor: Colors.orange.shade100,

    );
  }
}
