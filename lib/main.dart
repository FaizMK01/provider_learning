import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_project/provider_eg1/counter_provider.dart';
import 'package:test_project/provider_eg1/screen1.dart';
import 'package:test_project/provider_eg2/list_provider.dart';
import 'package:test_project/provider_eg2/screen1.dart';
import 'package:test_project/provider_eg3/eligibilty_mess.dart';
import 'package:test_project/provider_eg3/homemess.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<CounterProvider>(create: (context)=> CounterProvider()),
        ChangeNotifierProvider<ListProvider>(create: (context) => ListProvider()),
        ChangeNotifierProvider<Eligible>(create: (context)=> Eligible())
      ],
      child: MaterialApp(home: Homemess()),
    ),
  );
}
