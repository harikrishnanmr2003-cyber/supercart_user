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

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: snapshot.data!.docs.length,
                  itemBuilder: (context, index) {
                    var data = snapshot.data!.docs[index];
                    return ListTile(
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
                    );
                  },
                ),
              ),

              // 👇 CHECKOUT BAR
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(color: Colors.grey, blurRadius: 4),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Proceed to Checkout",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    ElevatedButton(
                        onPressed: () {
                          int totalAmount = 0;
                          List<Map<String, dynamic>> products = [];

                          for (var doc in snapshot.data!.docs) {

                            int price = 0;
                            if (doc["price"] != null) {
                              price = int.tryParse(doc["price"].toString()) ?? 0;
                            }

                            totalAmount += price;

                            products.add({
                              "name": doc["Name"] ?? "",
                              "image": doc["Image"] ?? "",
                              "price": price,
                              "productId": doc["productId"] ?? "",
                            });
                          }

                          Navigator.pushNamed(
                            context,
                            "direct",
                            arguments: {
                              "totalAmount": totalAmount,
                              "products": products,
                            },
                          );
                        },


                        child: Text("Checkout"),
                    ),
                  ],
                ),
              ),
            ],
          );

        },
      ),
    );
  }
}
