import 'package:final_project/home_page.dart';
import 'package:final_project/main.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Signn extends StatefulWidget {
  const Signn({super.key});

  @override
  State<Signn> createState() => _SignnState();
}
TextEditingController user =  TextEditingController();
TextEditingController code = TextEditingController();

class _SignnState extends State<Signn> {
  Future signup()async{
    try{
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: user.text,
          password: code.text
      );
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.green,
              content: Text("signup successful")
          )
      );
    } catch(e)
    {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              backgroundColor: Colors.red,
              content: Text("signup failed")
          ),
      );
    }
  }

  Future googlesign()async{
    try{
      final google = GoogleSignIn();
      final user = await google.signIn().catchError((onError){});

      if(user == null) return ;
      final auth =await user.authentication;
      final credential =  GoogleAuthProvider.credential(
          idToken:auth.idToken ,
          accessToken: auth.accessToken
      );
      await FirebaseAuth.instance.signInWithCredential(credential);
      Navigator.push(context, MaterialPageRoute(builder: (context)=>Hom()));
    }catch (e){
      print(e);
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 300,
          height: 500,
          color: Colors.grey.shade400,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CircleAvatar(
                  backgroundImage: NetworkImage("data:image/png;base64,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"),


                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 50,
                    width: 100,
                    child: Center(
                      child: Text("SIGN UP",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blueAccent.shade700
                        ),),
                    ),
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
                      height: 50,
                      width: 50,
                      child: Center(
                        child: Icon(Icons.person,
                          color: Colors.blueAccent.shade700),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      //color: Colors.blueGrey.shade800,
                      width: 200,

                      decoration: BoxDecoration(
                          color: Colors.blueGrey.shade200,
                          borderRadius: BorderRadius.only(topRight: Radius.circular(10),bottomRight: Radius.circular(10))
                      ),
                      child: TextField(
                        controller:  user,
                        decoration: InputDecoration(
                            hintText: "Username"
                        ),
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
                      height: 50,
                      width: 50,
                      child: Center(
                        child: Icon(Icons.lock,
                          color: Colors.blueAccent.shade700,),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      //color: Colors.blueGrey.shade800,
                      width: 200,

                      decoration: BoxDecoration(
                          color: Colors.blueGrey.shade200,
                          borderRadius: BorderRadius.only(topRight: Radius.circular(10),bottomRight: Radius.circular(10))
                      ),
                      child: TextField(
                        controller: code,
                        decoration: InputDecoration(
                            hintText: "Password"
                        ),
                      ),
                    ),
                  )
                ],
              ),

              Container(
                height: 50,
                width: 300,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [

                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: MaterialButton(
                          color: Colors.blueGrey.shade200,
                          child: Text("Google Sign in ",
                            style: TextStyle(
                                color: Colors.black
                            ),),
                          onPressed: (){
                            setState(() {
                              googlesign();
                            });
                          }),
                    ),


                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Center(
                        child: MaterialButton(
                            color: Colors.blueGrey.shade200,
                            child: Text("Sign Up",
                              style: TextStyle(
                                  color: Colors.black
                              ),),
                            onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>MyApp()));
                              setState(() {
                                signup();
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
      ),


    );
  }
}
