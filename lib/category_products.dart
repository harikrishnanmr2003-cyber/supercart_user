import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/Home_pages/my%20cart.dart';
import 'package:final_project/Home_pages/wishlist.dart';
import 'package:final_project/model_data.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CategoryProducts extends StatefulWidget {
  final String category;

  CategoryProducts({required this.category});

  @override
  State<CategoryProducts> createState() => _CategoryProductsState();
}

class _CategoryProductsState extends State<CategoryProducts> {

  final CollectionReference Favourate = FirebaseFirestore.instance.collection("Wishlist");
  final CollectionReference Cartss = FirebaseFirestore.instance.collection("Cart");
  final CollectionReference product = FirebaseFirestore.instance.collection("Products");

  TextEditingController nme = TextEditingController();
  TextEditingController rate = TextEditingController();
  TextEditingController img = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<CartWishlistProvider>(context, listen: false)
          .startListening();
    });
  }




  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<CartWishlistProvider>(context);

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.category.toUpperCase(),
          style: TextStyle(
            color: Colors.white
          ),
          ),
          backgroundColor: Colors.indigo,
        ),
        body: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection("Products")
              .where("catogary", isEqualTo: widget.category)
              .snapshots(),                                             // condition is checked here
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }

            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return Center(child: Text("No products found"));
            }

            return GridView.builder(
              padding: EdgeInsets.all(8),
              itemCount: snapshot.data!.docs.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                mainAxisExtent: 400,
              ),
              itemBuilder: (context, index) {
                var data = snapshot.data!.docs[index];

                return InkWell(
                  onTap: () {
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
                          "productId": data.id,
                          //"count" : snap["count"]
                        }
                    );
                  },
                  child: Card(
                      child: Expanded(
                        child: Column(
                          children: [
                            Stack(
                              children: [
                               Center(
                                 child: Container(
                                   height: 300,
                                   width: 200,
                                   child: Image.network(
                                     data["Image"][0],
                                     fit: BoxFit.cover,
                                   ),
                                 ),
                               ),
                                Align(
                                  alignment: Alignment.topRight,
                                  child:  CircleAvatar(
                                    backgroundColor: Colors.white,
                                    child: IconButton(onPressed: () {

                                      final user = FirebaseAuth.instance.currentUser;

                                      if (user == null) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text("Please login first")),
                                        );
                                        return;
                                      }




                                      final String uid = user.uid;

                                      if (!provider.isInWish(data.id)) {
                                        FirebaseFirestore.instance.collection(
                                            "Wishlist").add({
                                          "Name": data["Name"],
                                          "Image": data["Image"][0],
                                          "price": data["price"],
                                          "productId": data.id,
                                          "userId": uid,
                                        });

                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) => Wishh()),
                                        );
                                      }





                                    }
                                        , icon: Icon(Icons.favorite,
                                          color: provider.isInWish(data.id) ? Colors.red : Colors.grey,
                                        )
                                    ),
                                  ),
                                )
                                        ],
                            ),
                            Text(data["Name"]),
                            Text("₹${data["price"]}"),
                            MaterialButton(
                              color: provider.isInCart(data.id) ? Colors.green : Colors.yellow,
                                child: Text( provider.isInCart(data.id) ? "Added" : "Add to Cart",
                                style: TextStyle(
                                  color: Colors.black
                                ),),

                                onPressed: () {
                                  final user = FirebaseAuth.instance.currentUser;

                                  if (user == null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text("Please login first")),
                                    );
                                    return;
                                  }

                                  final String uid = user.uid;

                                  if (!provider.isInCart(data.id)) {
                                    FirebaseFirestore.instance.collection("Cart")
                                        .add({
                                      "Name": data["Name"],
                                      "Image": data["Image"][0],
                                      "price": data["price"],
                                      "productId": data.id,
                                      "userId": uid,
                                    }
                                    );


                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => Carts()),
                                    );
                                  }

                                }

                            )
                          ],
                        ),
                      ),

                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}


