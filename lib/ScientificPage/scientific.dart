import 'package:calculator/button.dart';
import 'package:flutter/material.dart';

class ScientificCalculator extends StatelessWidget {
  final Function(String) onInput;
  final bool isDegreeMode;

  final VoidCallback onToggleDegRad;
  final VoidCallback onToggleInv;
   final bool isInverseMode;
  const ScientificCalculator({super.key,
  required this.isDegreeMode,
  required this.onToggleDegRad
,
required this.isInverseMode,
required this.onToggleInv
  , required this.onInput});

  @override
  Widget build(BuildContext context) {
    return Expanded(flex: 3,
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  MyButton(title: isInverseMode? 'sin⁻¹':'sin',
                  type: ButtonType.scientific,
                   onPress: ()=>
                   onInput(isInverseMode ? 'asin(': 'sin(')
                  ),
                  MyButton(title: isInverseMode? 'cos⁻¹': 'cos',
                  
                  type: ButtonType.scientific,
                   onPress: (){
                    onInput(isInverseMode? 'acos(': 'cos(');
                  }),
                  MyButton(title:isInverseMode? 'tan⁻¹':'tan',
                
                  type: ButtonType.scientific,
                   onPress: (){
                 
                  onInput(isInverseMode? 'atan(': 'tan(');
                  }),
                  MyButton(title: isDegreeMode? 'Deg': 'Rad',
                 type: ButtonType.scientific,
                  onPress: onToggleDegRad,
                  
                  ),
                ],
              ),
        
            ),
            Expanded(
              child: Row(children: [
                MyButton(title: '^', 
                type: ButtonType.scientific,
                onPress: 
                (){
                  onInput('^');
                }),
                MyButton(title: 'π', 
                type: ButtonType.scientific,
                onPress:(){
                  onInput('π');
        
                } ),
                MyButton(title: '!',
                type: ButtonType.scientific, onPress: (){
                 onInput('!');
                }),
                MyButton(title: '√',
                type: ButtonType.scientific,
                 onPress:(){
                   onInput('√');
                }),
              ],),
        
            )
            ,
            Expanded(
              child: Row(children: [
                MyButton(title: 'Inv',   
        type: ButtonType.scientific,
                onPress:    onToggleInv
                ),
                 MyButton(title: 'log', type: ButtonType.scientific,
                 onPress: (){
                  onInput('log(');
                }),
                 MyButton(title: 'e', type: ButtonType.scientific,
                 onPress: (){
                   onInput('e');
                }),
                 MyButton(title: 'ln',type: ButtonType.scientific,
                  onPress: (){
                   onInput('ln(');
                }),
              ],),
            )
          ],
        ),
      ),
    );
  }
}