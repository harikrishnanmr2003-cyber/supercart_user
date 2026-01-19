
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class Oderss extends StatefulWidget {
  const Oderss({super.key});

  @override
  State<Oderss> createState() => _OderssState();
}

class _OderssState extends State<Oderss> {

  final CollectionReference product = FirebaseFirestore.instance.collection("Products");
  final CollectionReference oder = FirebaseFirestore.instance.collection("Oders");
  final String uid = FirebaseAuth.instance.currentUser!.uid;
  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (BuildContext,package,Widget?child) {
        return SafeArea(
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.indigo,
              title: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("My Oders",
                  style: TextStyle(
                    color: Colors.white,

                  ),),
              ),

            ),
            body:StreamBuilder(
              stream:  FirebaseFirestore.instance
                  .collection("Oders")
                  .where("uid", isEqualTo: uid)
                  .snapshots(),
              builder: (context, snapshot) {
                return ListView.builder(
                            itemCount: snapshot.data!.docs.length,   // count
                    scrollDirection: Axis.vertical,
                    itemBuilder: (context,index){
                      final snap = snapshot.data!.docs[index];
                      Timestamp ts = snap["expectedDelivery"];
                      DateTime date = ts.toDate();
                      String formattedDate = DateFormat('dd MMM yyyy').format(date);

                      return InkWell(
                    onTap: (){
                      Navigator.pushNamed((context), "trackk",
                      arguments: {
                        "name": snap["Name"],
                        "image": snap["Image"],
                        "price": snap["price"],
                        "address": snap["address"],
                        "orderDate": snap["orderDate"],
                        "expectedDelivery": snap["expectedDelivery"],
                        "paymentMethod" : snap["paymentMethod"],
                        "orderId": snap.id,



                      }
                      );

                    },
                    child: Card(
                      elevation: 20,
                      shadowColor: Colors.black,
                      child: Container(
                        width: 400,
                        height: 100,
                        color: Colors.grey.shade200,
                        child: ListTile(
                          leading: Container(
                            height: 150,
                            width: 100,
                            decoration: BoxDecoration(
                                image: DecorationImage(image: NetworkImage(snap["Image"][0]),
                                    fit: BoxFit.fill),
                            ),
                          ),
                          title: Text(snap["Name"],
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 20
                            ),),
                          subtitle: Text("Expected delivery date : $formattedDate",
                            style: TextStyle(
                                color: Colors.black
                            ),),
                          trailing: Icon(Icons.arrow_forward_ios_sharp,
                            color: Colors.black,),
                        ),
                      ),
                    ),
                  );
                });
              }
            )
          ),
        );
      }

    );
  }
}
