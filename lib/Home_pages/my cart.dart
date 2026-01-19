import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Carts extends StatefulWidget {
  @override
  State<Carts> createState() => _CartsState();
}

class _CartsState extends State<Carts> {

  final CollectionReference product = FirebaseFirestore.instance.collection("Products");


  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return Scaffold(body: Center(child: Text("Please login")));
    }

    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.indigo,


          title: Text("My Cart",
          style: TextStyle(
            color: Colors.white
          ),
          )),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("Cart")
            .where("userId", isEqualTo: user.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.data!.docs.isEmpty) {
            return Center(child: Text("Cart is empty"));
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var data = snapshot.data!.docs[index];
              return InkWell(
                onTap: (){
                  Navigator.pushNamed(context, "items",
                      arguments: {
                        "Image": data["Image"],
                        "Name": data["Name"],
                        "price": data["price"],
                        "discription": data["discription"],
                        "Size": data["Size"],
                        "Stock" : data["Stock"],
                        "catogary": data["catogary"],
                        "id": data.id,
                        "hasSize": data["hasSize"],
                        "productId": product.id,
                        //"count" : snap["count"]
                      }
                  );
                },
                child: ListTile(
                  leading: Image.network(data["Image"]),
                  title: Text(data["Name"]),
                  subtitle: Text("₹${data["price"]}"),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      FirebaseFirestore.instance
                          .collection("Cart")
                          .doc(data.id)
                          .delete();
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
