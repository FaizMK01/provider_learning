import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
//import 'package:provider/provider.dart';
import 'package:test_project/provider_eg1/counter_provider.dart';
import 'package:test_project/provider_eg1/screen2.dart';

class Screen1 extends StatefulWidget {
  const Screen1({super.key});

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> {
  @override
  Widget build(BuildContext context) {
    CounterProvider provider = Provider.of<CounterProvider>(context);
    return Scaffold(
      
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          provider.incrementValue();
        },
        child: Icon(Icons.ad_units),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(child: Text(provider.count.toString())),
            ElevatedButton(onPressed: (){
              Navigator.push(
              context,
              (MaterialPageRoute(
                builder: (context) => Screen2(counterValue: provider.count),
              )),
            );
            }, child: Text("Next"))
          ],
        ),
      )
    );
  }
}
