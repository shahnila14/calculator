import 'package:flutter/material.dart';
import 'dart:async';
class CursorPage extends StatefulWidget {
  const CursorPage({super.key});

  @override
  State<CursorPage> createState() => _CursorPageState();
}

class _CursorPageState extends State<CursorPage> {

  bool _showCursor= true;
  Timer? _cursorTimer;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  _cursorTimer=Timer.periodic(Duration(milliseconds: 500),
   (timer){
    setState(() {
      _showCursor=!_showCursor;
    });
   });
  }
  @override
  Widget build(BuildContext context) {
    return Text(
      _showCursor ?'|':'',style: TextStyle(fontSize: 50),

    );
  }
}