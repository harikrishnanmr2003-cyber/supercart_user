import 'package:final_project/Home_pages/oders_page.dart';
import 'package:flutter/material.dart';

class Success extends StatefulWidget {
  const Success({super.key});

  @override
  State<Success> createState() => _SuccessState();
}

class _SuccessState extends State<Success> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Oderss()));
    }
    );

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 200,
          height: 400,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 300,
                height: 100,
                decoration: BoxDecoration(
                  image: DecorationImage(image: NetworkImage("data:image/jpeg;base64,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"),
                  fit: BoxFit.fill)
                ),
              ),
              Container(
                width: 300,
                height: 100,
                child: Text("Oder placed Successfully",
                style: TextStyle(
                  color: Colors.black
                ),),
              )

            ],
          ),

        ),
      ),
    );
  }
}
