import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_project/provider_eg2/list_provider.dart';
import 'package:test_project/provider_eg2/screen2.dart';

class Screen1Eg2 extends StatelessWidget {
  const Screen1Eg2({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ListProvider>(
      builder: (context, value, child) {
        return Scaffold(
          body: Column(
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            children: [
              Center(child: Text(value.numbers.last.toString())),
              Expanded(
                child: ListView.builder(
                  itemCount: value.numbers.length,
                  itemBuilder: (context, index) =>
                      Text(value.numbers[index].toString()),
                ),
              ),
              ElevatedButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> Screen2Eg2()));
              }, child: Text("Next Screen"))
            ],
          ),
          floatingActionButton: FloatingActionButton(onPressed: (){
            value.add();
          },child: Icon(Icons.add),),
        );
      },
    );
  }
}
