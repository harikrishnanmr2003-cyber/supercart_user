import 'package:final_project/product_payments/detailed_screan.dart';
import 'package:flutter/material.dart';

class Hometheatre extends StatefulWidget {
  const Hometheatre({super.key});

  @override
  State<Hometheatre> createState() => _HometheatreState();
}

class _HometheatreState extends State<Hometheatre> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
          itemCount: 30,
          scrollDirection: Axis.vertical,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(

            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisExtent: 260,
            mainAxisSpacing: 10,


          ),
          itemBuilder: (BuildContext, int index){
            return InkWell(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Details()));
              },
              child: Container(
                height: 200,
                width: 100,
                color: Colors.orangeAccent.shade200,
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        height: 130,
                        width: 250,
                        decoration: BoxDecoration(
                            image: DecorationImage(image: NetworkImage("data:image/jpeg;base64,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"),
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
                              height: 20,
                              width: 100,
                              //color: Colors.orange,
                              child: Text("JBL flip 6",
                                style: TextStyle(
                                    color: Colors.black
                                ),),
                            ),
                            Container(
                              // color: Colors.brown,
                              height: 20,
                              width: 100,
                              child: Center(
                                child: Text("15hr playback",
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
                                    height:20,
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
                                onTap: (){

                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        title: Text("Update Stock"),
                                        content: TextField(

                                          keyboardType: TextInputType.number,
                                          decoration: InputDecoration(
                                            labelText: "Enter Stock",
                                            border: OutlineInputBorder(),
                                          ),
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () {

                                            },
                                            child: Text("Cancel"),
                                          ),
                                          ElevatedButton(
                                            onPressed: () async {

                                            },
                                            child: Text("Update"),
                                          ),
                                        ],
                                      );
                                    },
                                  );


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
                            ),


                            // Row(
                            //   children: [
                            //     IconButton(
                            //       icon: const Icon(Icons.remove),
                            //       onPressed: () {
                            //         if (quantity > 1) {
                            //           setState(() {
                            //             quantity--;
                            //           });
                            //         }
                            //       },
                            //     ),
                            //
                            //     Text(
                            //       quantity.toString(),
                            //       style: const TextStyle(
                            //         fontSize: 18,
                            //         fontWeight: FontWeight.bold,
                            //       ),
                            //     ),
                            //
                            //     IconButton(
                            //       icon: const Icon(Icons.add),
                            //       onPressed: () {
                            //         setState(() {
                            //           quantity++;
                            //         });
                            //       },
                            //     ),
                            //   ],
                            // ),









                          ],
                        ),

                      ),
                    ),




                  ],
                ),

              ),
            );
          }),
    );
  }
}


