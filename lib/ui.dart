import 'package:calculator/ScientificPage/scientific.dart';
import 'package:calculator/animation.dart';
import 'package:calculator/button.dart';
import 'package:calculator/history.dart';
import 'package:calculator/sign_diff.dart';
import 'package:calculator/theme_page/theme.dart';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math' as math;
class CalcuPage extends StatefulWidget {
  const CalcuPage({super.key});

  @override
  State<CalcuPage> createState() => _CalcuPageState();
}

class _CalcuPageState extends State<CalcuPage> {
  bool isScientific=false;
  bool isDegreeMode = true;
  bool isInverseMode=false;
  String evaluateInverseTrig(String expression) {
  final pattern = RegExp(r'(asin|acos|atan)\(([^()]*)\)');
  return expression.replaceAllMapped(pattern, (match) {
    String func = match.group(1)!;
    double arg = double.parse(match.group(2)!);

    double resultRad;
    if (func == 'asin') {
      resultRad = math.asin(arg);
    } else if (func == 'acos') {
      resultRad = math.acos(arg);
    } else {
      resultRad = math.atan(arg);
    }

    double result = isDegreeMode ? resultRad * 180 / math.pi : resultRad;
    return result.toString();
  });
}


     String autocloseParenthesis(String expression){
      int openCount='('.allMatches(expression).length;
      int closeCount=')'.allMatches(expression).length;
      int missing =openCount-closeCount;
      if (missing>0) {
        expression +=")" *missing;
      }
      return expression;
     }
  String convertDegreesToRadian(String expression) {
  final pattern = RegExp(r'(sin|cos|tan)\(([^()]*)\)');
  return expression.replaceAllMapped(pattern, (match) {
    String func = match.group(1)!;
    String arg = match.group(2)!;
    return '$func(($arg)*3.14159265359/180)';
  });
}

int factorial(int n){
  if (n<=1) return 1;
  int result =1;
  for (int i = 2; i <=n; i++) {
    result *=i;
  }
 return result;
}

String evaluateLogFunctions(String expression) {
  final logPattern = RegExp(r'log\(([^()]*)\)');
  expression = expression.replaceAllMapped(logPattern, (match) {
    double arg = double.parse(match.group(1)!);
    double result = math.log(arg) / math.ln10; // log base 10
    return result.toString();
  });

  final lnPattern = RegExp(r'ln\(([^()]*)\)');
  expression = expression.replaceAllMapped(lnPattern, (match) {
    double arg = double.parse(match.group(1)!);
    double result = math.log(arg); // natural log
    return result.toString();
  });

  return expression;
}

void appendDigit(String digit) {
  setState(() {
    if (input.isNotEmpty && (input.endsWith('π') || input.endsWith(')' )||input.endsWith('e'))) {
      input += 'X';
    }
    input += digit;
  });
}

 String evaluateFactorials(String expression){
final pattern=RegExp(r'(\d+)!');
return expression.replaceAllMapped(pattern, (match){
  int n= int.parse(match.group(1)!);
  return factorial(n).toString();
});
  }
String _formatWithCommas(String expression) {
  final numberPattern = RegExp(r'\d+(\.\d+)?');
  return expression.replaceAllMapped(numberPattern, (match) {
    String numStr = match.group(0)!;
    List<String> parts = numStr.split('.');
    String wholePart = parts[0];
    String decimalPart = parts.length > 1 ? '.${parts[1]}' : '';

    String reversed = wholePart.split('').reversed.join('');
    String withCommas = '';
    for (int i = 0; i < reversed.length; i++) {
      if (i != 0 && i % 3 == 0) withCommas += ',';
      withCommas += reversed[i];
    }
    withCommas = withCommas.split('').reversed.join('');

    return withCommas + decimalPart;
  });
}

  int _lastNumberStartIndex(String value) {
  int i = value.length;
  while (i > 0 &&
      (RegExp(r'[0-9.]').hasMatch(value[i - 1]))) {
    i--;
  }
  return i;
}
  var input = "";
  var output = "";
  List<String> history = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  
loadHistory();
  }
  Future <void> loadHistory() async{
  final prefs= await SharedPreferences.getInstance();
  setState(() {
    history=prefs.getStringList('calc_history') ??[];
  });
  }
Future <void> saveHistory() async {
  
  final prefs=await SharedPreferences.getInstance();
  await prefs.setStringList('calc_history', history);

}

Future <void>clearHistory() async{
  setState(() {
    history.clear();
  });
  final prefs= await SharedPreferences.getInstance();
  await prefs.remove('calc_history');
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
  
         leading: IconButton(
       icon:  Icon(Icons.history,
       size: 32,),
  
      onPressed:() async {
        final selected= await Navigator.push(
          context,MaterialPageRoute(builder: (context)
          =>HistoryPage(history:    history,onClear: clearHistory,)
        )
        );
        if (selected!=null){
          setState(() {
            input=selected;
          });
          
        }
      }
    
      ),
      
     actions: [PopupMenuButton(color: Theme.of(context).brightness==Brightness.dark?
     Colors.black:Colors.white,
      shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(24))),

      borderRadius: 
     BorderRadius.circular(150),
      icon: Expanded(child: Icon(Icons.more_vert,
      
      size: 33,)),
      itemBuilder:(context)=>[
        
        PopupMenuItem(
          
          child: SizedBox(height: 180,width: 145,
              child: ThemePage(onClearHistory: clearHistory)),
          )
      ] )
  ]),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
             
              Expanded(
                flex: 0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
        
                                  FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerRight,
          child: 
            input.isEmpty?
        
            CursorPage():
         buildStyledInput(context,_formatWithCommas(input), ),
        ),
        SizedBox(height: 20,),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerRight,
          child: Text(
            _formatWithCommas(output),
            style: const TextStyle( fontSize: 40,
           fontFamily: 'sans-serif-condensed',
            color: Color.fromARGB(255, 167, 59, 59)),
          ),
        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     IconButton(onPressed: (){
        
           setState(() {
             isScientific=!isScientific;
           });
           WidgetsBinding.instance.addPostFrameCallback((_){
            setState(() {
              
            });
           });
              }, icon: Icon(isScientific?
               Icons.functions: Icons.calculate)),
               if(isScientific)
                Expanded(flex: 2,
                  child:ScientificCalculator(onInput: (value){
        setState(() {
          if (input.isNotEmpty &&
                RegExp(r'[0-9)πe]$').hasMatch(input) &&
                value != '^' &&
                value != '!') {
              input += 'X';
            }
          input +=value;
          
          output='';
        },
        );              },
                  onToggleDegRad: (){
                    setState(() {
                      isDegreeMode=!isDegreeMode;
                    });
                  },
                  isDegreeMode: isDegreeMode,
                  onToggleInv: (){
                    setState(() {
                    isInverseMode=!isInverseMode;
                    });
                  },
                  isInverseMode: isInverseMode,
                  )),
                  
                             Expanded(
                      child: Row(
                        children: [
                          MyButton(
                            title: "AC",
                           type: ButtonType.scientific, 
                            onPress: () {
                              input = "";
                              output = "";
                              setState(() {});
                            },
                          ),
                         MyButton(
          title: "( )",
         type: ButtonType.scientific, 
          onPress: () {
           setState(() {
          int openCount='('.allMatches(input).length;
          int closeCount=')'.allMatches(input).length;
          if (openCount>closeCount) {
            input += ')';
            
          }
          else {
            input+='(';
          }
           });
          },
        ),
                        MyButton(
          title: "%",
            type: ButtonType.scientific, 
          onPress: () {
            if (input.isEmpty) return;
        
            int start = _lastNumberStartIndex(input);
            String beforeNumber = input.substring(0, start);
            String lastNumber = input.substring(start);
        
            if (lastNumber.isEmpty) return;
        
            double? value = double.tryParse(lastNumber);
            if (value == null) return;
        
            double percentValue = value / 100;
            String percentStr = percentValue == percentValue.toInt()
          ? percentValue.toInt().toString()
          : percentValue.toString();
        
            setState(() {
        input = beforeNumber + percentStr;
            });
          },
        ),
                          MyButton(
                            title: "÷",
                   type: ButtonType.scientific,  
                            onPress: () {
                              input += "÷";
                              output = "";
                              setState(() {});
                            },
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          MyButton(
                            title: "7",
                             type: ButtonType.number,
                            onPress: () {
                              appendDigit('7');
                            },
                          ),
                          MyButton(
                            title: "8",
                             type: ButtonType.number,
                            onPress: () {
                             appendDigit('8');
                            },
                          ),
                          MyButton(
                            title: "9",
                            type: ButtonType.number,
                            onPress: () {
                              appendDigit('9');
                            },
                          ),
                          MyButton(
                            title: "X",
                             type: ButtonType.scientific, 
         
                            onPress: () {
                              input += "X";
                              setState(() {});
                            },
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          MyButton(
                            title: "4",
                             type: ButtonType.number,
                            onPress: () {
                            appendDigit('4');
                            },
                          ),
                          MyButton(
                            title: "5",
                            type: ButtonType.number,
                            onPress: () {
                             appendDigit('5');
                            },
                          ),
                          MyButton(
                            title: "6",
                            type: ButtonType.number,
                            onPress: () {
                             appendDigit('6');
                            },
                          ),
                          MyButton(
                            title: "−",
                 type: ButtonType.scientific, 
                            onPress: () {
                              input += "-";
                              setState(() {});
                            },
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          MyButton(
                            title: "1",
                             type: ButtonType.number,
                            onPress: () {
                              appendDigit('1');
                            },
                          ),
                          MyButton(
                            title: "2",
                           type: ButtonType.number,
                            onPress: () {
                             appendDigit('2');
                            },
                          ),
                          MyButton(
                            title: "3",
                            type: ButtonType.number,
                            onPress: () {
                            appendDigit('3');
                            },
                          ),
                          MyButton(
                            title: "+",
                       type: ButtonType.scientific, 
                            onPress: () {
                              input += "+";
                              setState(() {});
                            },
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          MyButton(
                            title: "0",
                            type: ButtonType.number,
                            onPress: () {
                             appendDigit('0');
                            },
                          ),
                          MyButton(
                            title: ".",
                          type: ButtonType.number, 
                            onPress: () {
                              input += ".";
                              setState(() {});
                            },
                          ),
                          MyButton(
                            title: "DEL",
                             type: ButtonType.number, 
                            onPress: () {
                              if (input.isNotEmpty) {
                                input = input.substring(0, input.length - 1);
                              }
                              setState(() {});
                            },
                          ),
                          MyButton(
                            title: "=",
                          type: ButtonType.operatorBtn, 
                            onPress: () {
                              equalPress();
                              setState(() {});
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
void equalPress() async {
  try{
 String finalInput = input;
 finalInput=finalInput.replaceAll('√', 'sqrt(');
 finalInput=finalInput.replaceAll('e', '2.71828182846');
 finalInput=finalInput.replaceAll('π', '3.14159265359');
  finalInput = finalInput.replaceAll("X", "*").
  replaceAll('÷','/') ;
 
finalInput=evaluateFactorials(finalInput);
  finalInput=autocloseParenthesis(finalInput);
   finalInput=evaluateInverseTrig(finalInput);
   finalInput=evaluateLogFunctions(finalInput);
   
if (isDegreeMode) {
  finalInput=convertDegreesToRadian(finalInput);
}
  Parser p = Parser();
  Expression expression = p.parse(finalInput);
  ContextModel contextModel = ContextModel();
  double eval = expression.evaluate(EvaluationType.REAL, contextModel);

  if (eval == eval.toInt()) {
    output = eval.toInt().toString();
  } else {
    output = eval.toString();
  }
   history.insert(0, "$input = $output");
   await saveHistory();
  
  }
 catch (e){
setState(() {
if (input.contains('÷0')|| input.contains('÷ 0')) {
  output='Cannot divide by 0';

}
else {output='syntax error';}
});
 }
}
}