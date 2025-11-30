import 'package:first_flutter_app/calc_button_widget.dart';
import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String result = '';
  int firstNumber = 0;
  int secondNumber = 0;
  bool isOperationClicked = false;
  String action = '';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              alignment: Alignment.centerRight,
              margin: EdgeInsets.all(20),
              child: Text('$result', style: TextStyle(fontSize: 70)),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CalcScreenWidget(
                  text: 'C',
                  color: Colors.grey,
                  onTap: () {
                    setState(() {
                      result = '';
                    });
                  },
                ),
                CalcScreenWidget(text: '±', color: Colors.grey),
                CalcScreenWidget(text: '%', color: Colors.grey),
                CalcScreenWidget(
                  text: '÷',
                  color: Colors.orange,
                  textColor: Colors.white,
                  onTap: () {
                    action = '÷';
                    firstNumber = int.parse(result);
                    isOperationClicked = true;
                    result = '';
                    setState(() {});
                  },
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CalcScreenWidget(
                  text: '7',
                  onTap: () {
                    setState(() {
                      result += '7';
                    });
                  },
                ),
                CalcScreenWidget(
                  text: '8',
                  onTap: () {
                    setState(() {
                      result += '8';
                    });
                  },
                ),
                CalcScreenWidget(
                  text: '9',
                  onTap: () {
                    setState(() {
                      result += '9';
                    });
                  },
                ),
                CalcScreenWidget(
                  text: '×',
                  color: Colors.orange,
                  textColor: Colors.white,
                  onTap: () {
                    action = '×';
                    firstNumber = int.parse(result);
                    isOperationClicked = true;
                    result = '';
                    setState(() {});
                  },
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CalcScreenWidget(
                  text: '4',
                  onTap: () {
                    setState(() {
                      result += '4';
                    });
                  },
                ),
                CalcScreenWidget(
                  text: '5',
                  onTap: () {
                    setState(() {
                      result += '5';
                    });
                  },
                ),
                CalcScreenWidget(
                  text: '6',
                  onTap: () {
                    setState(() {
                      result += '6';
                    });
                  },
                ),
                CalcScreenWidget(
                  text: '-',
                  color: Colors.orange,
                  textColor: Colors.white,
                  onTap: () {
                    action = '-';
                    firstNumber = int.parse(result);
                    isOperationClicked = true;
                    result = '';
                    setState(() {});
                  },
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CalcScreenWidget(
                  text: '1',
                  onTap: () {
                    setState(() {
                      result += '1';
                    });
                  },
                ),
                CalcScreenWidget(
                  text: '2',
                  onTap: () {
                    setState(() {
                      result += '2';
                    });
                  },
                ),
                CalcScreenWidget(
                  text: '3',
                  onTap: () {
                    setState(() {
                      result += '3';
                    });
                  },
                ),
                CalcScreenWidget(
                  text: '+',
                  color: Colors.orange,
                  textColor: Colors.white,
                  onTap: () {
                    action = '+';
                    firstNumber = int.parse(result);
                    isOperationClicked = true;
                    result = '';
                    setState(() {});
                  },
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CalcScreenWidget(
                  width: 198.0,
                  text: '0',
                  onTap: () {
                    setState(() {
                      result += '0';
                    });
                  },
                ),
                CalcScreenWidget(text: '.', onTap: () {}),
                CalcScreenWidget(
                  text: '=',
                  color: Colors.orange,
                  textColor: Colors.white,
                  onTap: () {
                    if (isOperationClicked) {
                      switch (action) {
                        case '+':
                          secondNumber = int.parse(result);
                          result = (firstNumber + secondNumber).toString();
                          break;
                        case '×':
                          secondNumber = int.parse(result);
                          result = (firstNumber * secondNumber).toString();
                          break;
                        case '-':
                          secondNumber = int.parse(result);
                          result = (firstNumber - secondNumber).toString();
                          break;
                        case '÷':
                          secondNumber = int.parse(result);
                          result = (firstNumber / secondNumber).toString();
                          break;
                      }
                    }
                    setState(() {});
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
