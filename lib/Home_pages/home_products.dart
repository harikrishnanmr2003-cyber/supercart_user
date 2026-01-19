import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/Home_pages/my%20cart.dart';
import 'package:final_project/Home_pages/wishlist.dart';
import 'package:final_project/category_products.dart';
import 'package:flutter/material.dart';

class HomeProduct extends StatefulWidget {
  const HomeProduct({super.key});

  @override
  State<HomeProduct> createState() => _HomeProductState();
}

class _HomeProductState extends State<HomeProduct> {

  final CollectionReference product = FirebaseFirestore.instance.collection("Products");


  late DateTime orderDate;
  late DateTime expectedDeliveryDate;

  int quantity = 1;

  @override
  void initState() {
    super.initState();
    orderDate = DateTime.now();
    expectedDeliveryDate = orderDate.add(const Duration(days: 7));
  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.indigo.shade300,
            title: Text("Super Cart",
              style: TextStyle(
                  color: Colors.white
              ),),
            actions: [
             IconButton(onPressed: (){
               Navigator.push(context, MaterialPageRoute(builder: (context)=>Wishh()));
             }, icon: Icon(Icons.favorite,
             color: Colors.red,)),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: IconButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context){
                    return Carts();
                  }));
                }, icon: Icon(Icons.shopping_cart,
                color: Colors.white,))
              )
            ],

          ),


       body: StreamBuilder(
         stream: product.snapshots(),
         builder: (context, snapshot) {
           if(snapshot.hasData) {


             return ListView(
                 scrollDirection: Axis.vertical,
                 children: [
                   SizedBox(
                     width: 330,
                     child: Row(
                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         SingleChildScrollView(
                           scrollDirection: Axis.horizontal,
                         ),
                         Padding(
                           padding: const EdgeInsets.all(8.0),
                           child: Card(
                             shadowColor: Colors.black,
                             elevation: 15,
                             child: InkWell(
                               onTap: (){
                                 Navigator.
                                 push(context, MaterialPageRoute(builder: (context){
                                   return CategoryProducts(category: "cloths");
                                 }));
                               },
                               child: Container(
                                 width: 100,
                                 height: 50,
                                 child: Padding(
                                   padding: const EdgeInsets.all(8.0),
                                   child: Center(
                                     child: Text("cloths",
                                       style: TextStyle(
                                         color: Colors.black,
                                       ),),
                                   ),
                                 ),
                               ),
                             ),
                           ),
                         ),
                         Padding(
                           padding: const EdgeInsets.all(8.0),
                           child: Card(
                             shadowColor: Colors.black,
                             elevation: 15,
                             child: InkWell(
                               onTap: (){
                           Navigator.
                           push(context, MaterialPageRoute(builder: (context){
                           return CategoryProducts(category: "Footwear");
                           }));
                           },
                               child: Container(
                                 width: 100,
                                 height: 50,
                                 child: Padding(
                                   padding: const EdgeInsets.all(8.0),
                                   child: Center(
                                     child: Text("Footwear",
                                       style: TextStyle(
                                         color: Colors.black,
                                       ),),
                                   ),
                                 ),
                               ),
                             ),
                           ),
                         ),
                         Padding(
                           padding: const EdgeInsets.all(8.0),
                           child: Card(
                             shadowColor: Colors.black,
                             elevation: 15,
                             child: InkWell(
                               onTap: (){
                                 Navigator.
                                 push(context, MaterialPageRoute(builder: (context){
                                   return CategoryProducts(category: "Speakers");
                                 }));
                               },
                               child: Container(
                                 width: 100,
                                 height: 50,
                                 child: Padding(
                                   padding: const EdgeInsets.all(8.0),
                                   child: Center(
                                     child: Text("Speakers",
                                       style: TextStyle(
                                         color: Colors.black,
                                       ),),
                                   ),
                                 ),
                               ),
                             ),
                           ),
                         ),
                         Padding(
                           padding: const EdgeInsets.all(8.0),
                           child: Card(
                             shadowColor: Colors.black,
                             elevation: 15,

                             child: InkWell(
                               onTap: (){
                                 Navigator.
                                 push(context, MaterialPageRoute(builder: (context){
                                   return CategoryProducts(category: "Lights");
                                 }));
                               },
                               child: Container(
                                 width: 100,
                                 height: 50,
                                 child: Padding(
                                   padding: const EdgeInsets.all(8.0),
                                   child: Center(
                                     child: Text("Lights",
                                       style: TextStyle(
                                         color: Colors.black,
                                       ),),
                                   ),
                                 ),
                               ),
                             ),
                           ),
                         ),
                         Padding(
                           padding: const EdgeInsets.all(8.0),
                           child: Card(
                             elevation: 15,
                             shadowColor: Colors.black,
                             child: InkWell(
                               onTap: (){
                                 Navigator.
                                 push(context, MaterialPageRoute(builder: (context){
                                   return CategoryProducts(category: "Watches");
                                 }));
                               },
                               child: Container(
                                 width: 100,
                                 height: 50,
                                 child: Padding(
                                   padding: const EdgeInsets.all(8.0),
                                   child: Center(
                                     child: Text("Watches",
                                       style: TextStyle(
                                         color: Colors.black,
                                       ),),
                                   ),
                                 ),
                               ),
                             ),
                           ),
                         ),
                         Padding(
                           padding: const EdgeInsets.all(8.0),
                           child: Card(
                             elevation: 15,
                             shadowColor: Colors.black,
                             child: InkWell(
                               onTap: (){
                                 Navigator.
                                 push(context, MaterialPageRoute(builder: (context){
                                   return CategoryProducts(category: "house holds");
                                 }));
                               },
                               child: Container(
                                 width: 100,
                                 height: 50,
                                 child: Padding(
                                   padding: const EdgeInsets.all(8.0),
                                   child: Center(
                                     child: Text("House holds",
                                       style: TextStyle(
                                         color: Colors.black,
                                       ),),
                                   ),
                                 ),
                               ),
                             ),
                           ),
                         )

                       ],
                     ),
                   ),


                   Column(
                     mainAxisAlignment: MainAxisAlignment.start,
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       SizedBox(
                         height: 200,
                         child: CarouselSlider(
                             items: [
                               Container(
                                 width: 400,
                                 height: 200,
                                 // decoration: BoxDecoration(
                                 //     image: DecorationImage(image: NetworkImage(),
                                 //         fit: BoxFit.fill
                                 //     )
                                 // ),
                               ),
                               Container(
                                 width: 400,
                                 height: 200,
                                 decoration: BoxDecoration(
                                     image: DecorationImage(image: NetworkImage(
                                         "data:image/jpeg;base64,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"),
                                         fit: BoxFit.fill)
                                 ),
                               ),
                               Container(
                                 width: 400,
                                 height: 200,
                                 decoration: BoxDecoration(
                                     image: DecorationImage(image: NetworkImage(
                                         "data:image/jpeg;base64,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"),
                                         fit: BoxFit.fill)
                                 ),
                               ), Container(
                                 width: 400,
                                 height: 200,
                                 decoration: BoxDecoration(
                                     image: DecorationImage(image: NetworkImage(
                                         "data:image/jpeg;base64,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"),
                                         fit: BoxFit.fill)
                                 ),
                               ),
                             ],
                             options: CarouselOptions(
                                 height: 200,
                                 autoPlay: true,
                                 aspectRatio: 16 / 9,
                                 enlargeCenterPage: true,
                                 initialPage: 1,
                                 autoPlayAnimationDuration: Duration(seconds: 3),
                                 viewportFraction: 0.8,
                                 autoPlayCurve: Curves.linear,
                                 scrollPhysics: NeverScrollableScrollPhysics(),
                                 scrollDirection: Axis.horizontal

                             )),
                       ),
                       SizedBox(
                         height: 530,
                         child: GridView.builder(

                             itemCount: snapshot.data!.docs.length,
                             scrollDirection: Axis.vertical,
                             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(

                                 crossAxisCount: 2,
                                 mainAxisSpacing: 10,
                                 mainAxisExtent: 400,
                                 crossAxisSpacing: 10

                             ), itemBuilder: (BuildContext, int index) {
                               final snap = snapshot.data!.docs[index];
                           return Card(
                             elevation: 15,
                             shadowColor: Colors.black,
                             child: Container(
                               width: 110,
                               height: 270,

                               child: Stack(
                                 children: [
                                   Align(
                                     alignment: Alignment.topCenter,
                                     child: InkWell(
                                       onTap: () {
                                         Navigator.pushNamed(context, "items",
                                             arguments: {
                                               "Image": snap["Image"],
                                               "Name": snap["Name"],
                                               "price": snap["price"],
                                               "discription": snap["discription"],
                                               "Size": snap["Size"],
                                               "Stock" : snap["Stock"],
                                               "catogary": snap["catogary"],
                                               "id": snap.id,
                                               "hasSize": snap["hasSize"],
                                               "productId": snap.id,
                                               //"count" : snap["count"]
                                             }
                                         );
                                       },
                                       child: Container(
                                         height: 200,
                                         width: 400,
                                         decoration: BoxDecoration(
                                             image: DecorationImage(
                                               image: NetworkImage(snap["Image"][0]),
                                                 fit: BoxFit.fill)
                                         ),
                                       ),
                                     ),
                                   ),
                                   Positioned(
                                       top: 10,
                                       right: 10,

                                       child:CircleAvatar(
                                           backgroundColor: Colors.white,
                                         child: IconButton(onPressed: () {
                                           Navigator.push(context, MaterialPageRoute(builder: (context)=>Wishh()));
                                         },
                                             icon: Icon(Icons.favorite,
                                               color: Colors.red,)),
                                       )
                                   ),
                                   Align(
                                     alignment: Alignment.bottomCenter,
                                     child: Container(
                                       height: 160,
                                       width: 300,
                                       color: Colors.white,
                                       child: Padding(
                                         padding: const EdgeInsets.all(8.0),
                                         child: Column(
                                           mainAxisAlignment: MainAxisAlignment.start,
                                           crossAxisAlignment: CrossAxisAlignment.start,
                                           children: [
                                             Container(
                                               height: 20,
                                               width: 200,
                                               //color: Colors.orange,
                                               child: Text(snap["Name"],
                                                 style: TextStyle(
                                                     color: Colors.black
                                                 ),),
                                             ),

                                             SizedBox(
                                               height: 30,
                                               child: Row(
                                                 mainAxisAlignment: MainAxisAlignment.start,
                                                 crossAxisAlignment: CrossAxisAlignment.start,
                                                 children: [
                                                   Container(
                                                     // color: Colors.red,
                                                     height: 20,
                                                     width: 50,
                                                     child: Center(
                                                       child: Text("4.5",
                                                         style: TextStyle(
                                                             color: Colors.black
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   Container(
                                                     //color: Colors.green,
                                                     width: 20,
                                                     height: 30,
                                                     child: Icon(Icons.star,
                                                       color: Colors.yellow,),
                                                   )
                                                 ],
                                               ),
                                             ),
                                             Container(
                                               width: 100,
                                               height: 80,
                                               child: Text(snap["price"]),
                                             )


                                           ],
                                         ),
                                       ),

                                     ),
                                   ),
                                   Align(
                                     alignment: Alignment.bottomCenter,
                                     child: Padding(
                                       padding: const EdgeInsets.all(8.0),
                                       child: MaterialButton(
                                           color: Colors.yellow,
                                           child: Padding(
                                             padding: const EdgeInsets.all(8.0),
                                             child: Text("Buy Now",
                                               style: TextStyle(
                                                   color: Colors.black
                                               ),),
                                           ),
                                           onPressed: () {

                                             Navigator.pushNamed((context), "direct",

                                             arguments: {

                                               "Name" : snap["Name"],
                                               "Image" : snap["Image"],
                                               "price" : snap["price"],
                                               "id" : snap.id,
                                               "expectedDeliveryDate": expectedDeliveryDate,
                                                "productId": product.id,
                                               " quantity" : quantity


                                             }

                                             );

                                           }),
                                     ),
                                   )


                                 ],
                               ),
                             ),
                           );
                         }),
                       )

                     ],
                   ),
                 ]
             );
           }
           return CircularProgressIndicator();
         }
       )

      ),
    );
  }
}
