import 'package:final_project/Home_pages/oders_page.dart';
import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';


class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String? payment; // Using `String?` for nullable type

  String Quantityn ='1';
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
      "key":'rzp_test_i8E92v8glQDYCV',
      'amount':100*price,
      'name':'WeCode PVT.Ltd',
      'description':'Wecode PVT.Ltd',
      'prefill':{
        'contact':"7994376029",
        'email':'harikrishnanmr2003@gmail.com',
      }
    };
    try{
      razorpay.open(options);
    }catch (e){
      print(e.toString());
    }
  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text('Payment'),
        ),
        body: Column(
          children: [
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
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
                  value: 'Cash on delivery',
                  groupValue: payment,
                  onChanged: (value) {
                    setState(() {
                      payment = value;
                    });
                    Navigator.push(context,MaterialPageRoute(builder: (context)=>Oderss()));
                  },
                  title: Row(
                    children: [

                      SizedBox(width: 5,),
                      Text('Cash on delivery'),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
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
                  value: 'RazorPay',
                  groupValue: payment,
                  onChanged: (value) {
                    setState(() {
                      payment = value;
                    });
                  },
                  title: Row(
                    children: [

                      SizedBox(width: 5,),
                      Text('RazorPay'),
                    ],
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}