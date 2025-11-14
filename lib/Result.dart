import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lovecalculator/Home.dart';
import 'package:lovecalculator/UIhelper.dart';
import 'package:lovecalculator/history.dart';

class Result extends StatefulWidget {
  final int result;
  final String num1;
  final String num2;
  const Result({required this.result,required this.num1,required this.num2,super.key});
  @override
  State<Result> createState() => _resultState();
}
class _resultState extends State<Result> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body:Column(
          children: [
            Center(child: Image(image: AssetImage("assets/images/resultpage.png"),height: 430,width: 270,)),
            Text("${widget.num1}",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
            FaIcon(FontAwesomeIcons.heartPulse,color: Colors.red.shade700,),
            Text("${widget.num2}",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
            Stack(
              alignment:Alignment.center,
              children: [
                FaIcon(FontAwesomeIcons.heart,size: 140,color: Colors.pinkAccent,),
               // Icon(Icons.heart_broken_sharp,size: 50,color: Colors.red,),
                Text("${widget.result}%",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: 200,
                child: UiHelper.CostumElevatedbutton((){
                  Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => Home(),));
                }, Colors.pinkAccent, "TryAgain"),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 100),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                     Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Home(),));
                    },
                    icon: Icon(Icons.home, color: Colors.blueGrey.shade500, size: 34),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => history(),));

                    },
                    icon: Icon(Icons.history_outlined,color: Colors.grey.shade900, size: 34),
                  )
                ],
              ),
            ),
            

          ],
        )

    );
  }
}
