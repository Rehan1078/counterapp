
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/calculatorprovider.dart';
import '../widgets/CustomButton.dart';

class Calculatorpage extends StatelessWidget {
  const Calculatorpage({super.key});

  @override
  Widget build(BuildContext context) {
    final cal_provider = Provider.of<Calculatorprovider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            SizedBox(height: 20,),
            Container(
              width: 380,
              height: 400,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border(),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    cal_provider.input,
                    style: TextStyle(
                      fontSize: 28,
                      color: Colors.black54,
                    ),
                  ),
                  Consumer<Calculatorprovider>(
                    builder: (context,myobj,child){
                      return  Text(
                        cal_provider.result,
                        style: TextStyle(
                          fontSize: 48,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },

                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CalculatorButton(
                  buttonText: "7",
                  buttonColor: Colors.black,
                  onTap: () {
                    cal_provider.addDigital("7");
                  },
                ),
                CalculatorButton(
                  buttonText: "8",
                  buttonColor: Colors.black,
                  onTap: () {
                    cal_provider.addDigital("8");
                  },
                ),
                CalculatorButton(
                  buttonText: "9",
                  buttonColor: Colors.black,
                  onTap: () {
                    cal_provider.addDigital("9");
                  },
                ),
                CalculatorButton(
                  buttonText: "%",
                  buttonColor: Colors.grey,
                  onTap: () {
                    cal_provider.addOperator("%");
                  },
                ),
                CalculatorButton(
                  buttonText: "←",
                  buttonColor: Colors.grey,
                  onTap: () {
                    cal_provider.removeLast();
                  },
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CalculatorButton(
                  buttonText: "4",
                  buttonColor: Colors.black,
                  onTap: () {
                    cal_provider.addDigital("4");
                  },
                ),
                CalculatorButton(
                  buttonText: "5",
                  buttonColor: Colors.black,
                  onTap: () {
                    cal_provider.addDigital("5");
                  },
                ),
                CalculatorButton(
                  buttonText: "6",
                  buttonColor: Colors.black,
                  onTap: () {
                    cal_provider.addDigital("6");
                  },
                ),
                CalculatorButton(
                  buttonText: "÷",
                  buttonColor: Colors.grey,
                  onTap: () {
                    cal_provider.addOperator("÷");
                  },
                ),
                CalculatorButton(
                  buttonText: "×",
                  buttonColor: Colors.grey,
                  onTap: () {
                    cal_provider.addOperator("×");
                  },
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CalculatorButton(
                  buttonText: "1",
                  buttonColor: Colors.black,
                  onTap: () {
                    cal_provider.addDigital("1");
                  },
                ),
                CalculatorButton(
                  buttonText: "2",
                  buttonColor: Colors.black,
                  onTap: () {
                    cal_provider.addDigital("2");
                  },
                ),
                CalculatorButton(
                  buttonText: "3",
                  buttonColor: Colors.black,
                  onTap: () {
                    cal_provider.addDigital("3");
                  },
                ),
                CalculatorButton(
                  buttonText: "+",
                  buttonColor: Colors.grey,
                  onTap: () {
                    cal_provider.addOperator("+");
                  },
                ),
                CalculatorButton(
                  buttonText: "-",
                  buttonColor: Colors.grey,
                  onTap: () {
                    cal_provider.addOperator("-");
                  },
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CalculatorButton(
                  buttonText: "C",
                  buttonColor: Colors.black,
                  onTap: () {
                    cal_provider.clear();
                  },
                ),
                CalculatorButton(
                  buttonText: "0",
                  buttonColor: Colors.black,
                  onTap: () {
                    cal_provider.addDigital("0");
                  },
                ),
                CalculatorButton(
                  buttonText: ".",
                  buttonColor: Colors.black,
                  onTap: () {
                    cal_provider.addDecimal();
                  },
                ),
                SizedBox(
                  width: 140,
                  height: 80,
                  child: TextButton(
                    onPressed: () {
                      cal_provider.calculate();
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.deepOrangeAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          8,
                        ),
                      ),
                    ),
                    child: Text(
                      "=",
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
