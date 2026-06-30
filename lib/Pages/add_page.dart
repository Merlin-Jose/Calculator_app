import 'package:flutter/material.dart';
import 'search_page.dart';

class AddPage extends StatelessWidget {
  AddPage({super.key});

  final TextEditingController num1 = TextEditingController();
  final TextEditingController num2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculator"),
        backgroundColor: Colors.teal,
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

                double ans = a + b;

                showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text("Addition"),
                        content: Text("Result = $ans"),
                      );
                    });

              },

              child: const Text("Addition"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => SearchPage()));

              },

              child: const Text("Next Page"),
            )

          ],
        ),
      ),
    );
  }
}