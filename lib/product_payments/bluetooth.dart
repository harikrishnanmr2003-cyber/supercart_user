import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';

class Blue extends StatefulWidget {
  const Blue({super.key});

  @override
  State<Blue> createState() => _BlueState();
}

class _BlueState extends State<Blue> {

  final CollectionReference product = FirebaseFirestore.instance.collection("Products");

  TextEditingController nme = TextEditingController();
  TextEditingController rate = TextEditingController();
  TextEditingController img = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text("speakers",
        style: TextStyle(
          color: Colors.white
        ),),
      ),
      backgroundColor: Colors.grey.shade200,
      body: StreamBuilder(
        stream: product.snapshots(),
        builder: (context, snapshot) {
          if(snapshot.hasData) {
            return GridView.builder(
                itemCount: snapshot.data!.docs.length,
                scrollDirection: Axis.vertical,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 10,
                  mainAxisExtent: 290,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (BuildContext context, int index) {
                  final snap = snapshot.data!.docs[index];
                  return InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, "items",
                       arguments: {
                         "Image" : snap["Image"][index],
                        "Name" : snap["Name"],
                         "price" : snap["price"],
                        "discription" : snap["discription"],
                         "Size" : snap["Size"],
                      //   "Stock" : snap["Stock"],
                        "catogary" : snap["catogary"],
                         "id" : snap.id,
                      // "count" : snap["count"]
                      }
                      );

                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 500,
                        width: 400,
                        color: Colors.grey.shade200,
                        child: Stack(
                          children: [
                            Align(
                              alignment: Alignment.topCenter,
                              child: Container(
                                height: 200,
                                width: 450,
                                decoration: BoxDecoration(
                                    image: DecorationImage(image: NetworkImage(snap["Image"][0].toString()),
                                        fit: BoxFit.fill)
                                ),
                              ),
                            ),
                            Positioned(
                                top: 10,
                                right: 10,

                                child: Icon(Icons.favorite,
                                  color: Colors.blue,)
                            ),
                            Align(
                              alignment: Alignment.bottomCenter,
                              child: Container(
                                height: 130,
                                width: 250,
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
                                        padding: const EdgeInsets.all(8.0),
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
                                        mainAxisAlignment: MainAxisAlignment
                                            .start,
                                        crossAxisAlignment: CrossAxisAlignment
                                            .start,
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

                                        },
                                        child: Container(
                                          color: Colors.yellow,
                                          height: 30,
                                          width: 150,
                                          child: Center(
                                            child: Text("Add To Cart",
                                              style: TextStyle(
                                                  color: Colors.black
                                              ),),
                                          ),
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
          } return CircularProgressIndicator();
        }
      ),
    );
  }
}
