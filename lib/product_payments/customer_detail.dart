
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/Home_pages/oders_page.dart';
import 'package:final_project/product_payments/edit_address.dart';

import 'package:flutter/material.dart';

class Customed extends StatefulWidget {
  const Customed({super.key});

  @override
  State<Customed> createState() => _CustomedState();
}

final CollectionReference adres = FirebaseFirestore.instance.collection("Address");

class _CustomedState extends State<Customed> {






  bool go = true;
  bool we = false;

  
  @override
  Widget build(BuildContext context) {

   final fund = ModalRoute.of(context)!.settings.arguments as Map;

   var img = fund["Image"];
   var nme = fund["Name"];
   var rte = fund["price"];


    return Scaffold(
      //backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text("Customer Details",
        style: TextStyle(
          color: Colors.white
        ),),
      ),
      body: StreamBuilder(
        stream: adres.snapshots(),
        builder: (context, snapshot) {
          if(snapshot.hasData) {
            return ListView.builder(
                itemCount: snapshot.data!.docs.length,
                itemBuilder: (context, int index) {
                  final snap = snapshot.data!.docs[index];
              return SizedBox(
                height: 800,
                child: ListView(
                    scrollDirection: Axis.vertical,
                    children: [

                      Container(
                        height: 35,
                        width: 100,

                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("Address",
                            style: TextStyle(
                                color: Colors.black
                            ),
                          ),
                        ),
                      ),
                      CheckboxMenuButton(value: go,
                          onChanged: (val) {
                            val = go;
                          }, child: Container(
                              color: Colors.white,
                              height: 100,
                              width: 970,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(snap["House Name"]),
                              )
                          )),
                      CheckboxMenuButton(value: we,
                          onChanged: (val) {
                            setState(() {
                              val = we;
                            });
                          }, child: Container(
                              color: Colors.white,
                              height: 100,
                              width: 970,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text("abc,house,\n"
                                    "elamakkara,po,682006,\n"
                                    "ernakulam,kerala"),
                              )
                          )),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: MaterialButton(
                                color: Colors.blue.shade200,
                                child: Text("Add", style: TextStyle(
                                    color: Colors.black
                                ),),
                                onPressed: () {
                                  Navigator.push(context,
                                      MaterialPageRoute(builder: (context) {
                                        return Address();
                                      }));
                                }),
                          )
                        ],
                      ),


                      Container(
                        height: 350,
                        width: 600,
                        color: Colors.white,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                width: 150,
                                height: 50,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text("product details", style: TextStyle(
                                      color: Colors.black
                                  ),),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                width: 300,
                                height: 100,


                                child: Text("JBL Flip 6,\n"
                                    "Delivery on Dec - 6,\n"
                                    "quantity = 1nos,\n"
                                    "Rs = 7999/-",
                                  style: TextStyle(
                                      color: Colors.black
                                  ),),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                width: 150,
                                height: 40,
                                child: Text("Payment Methods",
                                  style: TextStyle(
                                    color: Colors.black,

                                  ),),
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Container(
                                    height: 40,
                                    width: 150,
                                    child: MaterialButton(
                                        color: Colors.blue.shade200,
                                        child: Text("cash on delivery",
                                          style: TextStyle(
                                              color: Colors.black
                                          ),),
                                        onPressed: () {

                                        }),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Container(
                                    height: 40,
                                    width: 120,
                                    child: MaterialButton(
                                        color: Colors.blue.shade200,
                                        child: Text("Rasser pay",
                                          style: TextStyle(
                                              color: Colors.black
                                          ),),
                                        onPressed: () {

                                        }),
                                  ),
                                )
                              ],
                            ),


                          ],
                        ),

                      ),
                      Container(
                        height: 40,
                        width: 300,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("Bill Summary",
                            style: TextStyle(
                                color: Colors.black
                            ),
                          ),
                        ),
                      ),
                      Container(
                        height: 100,
                        width: 250,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("product price = 7999,\n"
                              "GST = 18/-,\n"
                              "Delivery charge = 20,\n"
                              "Total Amount = 8137/-"),
                        ),
                      ),
                      Container(
                        width: 50,
                        height: 50,
                        child: MaterialButton(
                            color: Colors.blue.shade200,
                            child: Text("Place Oder", style: TextStyle(
                              color: Colors.black,

                            ),),
                            onPressed: () {
                              Navigator.push(
                                  context, MaterialPageRoute(builder: (context) {
                                return Oderss();
                              }));
                            }),
                      )


                    ]
                ),
              );
            });
          } return CircularProgressIndicator();
        }
      ),

    );
  }
}
