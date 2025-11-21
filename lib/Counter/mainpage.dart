import 'package:counterapp/Counter/counterprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Mainpage extends StatelessWidget {
  const Mainpage({super.key});
  @override
  Widget build(BuildContext context) {
    final counter = Provider.of<CounterProvider>(context,listen: true);
    return Scaffold(
      body: Center(
        child: Text(
          counter.value.toString(),
          style: TextStyle(fontSize: 20, color: Colors.black),
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          TextButton(
            onPressed: () {
              counter.increment();
            },
            child: Icon(Icons.add, color: Colors.black),
          ),
          SizedBox(height: 5),
          ElevatedButton(
            onPressed: () {
              counter.decrement();
            },
            child: Icon(Icons.minimize, color: Colors.black),
          ),
        ],
      ),
    );
  }
}
