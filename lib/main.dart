import 'package:flutter/material.dart';

void main() {
  runApp(const BasicCalc());
}

class BasicCalc extends StatelessWidget {
  const BasicCalc({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: CalcScreen());
  }
}

class CalcScreen extends StatefulWidget {
  const CalcScreen({super.key});

  @override
  State<CalcScreen> createState() {
    return ScreenCalc();
  }
}

class ScreenCalc extends State<CalcScreen> {
  //variable:
  //output will be taken as string!

  String output = '0';
  String internalop = '0'; //internal output

  //user input(numbers mein)

  double n1 = 0;
  double n2 = 0;

  String operand = ''; //variable for operator

  buttonClick(String buttonText) {
    if (buttonText == 'C') {
      internalop = '0';
      n1 = 0;
      n2 = 0;
      operand = ''; //variable
    } else if (buttonText == '+' ||
        buttonText == '-' ||
        buttonText == '*' ||
        buttonText == '/') {
      n1 = double.parse(output);
      operand = buttonText;
      internalop = '0';
    } else if (buttonText == '=') {
      n2 = double.parse(output); //Calculations...

      switch (operand) {
        case '+':
          internalop = (n1 + n2).toString();
          break;

        case '-':
          internalop = (n1 - n2).toString();
          break;

        case '/':
          internalop = (n1 / n2).toString();
          break;

        case '*':
          internalop = (n1 * n2).toString();
          break;
      }

      n1 = 0;
      n2 = 0;
      operand = '';
    } else {
      internalop += buttonText;
    }

    setState(() {
      output = double.parse(internalop).toStringAsFixed(4);
    });
  }

  @override
  Widget build(BuildContext context) {
    //override build function

    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        title: const Text("Calculator", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueGrey,
      ),

      body: Column(
        children: [
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
            child: Text(
              output,
              style: const TextStyle(color: Colors.white, fontSize: 50),
            ),
          ),

          const Expanded(child: Divider(color: Colors.blueGrey)),

          Column(
            children: [
              Row(
                //Row1
                children: [
                  buildButton("7", Colors.green),
                  buildButton("8", Colors.green),
                  buildButton("9", Colors.green),
                  buildButton("/", Colors.orange),
                ],
              ),
              Row(
                //Row2
                children: [
                  buildButton("4", Colors.green),
                  buildButton("5", Colors.green),
                  buildButton("6", Colors.green),
                  buildButton("*", Colors.orange),
                ],
              ),

              Row(
                //Row3
                children: [
                  buildButton("1", Colors.green),
                  buildButton("2", Colors.green),
                  buildButton("3", Colors.green),
                  buildButton("-", Colors.orange),
                ],
              ),

              Row(
                //Row4
                children: [
                  buildButton(".", const Color.fromARGB(255, 242, 153, 182)),
                  buildButton("0", Colors.green),
                  buildButton("C", const Color.fromARGB(255, 242, 153, 182)),
                  buildButton("+", Colors.orange),
                ],
              ),

              Row(children: [buildButton('=', Colors.orange)]),
            ],
          ),
        ],
      ),
    );
  }

  //Button Widget:

  Widget buildButton(String butttonText, Color buttonColor) {
    return Expanded(
      //buildin Widget(Expanded)
      child: Container(
        margin: const EdgeInsets.all(8), //margin from all sides
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(24),
            backgroundColor: buttonColor,
            shape: RoundedRectangleBorder(
              ////button shape
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: () {
            buttonClick(butttonText);
          },
          child: Text(
            butttonText,
            style: const TextStyle(fontSize: 24, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
