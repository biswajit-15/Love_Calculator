import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class UiHelper{
  static Customtextfield(TextEditingController controller, String text,
      bool hide) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 50),
      child: TextField(
        controller: controller,
        obscureText: hide,
        decoration: InputDecoration(
            labelText: text,
            labelStyle: TextStyle(color: Colors.black87,
              fontSize: 17,
              fontWeight: FontWeight.w400,),
            focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  width: 1,
                )
            ),
            enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  width: 0.5,
                )
            )

        ),
      ),
    );
  }
  static Customtextfield2(TextEditingController controller, String text,
      bool hide,Color col) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
      child: SizedBox(
        height: 50,
        child: TextField(
          controller: controller,
          obscureText: hide,
          decoration: InputDecoration(
              labelText: text,
              labelStyle: TextStyle(color: col,
                fontSize: 17,
                fontWeight: FontWeight.w400,),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(50),
                  borderSide: BorderSide(
                    width: 1,
                    color: col,
                  )
              ),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                  borderSide: BorderSide(
                    width: 1,
                    color: col,
                  )
              )

          ),
        ),
      ),
    );
  }

  ///Elevated Button Function
  static CostumElevatedbutton(VoidCallback call, Color color, String name,) {
    return ElevatedButton(onPressed: () {
      call();
    },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
      ),
      child: Text(name, style: TextStyle(color: Colors.white, fontSize: 18),),);
  }

  ///Text Button
  static Coustomtextbutton(VoidCallback call, String text, Color color) {
    return TextButton(onPressed: () {
      call();
    }, child: Text(text, style: TextStyle(color: color, fontSize: 15,decoration: TextDecoration.underline),));
  }
  ///Alert box
  static Coustomalartbox(BuildContext context,String text,VoidCallback call,VoidCallback call2){
    return showDialog(context: context, builder: (BuildContext context){
      return AlertDialog(
        title: Text(text),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              UiHelper.Coustomtextbutton((){call2();},"Cancel", Colors.black),
              UiHelper.Coustomtextbutton((){call();},"Ok", Colors.black)

            ],
          )
        ],
      );
    });
  }
  ///2nd alert box
  static Coustomalartbox2(BuildContext context,String text,VoidCallback call){
    return showDialog(context: context, builder: (BuildContext context){
      return AlertDialog(
        title: Text(text),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              UiHelper.Coustomtextbutton((){call();},"Ok", Colors.black)

            ],
          )
        ],
      );
    });
  }


}