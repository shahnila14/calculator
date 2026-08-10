import 'package:calculator/Modal/thememodel.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemePage extends StatefulWidget {
  final  VoidCallback onClearHistory;
  const ThemePage({super.key, required this.onClearHistory});

  @override
  State<ThemePage> createState() => _ThemePageState();
  
}

class _ThemePageState extends State<ThemePage> {

  List name=['Choose Theme','Clear history', 'Required help'];
  List icon=[Icons.mode, Icons.clear_sharp,Icons.help];
  
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Consumer<ThemeModel>(
        builder: (BuildContext context, value, Widget? child) { 
          return   ListView.builder(shrinkWrap: true,
        itemBuilder:(context,index){
        return ListTile(
      leading: Icon(icon[index])
      ,
      title: Text(name[index],style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),onTap: () {
       
          if (index == 0) {
        showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title:  Text("Choose Theme",style: TextStyle(
          color: Theme.of(context).brightness==Brightness.dark?
          Colors.white:Colors.black
          ),),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text("Light Mode"),
                leading: const Icon(Icons.light_mode),
                onTap: () {
                  context.read<ThemeModel>().themeIs(false);
                  Navigator.pop(context); 
                  Navigator.pop(context);// close dialog
                },
      
              ),
              ListTile(
                title: const Text("Dark Mode"),
                leading: const Icon(Icons.dark_mode),
                onTap: () {
                  context.read<ThemeModel>().themeIs(true);
                  Navigator.pop(context);
                  Navigator.pop(context); // close dialog
                },
              ),
            
                TextButton(onPressed: (){
      Navigator.pop(context);
                }, child: Text('Cancel',
                style: TextStyle(color: 
                Theme.of(context).brightness==Brightness.dark?
                Colors.white:Colors.black),)),
              
              
            ],
          ),
        );
      },
        );
      }
        
        else if(index==1){
          showDialog(context: context, builder:(context){
      return AlertDialog(
      title: Text("Clear history and memory?"),
      content: Row(
        children: [
      TextButton(onPressed: (){
       widget.onClearHistory();
      Navigator.pop(context);
      Navigator.pop(context);
      }, child:Text("Clear", style: TextStyle(color: 
      Theme.of(context).brightness==Brightness.dark?
      Colors.white: Colors.black
      ),)),
      TextButton(onPressed: (){
        Navigator.pop(context);
        Navigator.pop(context);
      }, child: Text('Cancel', style: TextStyle(
        color: Theme.of(context).brightness==Brightness.dark?
        Colors.white: Colors.black
      ),))
        ],
      ),
      );
          });
  
        }
    
        else if (index == 2) {
        showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Help"),
          content: SizedBox(
            width: double.maxFinite,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("AC", style: TextStyle(fontWeight: FontWeight.bold,)),
                  Text("Clears the current input and result.\n"),
      
                  Text("DEL", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text("Deletes the last entered character.\n"),
      
                  Text("History icon (top left)", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text("View past calculations. Tap any entry to reuse it.\n"),
      
                  Text("More icon (top right)", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text("Choose theme, clear saved history, or view this help menu.\n"),
      
                  Text("Basic operators", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text("+  −  X  ÷  are the basic arithmetic operations.\n"),
      
                  Text("Syntax Error", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text("Shown when the entered expression is invalid (e.g. incomplete or malformed)."),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
      Navigator.pop(context);
      Navigator.pop(context);
              } ,
              
              child: Text("Got it",
              style: TextStyle(
        color: Theme.of(context).brightness==Brightness.dark?
        Colors.white: Colors.black
      ),
              ),
            ),
          ],
        );
      },
        );
      }
        
      
      },
        );
      } ,itemCount:icon.length);
        
        }
      ),
    );
  }
}