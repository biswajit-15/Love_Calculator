import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lovecalculator/Home.dart';

class history extends StatefulWidget {
  const history({super.key});

  @override
  State<history> createState() => _historyState();
}

class _historyState extends State<history> {

  @override
  String uid=FirebaseAuth.instance.currentUser!.uid;
  Widget build(BuildContext context) {
    print("build");
    return Scaffold(
      backgroundColor: Colors.pink.shade200,
        appBar: AppBar(
          leading: IconButton(onPressed: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Home()));
          }, icon: Icon(Icons.chevron_left)),
          backgroundColor: Colors.pink.shade200,
        ),
        body: StreamBuilder(stream: FirebaseFirestore.instance.collection(uid).snapshots(),
          builder: (context, snapshot){
            if(snapshot.connectionState==ConnectionState.active){
              if(snapshot.hasData){
                return ListView.builder(itemBuilder: (context, index) {
                  return ListTile(
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    leading: Text("${index+1}",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Colors.white),),
                    title: Text("${snapshot.data!.docs[index]["You"]} ❤️ ${snapshot.data!.docs[index]["Partner"]}",style:TextStyle(fontSize: 15,color: Colors.white) ,),
                    trailing: Text("${snapshot.data!.docs[index]["Percentage"]}%",style: TextStyle(fontSize: 15,color: Colors.white),),
                  );
                },itemCount: snapshot.data!.docs.length,);
              }else if(snapshot.hasError){
                return Center(child: Text("${snapshot.hasError.toString()}"),);
              }else{
                return Center(child: Text("Data not Found"),);
              }
            }else{
              return Center(child:CircularProgressIndicator() );
            }
          },)

    );
  }
}
