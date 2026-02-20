import 'package:flutter/material.dart';

class Eligible extends ChangeNotifier{

  bool? isEligible;
  String? message = "";

  void check(int age){
    if(age>= 18){
      isEligible = true;
      message = "You are Eligible!";
      notifyListeners();
    }
    else{
      isEligible = false;
      message = "You are not Eligible!";
      notifyListeners();    }
  }

}