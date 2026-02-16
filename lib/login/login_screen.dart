import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:movie/utils/reusable_widget/switch_language.dart';

class LoginScreen extends StatelessWidget{
  static const String RouteName='LoginScreen';
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     body:
      Center(child: SwitchLanguage())

   );
  }

}