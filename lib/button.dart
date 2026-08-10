import 'package:flutter/material.dart';

 enum ButtonType{number, scientific,operatorBtn}
class MyButton extends StatelessWidget {
   
  final  String title; 
final ButtonType type;
final double aspectRatio;
  final VoidCallback onPress;
  const MyButton({super.key,
  this.aspectRatio=1,
  required this.title,
  this.type=ButtonType.number,
  required this.onPress
  });
 Color _getColor(BuildContext context){
  bool isdark= Theme.of(context).brightness==Brightness.dark;
 switch (type) {
   case ButtonType.number:
      return isdark ? const Color.fromARGB(255, 29, 29, 36) : const Color(0xFFE8E8F0);
       case ButtonType.operatorBtn:
        return isdark ? const Color(0xFFE07A5F) : const Color(0xFFD35400);
      case ButtonType.scientific:
        return isdark ? const Color(0xFF5C7A5C) : const Color(0xFFA8C4A2); 
 }
 }
  @override
  Widget build(BuildContext context) {
    final color=_getColor(context);
    return 
  Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 3,
           horizontal:4),
          child:  InkWell(
            onTap: onPress,
            splashColor: Colors.amber,
          customBorder: const StadiumBorder(),
            child: AspectRatio(
              aspectRatio: aspectRatio,
            
            child:     Container(
             
              decoration: BoxDecoration(
                boxShadow:[
                  BoxShadow(
                    color: color.withOpacity(0.4),blurRadius: 12,
                    offset: Offset(0, 4)
                  )
                ],
                color: color,
                borderRadius: BorderRadius.circular(100),
                // shape:BoxShape.circle 
              ),
              child: Center(
                child:
                FittedBox(
       fit: BoxFit.scaleDown,
                  child:  Text(title,style:TextStyle(
                    fontSize: 30,
                    wordSpacing: 1,
                fontFamily: 'sans-serif-condensed',
                    color: Theme.of(context).brightness==Brightness.dark?
                    Colors.white:Colors.black
                  )
                 ,)
                   ), 
                )
               
            ),
            )
        
          ),)
    );
  }
}