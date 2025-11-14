import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lovecalculator/UIhelper.dart';
import 'package:lovecalculator/history.dart';
import 'package:lovecalculator/loginpage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'Result.dart';
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  var name1=TextEditingController();
  var name2=TextEditingController();

  @override

  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image(image: AssetImage("assets/images/home.png")),
            Text.rich(
              TextSpan(
                children: <TextSpan>[
                  TextSpan(
                    text: " Love",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: " Calculator",
                    style: TextStyle(
                      color: Colors.blueAccent,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 50,
            ),
            UiHelper.Customtextfield2(name1, "Your name", false,Colors.red),
            UiHelper.Customtextfield2(name2, "Partner name", false,Colors.blueAccent),
            SizedBox(
              height: 30,
            ),
            SizedBox(
              height: 40,
              width: 200,
             child:  UiHelper.CostumElevatedbutton(()async{
               String you=name1.text.toUpperCase();
               String Partner=name2.text.toUpperCase();
               name1.clear();
               name2.clear();
               if(you==""||Partner==""){
                 UiHelper.Coustomalartbox2(context, "Enter the name", (){
                   Navigator.pop(context);
                 });
               }else{
                 int love=calculate(you,Partner);
                 adddatabase(you.toString(),Partner.toString(),love.toString());
                 Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => Result(num1: you,num2: Partner,result: love,),));
               }
               }, Colors.blueAccent.shade400, "Calculate")
            ),
                Padding(
                  padding: const EdgeInsets.only(top: 210),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () async{
                          var log=await SharedPreferences.getInstance();
                          log.setBool("loginfo", false);
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => login(),));

                        },
                        icon: Icon(Icons.logout, color: Colors.pink, size: 34),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => history(),));
                        },
                        icon: Icon(Icons.history_outlined,color: Colors.grey.shade900, size: 34),
                      )

                    ],
                  ),
                )
                       ]
        ),
      ),
    );
  }

  void adddatabase(String string, String string2, String string3) async{
    String uid=FirebaseAuth.instance.currentUser!.uid;
    await FirebaseFirestore.instance.collection(uid).doc().set({
      "You":string,
      "Partner":string2,
      "Percentage":string3,
    });
  }
}

int calculate(String you, String partner) {
  String Combine=(you+partner).toLowerCase().replaceAll(' ', '');
  int total=0;
  for(int i=0;i<Combine.length;i++){
    total+=Combine.codeUnitAt(i);
  }
  return (total%100)+1;
}
