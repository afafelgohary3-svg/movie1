import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:movie/reusable%20widgits/lang_switcher.dart';
import 'package:movie/utils/reusable_widget/switch_language.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(
      EasyLocalization(
        supportedLocales: [Locale('en'),Locale('ar')],
      path: 'assets/translations',
    fallbackLocale: Locale('en'),
      saveLocale: true,
        child: MyApp(),)
      );
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
       localizationsDelegates: context.localizationDelegates,
       supportedLocales: context.supportedLocales,
       locale: context.locale,
       debugShowCheckedModeBanner: false,
       home: SafeArea(child: Center(child: LangSwitcher(),)),
     );


  }

}
