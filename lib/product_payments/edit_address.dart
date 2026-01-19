import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/product_payments/customer_detail.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Address extends StatefulWidget {
  const Address({super.key});

  @override
  State<Address> createState() => _AddressState();
}

class _AddressState extends State<Address> {

  final CollectionReference adres = FirebaseFirestore.instance.collection("Address");

  TextEditingController housenaam = TextEditingController();
  TextEditingController citi = TextEditingController();
  TextEditingController dist = TextEditingController();
  TextEditingController stte = TextEditingController();

  Future<void> Addadres() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final data = {
      "uid": uid,
      "House Name": housenaam.text.trim(),
      "city": citi.text.trim(),
      "Disctrict": dist.text.trim(),
      "state": stte.text.trim(),

    };

    await adres.add(data);
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("add new address",style: TextStyle(
            color: Colors.white
          ),),
        ),
      ),
      body: Container(
        width: 900,
        height: 900,

        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 60,
                    width: 100,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text("house  Address",style: TextStyle(
                        color: Colors.black
                      ),),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 60,
                    width: 650,
                    color: Colors.grey.shade200,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextField(
                        controller: housenaam,

                      )
                    ),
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
                    height: 50,
                    width: 100,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text("City",style: TextStyle(
                          color: Colors.black
                      ),),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 50,
                    width: 650,

                    color: Colors.grey.shade200,
                    child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextField(
                          controller: citi,

                        )
                    ),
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
                    height: 50,
                    width: 100,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text("Disstrict",style: TextStyle(
                          color: Colors.black
                      ),),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 50,
                    width: 650,
                    color: Colors.grey.shade200,
                    child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextField(
                          controller: dist,

                        )
                    ),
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
                    height: 50,
                    width: 100,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text("State",style: TextStyle(
                          color: Colors.black
                      ),),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 50,
                    width: 650,
                    color: Colors.grey.shade200,
                    child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextField(
                          controller: stte,

                        )
                    ),
                  ),
                ),

              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                MaterialButton(
                  color: Colors.blue.shade200,
                    child: Text("Add",
                    style: TextStyle(
                      color: Colors.black
                    ),),
                    onPressed: () async {
                      await Addadres();

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Customed()),
                      );
                    }

                ),
              ],
            )


          ],
        ),
      ),
    );
  }
}
