import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/main.dart';
import 'package:final_project/privacy/privacy_policy.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Userr extends StatefulWidget {
  const Userr({super.key});

  @override
  State<Userr> createState() => _UserrState();
}

final CollectionReference credential =  FirebaseFirestore.instance.collection("Users");


class _UserrState extends State<Userr> {

  Future Signout()async{

    FirebaseAuth.instance.signOut();
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
        content: Text("Signed out successfuly"),
          backgroundColor: Colors.green,
        )
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("User",
          style: TextStyle(
            color: Colors.white
          ),),
        ),
      ),
      body: StreamBuilder(
        stream: credential.snapshots(),


        //FirebaseFirestore.instance
        //     .collection('Users')
        //     .where('email', isEqualTo: FirebaseAuth.instance.currentUser!.email)
        //     .snapshots(),
        builder: (context, snapshot) {
          if(snapshot.hasData) {

            return ListView.builder(
                itemCount: 1,
                scrollDirection: Axis.vertical,
                itemBuilder: (context,int index){
                  final snap = snapshot.data!.docs[index];
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 600,
                  width: 999,
                  color: Colors.grey.shade200,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 70,
                        width: 999,
                        child: InkWell(
                          onTap: () {
                           Navigator.pushNamed(context, "pass",
                           arguments: {
                             "Name" : snap["Name"],
                             "Image" : snap["Image"],
                             "email" : snap["email"],
                             'id':snap.id
                           }
                           );
                          },
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage: NetworkImage(
                                  snap["Image"]),
                            ),
                            title: Text(snap["Name"], style: TextStyle(
                                color: Colors.black
                            ),),
                            subtitle: Text(snap["email"],
                              style: TextStyle(
                                  color: Colors.black
                              ),),
                            trailing: Icon(Icons.arrow_forward_ios_sharp,
                              color: Colors.black,),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          width: 70,
                          height: 50,
                          child: Text("settings",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 15
                            ),),
                        ),


                      ),
                      InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Privacy(mdFilename: "Privacy_policy.md")));
                        },
                        child: Container(
                          height: 70,
                          width: 350,
                          child: ListTile(
                            leading: Icon(Icons.lock, color: Colors.black,),
                            title: Text("Privacy policy", style: TextStyle(
                                color: Colors.black
                            ),),


                          ),
                        ),
                      ),
                      Container(
                        height: 70,
                        width: 350,
                        child: ListTile(
                          leading: Icon(Icons.lock, color: Colors.black,),
                          title: Text("Terms and Conditions", style: TextStyle(
                              color: Colors.black
                          ),),


                        ),
                      ),
                      Container(
                        height: 70,
                        width: 350,
                        child: ListTile(
                          leading: Icon(Icons.help, color: Colors.black,),
                          title: Text("Help", style: TextStyle(
                              color: Colors.black
                          ),),


                        ),
                      ),
                      Container(
                        height: 70,
                        width: 350,
                        child: InkWell(
                          onTap: () {
                            showDialog(context: context, builder: (BuildContext) {
                              return AlertDialog(

                                backgroundColor: Colors.grey.shade200,
                                icon: Icon(Icons.warning),
                                title: Text("About the app"),
                                content: Container(
                                  height: 100,
                                  width: 170,
                                  color: Colors.grey.shade200,
                                  child: Text("App Name : My Cart,\n"
                                      "Catogory : E Comerce shopping App,\n"
                                      "Release Date : 12/12/25",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500
                                    ),),
                                ),
                                actions: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Center(
                                      child: MaterialButton(
                                          color: Colors.blue.shade200,
                                          child: Text("ok",
                                            style: TextStyle(
                                                color: Colors.black
                                            ),),
                                          onPressed: () {
                                            setState(() {

                                            });
                                          }),
                                    ),
                                  )
                                ],
                              );
                            });
                          },
                          child: ListTile(

                            leading: Icon(Icons.sim_card_alert_outlined,
                              color: Colors.black,),
                            title: Text("About", style: TextStyle(
                                color: Colors.black
                            ),),


                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          showDialog(context: context, builder: (BuildContext) {
                            return AlertDialog(

                              backgroundColor: Colors.grey.shade200,
                              icon: Icon(Icons.warning),
                              title: Text("Are you sure "),

                              actions: [
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 crossAxisAlignment: CrossAxisAlignment.end,
                                 children: [
                                   MaterialButton(
                                       color: Colors.blue.shade200,
                                child: Center(
                                  child: Text("No",
                                  style: TextStyle(
                                    color: Colors.black
                                  ),),
                                ),
                                       onPressed: (){
                                     setState(() {

                                     });
                                   }),

                                   MaterialButton(
                                       color: Colors.blue.shade200,
                                       child: Center(
                                         child: Text("Yes",
                                           style: TextStyle(
                                               color: Colors.black
                                           ),),
                                       ),
                                       onPressed: (){
                                         setState(() {
                                           Signout();
                                           Navigator.push(context, MaterialPageRoute(
                                               builder: (context)=> MyApp()));

                                         });
                                       })
                                 ],
                               )
                              ],
                            );
                          });
                        },
                        child: ListTile(
                          leading: Icon(Icons.logout,
                          color: Colors.black,),
                          title: Text("Log Out",
                          style: TextStyle(
                            color: Colors.black
                          ),),

                        ),
                      )

                    ],
                  ),
                ),
              );
            });
          } return CircularProgressIndicator();
        }


      )
    );

  }
}
