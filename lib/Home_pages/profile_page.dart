import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
//import 'package:image_picker/image_picker.dart';

class Profilee extends StatefulWidget {
  const Profilee({super.key});

  @override
  State<Profilee> createState() => _ProfileeState();
}

final CollectionReference credential =  FirebaseFirestore.instance.collection("Users");


class _ProfileeState extends State<Profilee> {

  List detail = [
    "Name :",
    "E mail :",
    "phone number :",
    "Address",


  ];
  List details = [
    "luther",
    "Luther123@gmail.com",
    "1234567891",
    "abc house New jersy",


  ];

  final CollectionReference adres = FirebaseFirestore.instance.collection("Address");



  String image = '';

  Future imageUplode(File path)async{
    final  firebase_storage.FirebaseStorage storage = firebase_storage.FirebaseStorage.instance;
    DateTime now = DateTime.now();
    String timestamp = now.microsecondsSinceEpoch.toString();
    firebase_storage.Reference reference = storage.ref().child('images/$timestamp');
    firebase_storage.UploadTask task = reference.putFile(path);
    await task;
    String url = await reference.getDownloadURL();
    setState(() {
      image= url;
    });
  }







  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    var user_images = args['Image'];
    var user_name = args['Name'];
    var user_gmail = args['email'];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Profile",
          style: TextStyle(
            color: Colors.white
          ),),
        ),
      ),
      body: StreamBuilder(
        stream: adres.snapshots(),
        builder: (context, snapshot) {
          if(snapshot.hasData) {
            return SizedBox(
              height: 600,
              child: ListView.builder(
                itemCount: snapshot.data!.docs.length,
                  itemBuilder: (context, int index) {
                  final snap = snapshot.data!.docs[index];
                    return ListView(
                      scrollDirection: Axis.vertical,
                        children: [
                          Container(
                            height: 550,
                            width: 500,
                            color: Colors.grey.shade200,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      height: 100,
                                      width: 100,

                                      child:

                                      CircleAvatar(
                                        backgroundImage: NetworkImage(
                                            user_images),

                                      ),


                                    ),
                                  ),
                                ),
                                Center(
                                  child: Container(
                                    height: 100,
                                    width: 400,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Center(
                                            child: InkWell(
                                              onTap: () async {
                                                // final pikeedimage = await ImagePicker()
                                                //     .pickImage(
                                                //     source: ImageSource.gallery);
                                                // if (pikeedimage == null) {
                                                //   return;
                                                // }
                                                // else {
                                                //   File path = File(
                                                //       pikeedimage.path);
                                                //   image = await imageUplode(path);
                                                //   setState(() {
                                                //
                                                //   });
                                                // }
                                              },
                                              child: Container(
                                                width: 140,
                                                height: 40,
                                                color: Colors.white,
                                                child: Center(
                                                  child: Text(
                                                    "Edit Profile Picture",
                                                    style: TextStyle(
                                                        color: Colors.black
                                                    ),),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Center(
                                            child: InkWell(
                                              onTap: () {
                                                Navigator.pushNamed(
                                                    context, "edit",
                                                    arguments: {
                                                      user_name: args["Name"],
                                                      user_gmail: args["gmail"],
                                                      "id": args["id"]
                                                    }
                                                );
                                              },
                                              child: Container(
                                                width: 140,
                                                height: 40,
                                                color: Colors.white,
                                                child: Center(
                                                  child: Text("Edit Profile",
                                                    style: TextStyle(
                                                        color: Colors.black
                                                    ),),
                                                ),
                                              ),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(
                                    height: 230,
                                    child: ListView(
                                      scrollDirection: Axis.vertical,
                                      children: [
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment
                                              .start,
                                          crossAxisAlignment: CrossAxisAlignment
                                              .start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .start,
                                              crossAxisAlignment: CrossAxisAlignment
                                                  .start,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets.all(
                                                      8.0),
                                                  child: Container(
                                                    width: 100,
                                                    height: 40,
                                                    child: Center(
                                                        child: Text("Name :")),
                                                  ),
                                                ),
                                                Padding(
                                                    padding: const EdgeInsets.all(
                                                        8.0),
                                                    child: Container(
                                                      width: 170,
                                                      height: 40,
                                                      //color: Colors.white,
                                                      child: Padding(
                                                        padding: const EdgeInsets
                                                            .all(8.0),
                                                        child: Text(user_name),
                                                      ),
                                                    )
                                                )
                                              ],
                                            ),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .start,
                                              crossAxisAlignment: CrossAxisAlignment
                                                  .start,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets.all(
                                                      8.0),
                                                  child: Container(


                                                    width: 100,
                                                    //color: Colors.white,
                                                    height: 40,
                                                    child: Center(
                                                        child: Text("G Mail :")),
                                                  ),
                                                ),
                                                Padding(
                                                    padding: const EdgeInsets.all(
                                                        8.0),
                                                    child: Container(
                                                      width: 200,
                                                      height: 40,
                                                      // color: Colors.white,
                                                      child: Padding(
                                                        padding: const EdgeInsets
                                                            .all(8.0),
                                                        child: Text(user_gmail),
                                                      ),
                                                    )
                                                )
                                              ],
                                            ),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .start,
                                              crossAxisAlignment: CrossAxisAlignment
                                                  .start,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets.all(
                                                      8.0),
                                                  child: Container(


                                                    width: 100,
                                                    //color: Colors.white,
                                                    height: 40,
                                                    child: Center(
                                                        child: Text("Phone:")),
                                                  ),
                                                ),
                                                Padding(
                                                    padding: const EdgeInsets.all(
                                                        8.0),
                                                    child: Container(
                                                      width: 170,
                                                      height: 40,
                                                      // color: Colors.white,
                                                      child: Padding(
                                                        padding: const EdgeInsets
                                                            .all(8.0),
                                                        child: Text("1234567890"),
                                                      ),
                                                    )
                                                )
                                              ],
                                            ),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .start,
                                              crossAxisAlignment: CrossAxisAlignment
                                                  .start,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets.all(
                                                      8.0),
                                                  child: Container(
                                                    width: 100,
                                                    height: 100,
                                                    child: Column(
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text(snap['House Name'] ?? ''),
                                                        Text(snap['city'] ?? ''),
                                                        Text(snap['Disctrict'] ?? ''),
                                                        Text(snap['state'] ?? ''),
                                                      ],
                                                    )
                                                  ),
                                                ),
                                                Padding(
                                                    padding: const EdgeInsets.all(
                                                        8.0),
                                                    child: Container(
                                                      width: 170,
                                                      height: 40,
                                                      //color: Colors.white,
                                                      child: Padding(
                                                        padding: const EdgeInsets
                                                            .all(8.0),
                                                        child: Text(
                                                            "Abc house,NewJerssy"),
                                                      ),
                                                    )
                                                )
                                              ],
                                            ),
                                          ],
                                        )

                                      ],
                                    )
                                )


                              ],
                            ),
                          ),
                        ]
                    );
                  }),
            );
          } return CircularProgressIndicator();
        }
      )


    );
  }
}
