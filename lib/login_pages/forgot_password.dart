import 'package:final_project/main.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Forgott extends StatefulWidget {
  const Forgott({super.key});

  @override
  State<Forgott> createState() => _ForgottState();
}

class _ForgottState extends State<Forgott> {

  TextEditingController num = TextEditingController();


  Future reset(context)async{
    try{
      final email = num.text;
      if(email.contains("@")){
        await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                backgroundColor: Colors.green,
                content: Text("otp has been sent to your e mail")
        )
        );
        Navigator.push(context, MaterialPageRoute(builder: (context)=>MyApp()));
      }
    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
              content: Text("invalid$e")
      )
      );
    }
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(
        child: Container(
          height: 700,
          width: 400,
          color: Colors.grey.shade200,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(Icons.key,
                    color: Colors.blueAccent.shade700,
                  ),
                ),
              ),
              Center(
                child: Container(
                  child: Text("reset password",
                    style: TextStyle(
                        color: Colors.blueAccent.shade700
                    ),),
                ),
              ),
             SizedBox(
               height: 50,
             ),

             Row(
               mainAxisAlignment: MainAxisAlignment.start,
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [

                 Center(
                   child: Padding(
                     padding: const EdgeInsets.all(8.0),
                     child: Container(
                       width: 50,
                       height: 50,
                       child: Icon(Icons.dialpad,
                       color: Colors.black,),
                     ),
                   ),
                 ),

                 Center(
                   child: Padding(
                     padding: const EdgeInsets.all(8.0),
                     child: Card(
                       elevation: 10,
                       shadowColor: Colors.black,
                       child: Container(
                           width: 300,
                           height: 50,
                           color: Colors.grey.shade200,
                           child: TextField(
                             controller: num,
                             decoration: InputDecoration(
                                 hintText: "enter your phone number"
                             ),
                           )
                       ),
                     ),
                   ),
                 ),
               ],
             ),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.start,
              //   crossAxisAlignment: CrossAxisAlignment.start,
              //   children: [
              //
              //     Center(
              //       child: Padding(
              //         padding: const EdgeInsets.all(8.0),
              //         child: Container(
              //           height: 50,
              //           width: 50,
              //           child: Icon(Icons.lock,
              //           color: Colors.black,),
              //         ),
              //       ),
              //     ),
              //
              //     Center(
              //       child: Padding(
              //         padding: const EdgeInsets.all(8.0),
              //         child: Container(
              //             width: 200,
              //             height: 50,
              //             color: Colors.white,
              //             child: TextField(
              //               controller: num,
              //               decoration: InputDecoration(
              //                   hintText: "enter otp"
              //               ),
              //             )
              //         ),
              //       ),
              //     ),
              //   ],
              // ),
              Center(
                child: MaterialButton(
                    child: Text("Get Otp"),
                    color: Colors.blue.shade200,
                    onPressed: (){
                      setState(() {
                        reset(context);
                      });

                }),
              )


            ],
          ),
        ),
      )
    );
  }
}
