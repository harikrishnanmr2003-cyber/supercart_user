import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/oder_success.dart';
import 'package:final_project/product_payments/edit_address.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';







class Customed extends StatefulWidget {
  const Customed({super.key});

  @override
  State<Customed> createState() => _CustomedState();
}

final CollectionReference adres = FirebaseFirestore.instance.collection("Address");
final CollectionReference oder = FirebaseFirestore.instance.collection("Oders");

class _CustomedState extends State<Customed> {






  bool go = true;
  bool we = false;

  String Quantity='1';
  String ? Payment;
  String ? PaymentMethods;
  late Razorpay razorpay;

  @override
  void initState() {
    super.initState();
    razorpay = Razorpay();





  }

  void checkOut(int price)async{
    var options = {
      "key":'rzp_test_Rxlc2pOlrNaN24',
      'amount':100*price,
      'name':'ForHer PVT.Ltd',
      'description':'ForHer PVT.Ltd',
      'prefill':{
        'contact':"7994376029",
        'email':'harikrishnanmr2003@gmil.com',
      }
    };
    try{
      razorpay.open(options);
    }catch (e){
      print(e.toString());
    }
  }

  String? payment; // Using `String?` for nullable type

  String? selectedAddressId;
  String?  unselectedAddressId;

  int productPrice = 0;   // base price
  int codCharge = 30;


  String selectedPayment = ""; // "COD"







  @override

  Widget build(BuildContext context) {

    // String? payment; // Using `String?` for nullable type
    //
   // String? selectedAddressId;




    final fund = ModalRoute.of(context)!.settings.arguments as Map;



    var img = fund["Image"];
    var nme = fund["Name"];
    int rte = fund["price"] ?? 0;

    int quantity = fund["quantity"] ?? 1;
    int productPrice = int.parse(fund["price"].toString());

    DateTime expectedDeliveryDate = fund["expectedDeliveryDate"];
    String productId = fund["productId"];


    int unitPrice = int.parse(
        rte.toString().replaceAll(RegExp(r'[^0-9]'), '')
    );



    int totalPrice = productPrice * quantity;
    int finalprice = totalPrice;

    return SafeArea(
      child: Scaffold(
        //backgroundColor: Colors.grey.shade100,
        appBar: AppBar(
          backgroundColor: Colors.indigo.shade400,
          title: Text("Customer Details",
          style: TextStyle(
            color: Colors.white
          ),),
        ),
        body: StreamBuilder(
          stream:  adres.snapshots(),
          builder: (context, snapshot) {
            if(snapshot.hasData) {
              // final addresses = snapshot.data!.docs;

              return ListView.builder(
                  itemCount: 1,
                  itemBuilder: (context, int index) {
                    final snap = snapshot.data!.docs[index];
                return SizedBox(
                  height: 600,
                  child: ListView(
                      scrollDirection: Axis.vertical,
                      children: [

                        Container(
                          height: 35,
                          width: 100,

                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text("Address",
                              style: TextStyle(
                                  color: Colors.black
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                      SizedBox(
                        height: 100,
                        child: ListView.builder(
                            itemCount: snapshot.data!.docs.length,
                            scrollDirection: Axis.vertical,
                            itemBuilder: (context,int index){
                          return  Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey,
                                  blurRadius: 1.8,
                                  spreadRadius: 1.5,
                                  blurStyle: BlurStyle.normal,
                                )
                              ],
                            ),
                            child: RadioListTile<String>(
                              value: snap.id,
                              groupValue: selectedAddressId,
                              onChanged: (value) {
                                setState(() {
                                  selectedAddressId = value;
                                });
                              },
                              title: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(snap['House Name'] ?? ''),
                                  Text(snap['city'] ?? ''),
                                  Text(snap['Disctrict'] ?? ''),
                                  Text(snap['state'] ?? ''),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: MaterialButton(
                                  color: Colors.blue.shade200,
                                  child: Text("Add", style: TextStyle(
                                      color: Colors.black
                                  ),),
                                  onPressed: () {
                                     Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => Address()),
                                    );
                                    setState(() {});
                                  }
                                  ),
                            )
                          ],
                        ),


                        Container(
                          height: 450,
                          width: 600,
                          color: Colors.grey.shade200,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  width: 150,
                                  height: 40,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("product details", style: TextStyle(
                                        color: Colors.black
                                    ),),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  width: 300,
                                  height: 230,
                                   //color: Colors.blueGrey,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      Container(
                                        width: 100,
                                        height: 80,
                                      //   color: Colors.red,
                                         decoration: BoxDecoration(
                                        image: DecorationImage(image: NetworkImage(img[0].toString()))
                                         ),
                                      ),

                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                          child: Text(nme),
                                      ),
                                      Text("Price per item : Rs $unitPrice"),
                                      Text("Quantity : $quantity"),
                                      Text("Total Amount : Rs $totalPrice"),

                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text("Expected Delivery date : $expectedDeliveryDate",
                                        style: TextStyle(
                                          color: Colors.green
                                        ),),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  width: 150,
                                  height: 40,
                                  child: Text("Payment Methods",
                                    style: TextStyle(
                                      color: Colors.black,

                                    ),),
                                ),
                              ),

                                 Padding(
                                   padding: const EdgeInsets.all(8.0),
                                   child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Container(
                                          height: 40,
                                          width: 150,
                                          child: MaterialButton(
                                              color: Colors.blue.shade200,
                                              child: Center(
                                                child: Text("cash on delivery",
                                                  style: TextStyle(
                                                      color: Colors.black
                                                  ),),
                                              ),
                                              onPressed: () {

                                                setState(() {
                                                  selectedPayment = "Cash on delivery";
                                                  finalprice = totalPrice + codCharge;
                                                });


                                              }),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Container(
                                          height: 40,
                                          width: 120,
                                          child: MaterialButton(
                                              color: Colors.blue.shade200,
                                              child: Text("Razorpay",
                                                style: TextStyle(
                                                    color: Colors.black
                                                ),),
                                              onPressed: () {
                                                setState(() {
                                                  checkOut(productPrice);

                                                });
                                                FirebaseFirestore.instance.collection("Oders").add({

                                                });

                                              }),
                                        ),
                                      )
                                    ],
                                                                 ),
                                 ),



                            ],
                          ),

                        ),

                        Container(
                          width: 50,
                          height: 50,
                          child: MaterialButton(
                              color: Colors.blue.shade200,
                              child: Text("Place Oder", style: TextStyle(
                                color: Colors.black,

                              ),),
                              onPressed: () async {
                                if (selectedAddressId == null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("Select address")),
                                  );
                                  return;
                                }

                                if (selectedPayment.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("Select payment method")),
                                  );
                                  return;
                                }

                                final uid = FirebaseAuth.instance.currentUser!.uid;

                                //  Get selected address
                                final addressDoc = await FirebaseFirestore.instance
                                    .collection("Address")
                                    .doc(selectedAddressId)
                                    .get();

                                // 🔹 Product reference
                                final productRef =
                                FirebaseFirestore.instance.collection("Products").doc(productId);

                                final productSnap = await productRef.get();

                                int currentStock = int.parse(productSnap["Stock"].toString());

                                //  OUT OF STOCK
                                if (currentStock == 0) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("Product is out of stock")),
                                  );
                                  return;
                                }

                                //  NOT ENOUGH STOCK
                                if (currentStock < quantity) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text("Only $currentStock items left")),
                                  );
                                  return;
                                }

                                // 🔹 SAVE ORDER
                                await FirebaseFirestore.instance.collection("Oders").add({
                                  "uid": uid,
                                  "Name": nme,
                                  "price": totalPrice,
                                  "quantity": quantity,
                                  "totalAmount": finalprice,
                                  "paymentMethod": selectedPayment,
                                  "orderDate": Timestamp.now(),
                                  "expectedDelivery": expectedDeliveryDate,
                                  "address": addressDoc.data(),
                                  "status": "Placed",
                                  "Image": img,
                                  "productId": productId,
                                });

                                // 🔹 REDUCE STOCK
                                int newStock = currentStock - quantity;

                                await productRef.update({
                                  "Stock": newStock.toString(),
                                });

                                // 🔹 SUCCESS
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (_) => Success()),
                                );
                              }



                          ),
                        )


                      ]
                  ),
                );
              });
            } return CircularProgressIndicator();
          }
        ),

      ),
    );
  }
}

