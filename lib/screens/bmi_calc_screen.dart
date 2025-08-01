import 'dart:developer';

import 'package:flutter/material.dart';

class BmiCalcScreen extends StatefulWidget {
  const BmiCalcScreen({super.key});

  @override
  State<BmiCalcScreen> createState() => _BmiCalcScreenState();
}

class _BmiCalcScreenState extends State<BmiCalcScreen> {
  TextEditingController weightController = TextEditingController();
  TextEditingController heightController = TextEditingController();
  double result = 0;
  bool isValidated = false;

  void validate() {
    if (weightController.text.isNotEmpty && heightController.text.isNotEmpty) {
      isValidated = true;
    } else {
      isValidated = false;
    }
    setState(() {});
  }

  Text index(double result) {
    if (result < 18.5) {
      return Text("Underweight", style: TextStyle(fontSize: 24, color: Colors.blue));
    } else if (result >= 18.5 && result <= 24.9) {
      return Text("Normal", style: TextStyle(fontSize: 24, color: Colors.green));
    } else if (result >= 25 && result <= 29.9) {
      return Text("Overweight", style: TextStyle(fontSize: 24, color: Colors.orange));
    } else if (result >= 30) {
      return Text("Obese", style: TextStyle(fontSize: 24, color: Colors.red));
    } else {
      return Text("Invalid", style: TextStyle(fontSize: 24, color: Colors.grey));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('BMI Calc'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          children: [
            TextField(
              onChanged: (v) {
                validate();
              },
              controller: weightController,
              decoration: InputDecoration(
                labelText: "Weight in Kgs",
                hintText: "Enter your Weight in Kgs",
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 10),
            TextField(
              onChanged: (v) {
                log("from heightController" + v);
                validate();
              },
              controller: heightController,
              decoration: InputDecoration(
                labelText: "Height in Meters",
                hintText: "Enter your Height in Meters",
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: isValidated
                  ? () {
                      double wt = double.tryParse(weightController.text) ?? 0;
                      double ht = double.tryParse(heightController.text) ?? 0;
                      if (wt > 0 && ht > 0) {
                        result = wt / (ht * ht);
                      } else {
                        result = 0;
                      }
                      setState(() {});
                    }
                  : null,
              child: Text('Calculate'),
            ),
            SizedBox(height: 20),
            Text(
              'Result: ${result.toStringAsFixed(2)}',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 35),
            ),
            if (result > 0) index(result),
          ],
        ),
      ),
    );
  }
}