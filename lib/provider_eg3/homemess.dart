import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_project/provider_eg3/eligibilty_mess.dart';

class Homemess extends StatelessWidget {
  const Homemess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Consumer<Eligible>(builder: (context,value, child){
          return Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
            Text(value.message.toString(), style: TextStyle(
              color: value.isEligible == true ? Colors.green : Colors.red
            ),),
            TextField(
              decoration: InputDecoration(),
              onChanged: (va){
  int? number = int.tryParse(va);
  if(number != null){
    value.check(number);
  }
}
              
            )

          ],
        );
        })
      ),
    );
  }
}