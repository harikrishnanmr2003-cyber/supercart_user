
import 'package:flutter/material.dart';

class Credit extends StatefulWidget {
  const Credit({super.key});

  @override
  State<Credit> createState() => _CreditState();
}

class _CreditState extends State<Credit> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text("Payment",
          style: TextStyle(
              color: Colors.white
          ),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: 500,
                width: 450,
                color: Colors.orange.shade100,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        height: 50,
                        width: 300,

                        child: Center(
                          child: Text("Credit Card",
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
                            height: 40,
                            width: 200,

                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("Name of the card holder",
                                style: TextStyle(
                                    color: Colors.black
                                ),),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                              height: 40,
                              width: 200,

                              child: TextField(

                              )
                          ),
                        ),

                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 40,
                            width: 200,

                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("Enter card number",
                                style: TextStyle(
                                    color: Colors.black
                                ),),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                              height: 40,
                              width: 200,

                              child: TextField(

                              )
                          ),
                        ),

                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 40,
                            width: 200,

                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("Re- enter card number",
                                style: TextStyle(
                                    color: Colors.black
                                ),),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                              height: 40,
                              width: 200,

                              child: TextField(

                              )
                          ),
                        ),

                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 40,
                            width: 200,

                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("expiry",
                                style: TextStyle(
                                    color: Colors.black
                                ),),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                              height: 40,
                              width: 200,
                              child: TextField(

                              )
                          ),
                        ),

                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 40,
                            width: 200,

                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("CVV No",
                                style: TextStyle(
                                    color: Colors.black
                                ),),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                              height: 40,
                              width: 200,

                              child: TextField(

                              )
                          ),
                        ),

                      ],
                    ),
                    MaterialButton(
                      color: Colors.blue.shade100,
                        child: Text("SUBMIT"),
                        onPressed: (){



                        })

                  ],


                ),
              ),
            )

          ],
        ),
      ),
    );
  }
}
