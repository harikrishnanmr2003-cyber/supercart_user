import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';



import 'package:flutter/material.dart';

class Details extends StatefulWidget {
  const Details({super.key});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {


  final CollectionReference product = FirebaseFirestore.instance.collection("Products");


  String? SelectedSize ;
  List<String> Size = [

    "S",
    "M",
    "L",
    "Xl",

  ];

  late DateTime orderDate;
  late DateTime expectedDeliveryDate;

  @override
  void initState() {
    super.initState();
    orderDate = DateTime.now();
    expectedDeliveryDate = orderDate.add(const Duration(days: 7));
  }

  int quantity = 1;





  @override
  Widget build(BuildContext context) {




    final args = ModalRoute.of(context)!.settings.arguments as Map;
    List frame = args["Image"];
    var rate = args["price"];
     var content = args["discription"];
     var namee = args["Name"];
    bool hasSize = args["hasSize"] ?? false;
    String productId = args["productId"];


    print("Images received: $frame");
    print("Image count: ${frame.length}");

    int stock = int.parse(args["Stock"].toString());


    //  var stocck = args["Stock"];
    //
    // bool IsOutOfStock = stocck <=0;







    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text("Super Cart",
          style: TextStyle(
              color: Colors.white
          ),),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(onPressed: (){}, icon: Icon(Icons.favorite,
            color: Colors.red,)
            )
          ),
          // Padding(
          //   padding: const EdgeInsets.all(8.0),
          //   child: Icon(Icons.share,
          //   color: Colors.white,),
          // )
        ],


      ),
      body: ListView.builder(
                itemCount:  1,
                itemBuilder: (context,int index){
                  return  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CarouselSlider(

                          items: [

                            Container(
                              width: 400,
                              height: 200,
                              decoration: BoxDecoration(
                                  image: DecorationImage(
                                      image: NetworkImage(
                                       frame[0]

                                      ),
                                      fit: BoxFit.fill
                                  )
                              ),
                            ),
                            Container(
                              width: 400,
                              height: 200,
                              decoration: BoxDecoration(
                                  image: DecorationImage(
                                      image: NetworkImage(
                                          frame[1]

                                      ),
                                      fit: BoxFit.fill
                                  )
                              ),
                            ),
                            Container(
                              width: 400,
                              height: 200,
                              decoration: BoxDecoration(
                                  image: DecorationImage(
                                      image: NetworkImage(
                                          frame[2]

                                      ),
                                      fit: BoxFit.fill
                                  )
                              ),
                            ),

                          ],
                          options: CarouselOptions(
                              height: 200,
                              autoPlay: true,
                              aspectRatio: 16 / 9,
                              enlargeCenterPage: true,
                              initialPage: 1,
                              autoPlayAnimationDuration: Duration(
                                  seconds: 3),
                              viewportFraction: 0.8,
                              autoPlayCurve: Curves.linear,
                              scrollPhysics: NeverScrollableScrollPhysics(),
                              scrollDirection: Axis.horizontal

                          )
                      ),

                      Container(
                        width: 800,
                        height: 50,
                        color: Colors.grey.shade200,

                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(namee,
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 25
                            ),
                          ),
                        ),
                      ),

                      Container(
                        width: 800,
                        height: 40,
                        color: Colors.grey.shade200,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text( content
                            ,
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 15
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: 800,
                        height: 50,
                        color: Colors.grey.shade200,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Container(
                            //   height: 50,
                            //   width: 50,
                            //   child: Icon(Icons.currency_rupee,
                            //     color: Colors.black,
                            //     size: 20,),
                            // ),
                            Container(
                                height: 50,
                                width: 180,

                                // color: Colors.blue,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text("Rs : $rate",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 20
                                    ),),
                                )
                            ),
                          ],
                        ),
                      ),
                      // Container(
                      //   height: 60,
                      //   width: 300,
                      //   color: Colors.white,
                      //   child:Center(
                      //     child: Text(IsOutOfStock?"Out of Stock":"Is in stock",
                      //     style: TextStyle(
                      //       color: IsOutOfStock?Colors.red:Colors.green
                      //     ),
                      //     ),
                      //   ),
                      //
                      // ),

                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () {
                              if (quantity > 1) {
                                setState(() {
                                  quantity--;
                                });
                              }
                            },
                          ),

                          Text(
                            quantity.toString(),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () {
                              setState(() {
                                quantity++;
                              });
                            },
                          ),
                        ],
                      ),



                      if (hasSize)
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: 200,
                            height: 50,
                            child: DropdownButtonFormField<String>(
                              decoration: const InputDecoration(
                                labelText: "Select Size",
                                border: OutlineInputBorder(),
                              ),
                              value: SelectedSize,
                              items: Size.map((e) {
                                return DropdownMenuItem(
                                  value: e,
                                  child: Text(e),
                                );
                              }).toList(),
                              onChanged: (value) {
                                setState(() {
                                  SelectedSize = value!;
                                });
                              },
                            ),
                          ),
                        ),

                      if (stock > 0 && stock < 15)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Text(
                            "⚠ Only few stocks left!",
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      if (stock == 0)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Text(
                            "❌ Out of Stock",
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),




                      Card(
                        elevation: 15,
                        shadowColor: Colors.black,
                        child: Container(                                                                       // Delivery date
                          width: 400,
                          height: 40,
                          child: Center(
                            child: Text("Your expected delivery on $expectedDeliveryDate",
                            style: TextStyle(
                              color: Colors.green
                            ),),
                          ),
                        ),
                      ),

                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.start,
                      //   crossAxisAlignment: CrossAxisAlignment.start,
                      //   children: [
                      //     Container(
                      //       height: 150,
                      //       width: 110,
                      //       color: Colors.grey.shade200,
                      //       child: Column(
                      //         mainAxisAlignment: MainAxisAlignment.start,
                      //         crossAxisAlignment: CrossAxisAlignment.start,
                      //         children: [
                      //         Center(
                      //             child: Padding(
                      //               padding: const EdgeInsets.all(8.0),
                      //               child: Center(
                      //                 child: Icon(
                      //                   Icons.access_time_sharp,color: Colors.black,),
                      //               ),
                      //             )),
                      //           Center(
                      //             child: Container(
                      //               height: 60,
                      //               width: 80,
                      //               //color: Colors.yellow,
                      //               child: Center(
                      //                 child: Padding(
                      //                   padding: const EdgeInsets.all(8.0),
                      //                   child: Text("Superfast\n"
                      //                       "Delivery",
                      //                   style: TextStyle(
                      //                     color: Colors.black
                      //                   ),),
                      //                 ),
                      //               ),
                      //             ),
                      //           )
                      //         ],
                      //       ),
                      //     ),
                      //     Container(
                      //       height: 150,
                      //       width: 110,
                      //      color: Colors.grey.shade200,
                      //       child: Column(
                      //         mainAxisAlignment: MainAxisAlignment.start,
                      //         crossAxisAlignment: CrossAxisAlignment.start,
                      //         children: [
                      //           Center(
                      //               child: Padding(
                      //                 padding: const EdgeInsets.all(8.0),
                      //                 child: Center(
                      //                   child: Icon(
                      //                     Icons.currency_rupee,color: Colors.black,),
                      //                 ),
                      //               )),
                      //           Center(
                      //             child: Container(
                      //               height: 60,
                      //               width: 80,
                      //               //color: Colors.yellow,
                      //               child: Center(
                      //                 child: Padding(
                      //                   padding: const EdgeInsets.all(8.0),
                      //                   child: Text("Cash On\n"
                      //                       "Delivery",
                      //                     style: TextStyle(
                      //                         color: Colors.black
                      //                     ),),
                      //                 ),
                      //               ),
                      //             ),
                      //           )
                      //         ],
                      //       ),
                      //     ),
                      //
                      //     Container(
                      //       height: 150,
                      //       width: 110,
                      //       color: Colors.grey.shade200,
                      //       child: Column(
                      //         mainAxisAlignment: MainAxisAlignment.start,
                      //         crossAxisAlignment: CrossAxisAlignment.start,
                      //         children: [
                      //           Center(
                      //               child: Padding(
                      //                 padding: const EdgeInsets.all(8.0),
                      //                 child: Center(
                      //                   child: Icon(
                      //                     Icons.lock,color: Colors.black,),
                      //                 ),
                      //               )),
                      //           Center(
                      //             child: Container(
                      //               height: 70,
                      //               width: 90,
                      //               //color: Colors.yellow,
                      //               child: Center(
                      //                 child: Padding(
                      //                   padding: const EdgeInsets.all(8.0),
                      //                   child: Text("SuperCart\n"
                      //                       "Assurence",
                      //                     style: TextStyle(
                      //                         color: Colors.black
                      //                     ),),
                      //                 ),
                      //               ),
                      //             ),
                      //           )
                      //         ],
                      //       ),
                      //     )
                      //   ],
                      // ),




                      Container(
                        width: 100,
                        height: 40,
                        //color: Colors.indigo,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("Reviews",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold
                            ),),
                        ),
                      ),
                      SizedBox(
                        height: 100,
                        child: ListTile(
                          leading: Icon(Icons.person),
                          title: Text("Name"),
                          subtitle: Text("review"),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 50,
                              width: 200,
                              child: MaterialButton(
                                color: Colors.yellow,
                                  child: Text("Add to Cart",style: TextStyle(
                                    color: Colors.black
                                  ),),


                                  onPressed: (){
                                  // Navigator.pushNamed(context, "cart",
                                  // arguments: {
                                  //   "Image" : args["Image"],
                                  //   "Name" : args["Name"],
                                  //   "price" : args["price"],
                                  //   "discription" : args["discription"],
                                  //   "count" : args["count"],
                                  //   "id" : args["id"]
                                  //
                                  // }
                                  //
                                  // );


                                  }),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 50,
                              width: 100,
                              child: MaterialButton(
                                color: Colors.yellow,
                                onPressed: (hasSize && SelectedSize == null)
                                    ? null
                                    : () {
                                  Navigator.pushNamed(
                                    context,
                                    "buy",
                                    arguments: {
                                      "productId": productId,
                                      "Name": namee,
                                      "Image": frame,
                                      "price": int.parse(rate.toString()), // ✅ FIX
                                      "expectedDeliveryDate": expectedDeliveryDate,
                                      "quantity": quantity,
                                      "size": SelectedSize,
                                    },
                                  );
                                },
                                child: const Text("Buy Now"),
                              ),
                            ),

                          )
                        ],
                      )




                    ],
                  );



                }

            )


    );
  }
}


