

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/Home_pages/my%20cart.dart';
import 'package:final_project/Home_pages/wishlist.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class Blue extends StatefulWidget {
  const Blue({super.key});

  @override
  State<Blue> createState() => _BlueState();
}

class _BlueState extends State<Blue> {

  final CollectionReference Favourate = FirebaseFirestore.instance.collection("Wishlist");
  final CollectionReference Cartss = FirebaseFirestore.instance.collection("Cart");
  final CollectionReference product = FirebaseFirestore.instance.collection("Products");

  TextEditingController nme = TextEditingController();
  TextEditingController rate = TextEditingController();
  TextEditingController img = TextEditingController();

  List<String> wishProductIds = [];

  bool isInWish(String productId) {
    return wishProductIds.contains(productId);
  }

  List<String>CartProductIds = [];
  
  bool Incart(String productId){
    return CartProductIds.contains(productId);
  }
  
  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (BuildContext,Numbers,Widget?child){
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.indigo,
            title: Text("cloths",
              style: TextStyle(
                  color: Colors.white
              ),),
          ),
          backgroundColor: Colors.grey.shade200,
          body: StreamBuilder(
              stream: product.snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return GridView.builder(
                      itemCount: snapshot.data!.docs.length,
                      scrollDirection: Axis.vertical,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisExtent: 350,
                        mainAxisSpacing: 10,
                      ),
                      itemBuilder: (BuildContext , int index) {
                        final snap = snapshot.data!.docs[index];


                        return InkWell(
                          onTap: () {
                            Navigator.pushNamed(context, "items",
                                arguments: {
                                  "Image": snap["Image"][index].toString(),
                                  "Name": snap["Name"],
                                  "price": snap["price"],
                                  "discription": snap["discription"],
                                  "Size": snap["Size"],
                                  //   "Stock" : snap["Stock"],
                                  "catogary": snap["catogary"],
                                  "id": snap.id,
                                  //"count" : snap["count"]
                                }
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 500,
                              width: 690,
                              color: Colors.grey.shade200,
                              child: Stack(
                                children: [
                                  Align(
                                    alignment: Alignment.topCenter,
                                    child: Container(
                                      height: 200,
                                      width: 450,
                                      decoration: BoxDecoration(
                                          image: DecorationImage(
                                              image: NetworkImage(
                                                 snap["Image"][0].toString()),
                                              fit: BoxFit.fill)
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                      top: 10,
                                      right: 10,
                                      child: CircleAvatar(
                                        backgroundColor: Colors.white,
                                        child: IconButton(onPressed: () {
                                          if(isInWish == false|| wishProductIds.isEmpty){
                                            try{
                                              FirebaseFirestore.instance.collection("Wishlist").add(
                                                {
                                                  "Name" : snap["Name"],
                                                  "Image" : snap["Image"][0].toString(),
                                                  "price" : snap["price"],
                                                  "id" : snap.id,
                                                   "user" : FirebaseAuth.instance.currentUser!.email,
                                                });
                                              setState(() {
                                                Favourate.add(snap.id);
                                              });


                                            }
                                            catch(e){
                                              print((e).toString());
                                            }
                                          }


                                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Wishh()));

                                        }, icon: Icon(Icons.favorite,
                                          color: wishProductIds.isEmpty?Colors.white: Colors.red)
                                        ),
                                      )
                                  ),
                                  Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Container(
                                      height: 130,
                                      width: 400,
                                      color: Colors.white,
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            height: 35,
                                            width: 160,
                                            //color: Colors.orange,
                                            child: Padding(
                                              padding: const EdgeInsets.all(
                                                  8.0),
                                              child: Text(snap["Name"],
                                                style: TextStyle(
                                                    color: Colors.black
                                                ),),
                                            ),
                                          ),
                                          Container(
                                            // color: Colors.brown,
                                            height: 20,
                                            width: 100,
                                            child: Center(
                                              child: Text(snap["price"],
                                                style: TextStyle(
                                                    color: Colors.black
                                                ),),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 30,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  // color: Colors.red,
                                                  height: 20,
                                                  width: 50,
                                                  child: Center(
                                                    child: Text("4.5",
                                                      style: TextStyle(
                                                          color: Colors.black
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  //color: Colors.green,
                                                  width: 20,
                                                  height: 30,
                                                  child: Icon(Icons.star,
                                                    color: Colors.yellow,),
                                                )
                                              ],
                                            ),
                                          ),

                                          Align(
                                            alignment: Alignment.bottomCenter,
                                            child: InkWell(
                                              onTap: () {
                                             if(Incart == false || CartProductIds.isEmpty || CartProductIds != product.id){
                                            try {
                                              FirebaseFirestore.instance.collection("Cart").add(
                                                {
                                                  "Name" : snap["Name"],
                                                  "Image" : snap["Image"][0].toString(),
                                                  "price" : snap["price"],
                                                  "id" : snap.id,
                                                  "user" : FirebaseAuth.instance.currentUser!.email
                                                }

                                              );
                                            }
                                            catch(e) {
                                              print(e);
                                            }


                                             }
                                             else{
                                               ScaffoldMessenger.of(context).showSnackBar(
                                                 SnackBar(content: Text("product already exist"))
                                               );
                                             }
                                             Navigator.push(context, MaterialPageRoute(builder: (context)=> Carts()));




                                              },
                                              child: Container(
                                                color: Colors.yellow,
                                                child: Center(
                                                    child: Text(CartProductIds == product.id ? 'Go to cart' : 'Add to cart')
                                                ),
                                                height: 30,
                                                width: 150,
                                                // child: Center(
                                                //   child: Text("Add To Cart",
                                                //     style: TextStyle(
                                                //         color: Colors.black
                                                //     ),),
                                                // ),
                                              ),
                                            ),
                                          )


                                        ],
                                      ),

                                    ),
                                  ),


                                ],
                              ),

                            ),
                          ),
                        );
                      });
                }
                return CircularProgressIndicator();
              }
          ),
        );
      }

    );
  }
}
