import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  @override
  CalculatorScreenState createState() => CalculatorScreenState();
}

class CalculatorScreenState extends State<CalculatorScreen> {
  TextEditingController firstController = TextEditingController();
  TextEditingController secondController = TextEditingController();

  double result = 0;
  bool erorr = false;

  double get firstValue => double.tryParse(firstController.text) ?? 0;
  double get secondValue => double.tryParse(secondController.text) ?? 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Title', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: firstController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Число 1" ,
                      labelStyle: TextStyle(color: Colors.black),
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: const Color.fromARGB(255, 194, 193, 193),
                    ),
                  ),
                ),

                const SizedBox(width: 70),

                Expanded(
                  child: TextField(
                    controller: secondController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Число 2",
                      border: OutlineInputBorder(),
                      labelStyle: TextStyle(color: Colors.black),
                      filled: true,
                      fillColor: Color.fromARGB(255, 194, 193, 193),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 16),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              

              child: Text(
                erorr ? 'На 0 делить нельзя!' : 'Результат: $result',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: erorr ? Colors.red : Colors.black,
                ),
              ),
            ),

            SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 194, 193, 193),
                    shape: RoundedRectangleBorder(
                     borderRadius: BorderRadius.circular(0),
                    ),
                  ),
                  onPressed: () {
                    setState(() {
                      result = firstValue + secondValue;
                      erorr = false;
                    });
                  },
                  child: Text(
                    '+',
                    style: TextStyle(fontSize: 24, color: Colors.black),
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 194, 193, 193),
                    shape: RoundedRectangleBorder(
                     borderRadius: BorderRadius.circular(0),
                    ),
                  ),
                  onPressed: () {
                    setState(() {
                      result = firstValue - secondValue;
                      erorr = false;
                    });
                  },
                  child: Text(
                    '-',
                    style: TextStyle(fontSize: 24, color: Colors.black),
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 194, 193, 193),
                    shape: RoundedRectangleBorder(
                     borderRadius: BorderRadius.circular(0),
                    ),
                  ),
                  onPressed: () {
                    setState(() {
                      result = firstValue * secondValue;
                      erorr = false;
                    });
                  },
                  child: Text(
                    '×',
                    style: TextStyle(fontSize: 24, color: Colors.black),
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 194, 193, 193),
                    shape: RoundedRectangleBorder(
                     borderRadius: BorderRadius.circular(0),
                    ),
                  ),
                  onPressed: () {
                    setState(() {
                      if (secondValue != 0) {
                        result = firstValue / secondValue;
                      } else {
                        result = 0;
                        erorr = true;
                      }
                    });
                  },
                  child: Text(
                    '÷',
                    style: TextStyle(fontSize: 24, color: Colors.black),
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
