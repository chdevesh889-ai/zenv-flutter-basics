import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Calculator(),
    ),
  );
}

class Calculator extends StatefulWidget {
  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  TextEditingController first = TextEditingController();
  TextEditingController second = TextEditingController();

  String result = '0';

  void calculate(String op) {
    double? a = double.tryParse(first.text);
    double? b = double.tryParse(second.text);

    setState(() {
      if (a == null || b == null) {
        result = 'Enter valid numbers';
      } else if (op == '+') {
        result = (a + b).toString();
      } else if (op == '-') {
        result = (a - b).toString();
      } else if (op == '*') {
        result = (a * b).toString();
      } else if (op == '/') {
        if (b == 0) {
          result = 'Cannot divide by zero';
        } else {
          result = (a / b).toString();
        }
      }
    });
  }

  void clear() {
    setState(() {
      first.clear();
      second.clear();
      result = '0';
    });
  }

  @override
  void dispose() {
    first.dispose();
    second.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Basic Calculator'),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: first,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Enter first number',
              ),
            ),

            TextField(
              controller: second,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Enter second number',
              ),
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => calculate('+'),
                  child: Text('+'),
                ),
                ElevatedButton(
                  onPressed: () => calculate('-'),
                  child: Text('-'),
                ),
                ElevatedButton(
                  onPressed: () => calculate('*'),
                  child: Text('*'),
                ),
                ElevatedButton(
                  onPressed: () => calculate('/'),
                  child: Text('/'),
                ),
              ],
            ),

            SizedBox(height: 20),

            Text(
              'Result: $result',
              style: TextStyle(fontSize: 25),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: clear,
              child: Text('Clear'),
            ),
          ],
        ),
      ),
    );
  }
}