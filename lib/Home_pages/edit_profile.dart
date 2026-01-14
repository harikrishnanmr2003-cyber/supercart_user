import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});
  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {

  final CollectionReference credential =  FirebaseFirestore.instance.collection("Users");


  TextEditingController newname = TextEditingController();
  TextEditingController newgmail = TextEditingController();
  TextEditingController newnumber = TextEditingController();

  Future Update(id)async{

    final Data = {
      "Name" : newname.text,
      "email" : newgmail.text

    };
    await credential.doc(id).update(Data);

  }


  @override
  Widget build(BuildContext context) {
    final rank = ModalRoute.of(context)!.settings.arguments as Map;
    var edited_name = rank["Name"];
    var edited_gmail = rank["email"];
    var docid = rank["id"];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Edit profile",
          style: TextStyle(
            color: Colors.white
          ),),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          height: 500,
          width: 900,
          color: Colors.grey.shade200,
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
                      color: Colors.grey.shade200,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Name",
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
                      color: Colors.grey.shade200,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child:TextField(
                          controller: newname,
                          decoration: InputDecoration(
                            hintText: "enter your new name"
                          ),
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
                      height: 60,
                      width: 100,
                      color: Colors.grey.shade200,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("G mail",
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
                      color: Colors.grey.shade200,
                      child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child:TextField(
                            controller: newgmail,
                            decoration: InputDecoration(
                                hintText: "enter your G mail"
                            ),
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
                      height: 60,
                      width: 100,
                      color: Colors.grey.shade200,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Phone",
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
                      color: Colors.grey.shade200,
                      child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child:TextField(
                            controller: newnumber,
                            decoration: InputDecoration(
                                hintText: "enter your phone number"
                            ),
                          )
                      ),
                    ),
                  ),


                ],
              ),


              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  MaterialButton(
                    color: Colors.blue.shade200,
                      child: Text("Done",
                      style: TextStyle(
                        color: Colors.black
                      ),),

                      onPressed: (){
                      setState(() {
                        Update(docid);
                      });

                      }),
                ],
              )


            ],
          ),
        ),
      )
    );
  }
}
