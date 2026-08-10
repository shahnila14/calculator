import 'package:flutter/material.dart';

Widget buildStyledInput( BuildContext context,String expression){
  List<TextSpan> spans=[];
  for (var i = 0; i < expression.length; 
  i++) {
    String char=expression[i];
    bool isOperator='+-X%/'.contains(char);
    spans.add(TextSpan(
      text: char
      ,style: TextStyle(
      
        fontSize: isOperator? 44:53
        ,fontWeight: isOperator?FontWeight.w400:FontWeight.w500
      )
    ));
   
  }
   return RichText(text: TextSpan(children: spans,style: TextStyle(
    color: Theme.of(context).brightness==Brightness.dark?
    Colors.white:Colors.black,
      fontFamily: 'sans-serif-condensed',
   )),);
}