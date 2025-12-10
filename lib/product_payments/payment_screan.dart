
import 'package:final_project/final_paycredit.dart';
import 'package:flutter/material.dart';

class Paymentt extends StatefulWidget {
  const Paymentt({super.key});

  @override
  State<Paymentt> createState() => _PaymenttState();
}

class _PaymenttState extends State<Paymentt> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text("Payment",
        style: TextStyle(
          color: Colors.white,

        ),
        )
      ),
      body: ListView(
        scrollDirection: Axis.vertical,
        children: [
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
            height: 534,
            width: 600,

            child:  Column(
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
                      child: Text("JBL Flip6"),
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
                      child: Text("quantity = 1 NOS"),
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
                      child: Text("DeliverY ON DEC - 3"),
                    ),
                  ),
                ),


                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    // color: Colors.grey,
                      height: 350,
                      width: 600,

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
                                    child: Text("8000/- ",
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
                                  width: 160,
                                  height: 35,
                                  // color: Colors.red,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("delivery charge ",
                                      style: TextStyle(
                                          color: Colors.black
                                      ),),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  width: 160,
                                  height: 35,
                                  //  color: Colors.red,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("20/- ",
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
                                    child: Text("160",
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
                                    child: Text("total",
                                      style: TextStyle(
                                          color: Colors.black
                                      ),),
                                  ),
                                ),
                              )
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              width: 110,
                              height: 35,

                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text("product price :-",
                                  style: TextStyle(
                                      color: Colors.black
                                  ),),
                              ),
                            ),
                          ),

                        ],
                      )
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 50,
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
                  height: 60,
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
                  height: 60,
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
              )
            ],
          )








        ],
      ),
    );
  }
}
