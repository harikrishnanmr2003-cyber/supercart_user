import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';

class Details extends StatefulWidget {
  const Details({super.key});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {

  final CollectionReference product = FirebaseFirestore.instance.collection("Products");





  // List clr = [
  //   "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQai6ZYDLX5IGUDYzoUc0_NEP18XD20mjIdQw&s",
  //   "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ60AGv1aOdRw7t-HOVDYjdLxzsHnKU0ddrMA&s",
  //   "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQqjYVkP0Qr9yf7oKtM8ymcU-8-Vc_kg51A4Q&s",
  //   "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3QgSHjbp7qGaOQxsBE32HPp1MQjhwW6qzxw&s"
  //
  // ];

  String? SelectedSize ;
  List<String> Size = [

    "S",
    "M",
    "L",
    "Xl",

  ];


  @override
  Widget build(BuildContext context) {

    final args = ModalRoute.of(context)!.settings.arguments as Map;
     var frame =   args["Image"];
     var rate = args["price"];
     var content = args["discription"];
     var namee = args["Name"];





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
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.share,
            color: Colors.white,),
          )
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
                                       frame[index]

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
                                  child: Text(rate,
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 20
                                    ),),
                                )
                            ),


                          ],
                        ),
                      ),
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.start,
                      //   crossAxisAlignment: CrossAxisAlignment.start,
                      //   children: [
                      //     Padding(
                      //       padding: const EdgeInsets.all(8.0),
                      //       child: Icon(Icons.add,
                      //       color: Colors.black,),
                      //     ),
                      //     Container(
                      //       height: 50,
                      //       width: 50,
                      //       child: Text("count"),
                      //     ),
                      //     Icon(Icons.minimize,
                      //     color: Colors.black,
                      //     )
                      //
                      //
                      //   ],
                      // ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                            width: 200,
                            height: 100,
                            child:DropdownButtonFormField<String>(
                              decoration: InputDecoration(
                                labelText: "Select Shoe Size",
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

                            )
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 150,
                            width: 110,
                            color: Colors.grey.shade200,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                              Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Center(
                                      child: Icon(
                                        Icons.access_time_sharp,color: Colors.black,),
                                    ),
                                  )),
                                Center(
                                  child: Container(
                                    height: 60,
                                    width: 80,
                                    //color: Colors.yellow,
                                    child: Center(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text("Superfast\n"
                                            "Delivery",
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
                          Container(
                            height: 150,
                            width: 110,
                           color: Colors.grey.shade200,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Center(
                                        child: Icon(
                                          Icons.currency_rupee,color: Colors.black,),
                                      ),
                                    )),
                                Center(
                                  child: Container(
                                    height: 60,
                                    width: 80,
                                    //color: Colors.yellow,
                                    child: Center(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text("Cash On\n"
                                            "Delivery",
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
                          Container(
                            height: 150,
                            width: 110,
                            color: Colors.grey.shade200,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Center(
                                        child: Icon(
                                          Icons.lock,color: Colors.black,),
                                      ),
                                    )),
                                Center(
                                  child: Container(
                                    height: 70,
                                    width: 90,
                                    //color: Colors.yellow,
                                    child: Center(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text("SuperCart\n"
                                            "Assurence",
                                          style: TextStyle(
                                              color: Colors.black
                                          ),),
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 20,
                          width: 250,
                          //color: Colors.green,
                          child: Text("Louder and powerful sound",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold
                            ),

                          ),

                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 20,
                          width: 150,
                          // color: Colors.green,
                          child: Text("IPX7 waterproof and dustProof",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold
                            ),

                          ),

                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 20,
                          width: 150,
                          //color: Colors.green,
                          child: Text("Light weight",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold
                            ),

                          ),

                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 20,
                          width: 150,
                          // color: Colors.green,
                          child: Text("stireo type",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold
                            ),

                          ),

                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 20,
                          width: 150,
                          // color: Colors.green,
                          child: Text("360 digree surround",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold
                            ),

                          ),

                        ),
                      ),
                      Container(
                        width: 100,
                        height: 30,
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
                              width: 200,
                              child: MaterialButton(
                                  color: Colors.yellow,
                                  child: Text("Buy Now",style: TextStyle(
                                      color: Colors.black
                                  ),),


                                  onPressed: (){
                                    Navigator.pushNamed(context, "buy",

                                    arguments: {

                                    namee : args["Name"],
                                    frame : args["Image"],
                                      rate : args["price"],
                                      "id" : args["id"]

                                    }
                                    );


                                  }),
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


