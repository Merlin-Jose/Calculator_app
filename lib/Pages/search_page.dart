import 'package:flutter/material.dart';
import 'add_page.dart';

class SearchPage extends StatelessWidget {
  SearchPage({super.key});

  final TextEditingController num1 = TextEditingController();
  final TextEditingController num2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("More Operations"),
        backgroundColor: Colors.orange,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: num1,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "First Number",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: num2,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Second Number",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(

              onPressed: () {

                double a = double.parse(num1.text);
                double b = double.parse(num2.text);

                double ans = a - b;

                showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text("Subtraction"),
                        content: Text("Result = $ans"),
                      );
                    });

              },

              child: const Text("Subtraction"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(

              onPressed: () {

                double a = double.parse(num1.text);
                double b = double.parse(num2.text);

                double ans = a * b;

                showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text("Multiplication"),
                        content: Text("Result = $ans"),
                      );
                    });

              },

              child: const Text("Multiplication"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(

              onPressed: () {

                double a = double.parse(num1.text);
                double b = double.parse(num2.text);

                double ans = a / b;

                showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text("Division"),
                        content: Text("Result = $ans"),
                      );
                    });

              },

              child: const Text("Division"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(

              onPressed: () {

                double a = double.parse(num1.text);
                double b = double.parse(num2.text);

                bool ans = a > b;

                showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text("Greater Than"),
                        content: Text(ans.toString()),
                      );
                    });

              },

              child: const Text("Greater Than"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(

              onPressed: () {

                double a = double.parse(num1.text);
                double b = double.parse(num2.text);

                bool ans = a < b;

                showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text("Less Than"),
                        content: Text(ans.toString()),
                      );
                    });

              },

              child: const Text("Less Than"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(

              onPressed: () {

                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => AddPage()));

              },

              child: const Text("Back"),
            )

          ],
        ),
      ),
    );
  }
}