import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  String title = "";
  int counter = 0;
  TextEditingController number1 = TextEditingController();
  TextEditingController number2 = TextEditingController();
  double total = 0;

  @override
  void initState() {
    title = "Welcome to HomePage";
    number1.text = "0";
    number2.text = "0";
    super.initState();
  }

  void handleaddition() {
    setState(() {
      total = double.parse(number1.text) + double.parse(number2.text);
    });
  }

  void handleSub() {
    setState(() {
      total = double.parse(number1.text) - double.parse(number2.text);
    });
  }

  void handleMul() {
    setState(() {
      total = double.parse(number1.text) * double.parse(number2.text);
    });
  }

  //handle
  void handlebuttonClick() {
    setState(() {
      counter += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(child: Text(title)),
          Center(child: Text("$counter")),
          ElevatedButton(
            onPressed: () {
              handlebuttonClick();
            },
            child: Text("Increment counter"),
          ),

          SizedBox(height: 20),
          TextField(controller: number1),
          SizedBox(height: 20),
          TextField(controller: number2),
          ElevatedButton(
            onPressed: () {
              handleaddition();
            },
            child: Text("Addition"),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              handleSub();
            },
            child: Text("Subtraction"),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              handleMul();
            },
            child: Text("Multiplication"),
          ),
          Text("Total is $total"),
        ],
      ),
    );
  }
}
