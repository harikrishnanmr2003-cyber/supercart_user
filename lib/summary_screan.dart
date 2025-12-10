
import 'package:flutter/material.dart';

class Summarise extends StatefulWidget {
  const Summarise({super.key});

  @override
  State<Summarise> createState() => _SummariseState();
}

class _SummariseState extends State<Summarise> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text("Summary",
        style: TextStyle(
          color: Colors.white
        ),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          scrollDirection: Axis.vertical,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(

                height: 50,
                width: 200,

                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("Customer details",
                    style: TextStyle(
                        color: Colors.black
                    ),),
                ),
              ),
            ),

            Container(
              width: 600,
              height: 350,
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Container(
                    width: 80,
                    height: 35,

                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text("John Luther"),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          width: 200,
                          height: 35,
                          color: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text("1234567890"),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          width: 200,
                          height: 35,
                          color: Colors.white,
                          child:Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text("0987654321"),
                          ),
                        ),
                      )
                    ],
                  ),
                  Container(
                    width: 200,
                    height: 35,
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text("John Luther123@gmail.com"),
                    ),
                  ),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.start,
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     Padding(
                       padding: const EdgeInsets.all(8.0),
                       child: Container(
                         width: 80,
                         height: 35,

                         child: Padding(
                           padding: const EdgeInsets.all(8.0),
                           child: Text("kerala"),
                         ),
                       ),
                     ),
                     Padding(
                       padding: const EdgeInsets.all(8.0),
                       child: Container(
                         width: 90,
                         height: 35,
                         color: Colors.white,
                         child: Padding(
                           padding: const EdgeInsets.all(8.0),
                           child: Text("Ernakulam"),
                         ),
                       ),
                     )
                   ],
                 ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          width: 80,
                          height: 35,
                          color: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text("kochi"),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          width: 200,
                          height: 35,
                          color: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text("682005"),
                          ),
                        ),
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      color: Colors.white,
                      height: 35,
                      width: 250,

                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Abc(H),panayapilly,fort kochi",
                          style: TextStyle(
                              color: Colors.black
                          ),),
                      ),
                    ),
                  ),



                ],
              ),
            ),
            Container(
              height: 40,
              width: 200,

              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("product details",
                  style: TextStyle(
                      color: Colors.black
                  ),),
              ),
            ),
            Container(
              width: 680,
              height: 580,

              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: 200,
                      height: 40,
                     // color: Colors.grey,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("name"),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: 200,
                      height: 40,
                     // color: Colors.grey,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("quantity"),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: 200,
                      height: 40,
                     // color: Colors.grey,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Delivered by"),
                      ),
                    ),
                  ),


                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                     // color: Colors.grey,
                      height: 350,
                      width: 350,

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              width: 200,
                              height: 35,
                             // color: Colors.red,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text("price details",
                                style: TextStyle(
                                  color: Colors.black
                                ),),
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  width: 110,
                                  height: 35,
                                 // color: Colors.red,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("product price :-",
                                      style: TextStyle(
                                          color: Colors.black
                                      ),),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  width: 110,
                                  height: 35,
                                //  color: Colors.red,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("7999 ",
                                      style: TextStyle(
                                          color: Colors.black
                                      ),),
                                  ),
                                ),
                              )
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  width: 110,
                                  height: 35,
                                 // color: Colors.red,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("delivery charge",
                                      style: TextStyle(
                                          color: Colors.black
                                      ),),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  width: 110,
                                  height: 35,
                                //  color: Colors.red,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("10/- ",
                                      style: TextStyle(
                                          color: Colors.black
                                      ),),
                                  ),
                                ),
                              )
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  width: 110,
                                  height: 35,
                                 // color: Colors.red,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("GST 2%",
                                      style: TextStyle(
                                          color: Colors.black
                                      ),),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  width: 110,
                                  height: 35,
                                 // color: Colors.red,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("gst ",
                                      style: TextStyle(
                                          color: Colors.black
                                      ),),
                                  ),
                                ),
                              )
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  width: 110,
                                  height: 35,
                                 // color: Colors.red,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("Total Amount",
                                      style: TextStyle(
                                          color: Colors.black
                                      ),),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  width: 110,
                                  height: 35,
                                 // color: Colors.red,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("8110/-",
                                      style: TextStyle(
                                          color: Colors.black
                                      ),),
                                  ),
                                ),
                              )
                            ],
                          ),
                          Container(
                            height: 35,
                            width: 200,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("Payment Methords",
                                style: TextStyle(
                                    color: Colors.black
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
                                  child:MaterialButton(
                                      color: Colors.blue.shade200,
                                      child: Text("cash on delivery",
                                        style: TextStyle(
                                            color: Colors.black
                                        ),),
                                      onPressed: (){

                                      }),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  height: 40,
                                  width: 120,
                                  child:MaterialButton(
                                      color: Colors.blue.shade200,
                                      child: Text("Raser pay",
                                        style: TextStyle(
                                            color: Colors.black
                                        ),),
                                      onPressed: (){

                                      }),
                                ),
                              )
                            ],
                          )


                        ],
                      )
                    ),
                  ),





                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
