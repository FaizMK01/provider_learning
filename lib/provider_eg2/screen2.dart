import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_project/provider_eg2/list_provider.dart';

class Screen2Eg2 extends StatelessWidget {
  const Screen2Eg2({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ListProvider>(
      builder: (context, value2, child) {
        return SafeArea(
          child: Scaffold(
            body: Column(
              children: [Center(child: Text(value2.numbers.last.toString())),
              Expanded(
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: value2.numbers.length,
                  itemBuilder: (context,index){
                return Text(value2.numbers[index].toString());
              }))
              
              
              ],
            ),
            floatingActionButton: FloatingActionButton(onPressed: (){
              value2.add();
            },child: Icon(Icons.add),),
          ),
        );
      },
    );
  }
}
