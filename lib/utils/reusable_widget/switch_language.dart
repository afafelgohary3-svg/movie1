import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SwitchLanguage extends StatefulWidget{
  static const String RouteName='switch';

  @override
  State<SwitchLanguage> createState() => _SwitchLanguageState();
}

class _SwitchLanguageState extends State<SwitchLanguage> {
  String currentLang='en';

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;


    return
      Container(
         padding: EdgeInsets.symmetric(horizontal: width*0.01,vertical: height*0.001),
         height: 0.06*height,
         width: 0.3*width,
         decoration: BoxDecoration(
           borderRadius: BorderRadius.circular(25),
           color: Colors.transparent,
           border: Border.all(color: Color(0xffF6BD00),width: 2)
         ),
         child: Row(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
          InkWell(
            onTap: (){
              currentLang='en';
              setState(() {
              context.setLocale(Locale('en'));
              });
            },
            child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                    border:
                    currentLang=='en'?Border.all(color:Color(0xffF6BD00),width: 4):
                    Border.all(color:Colors.transparent)
                ),
                child:
                SvgPicture.asset('assets/images/america.svg',
                  width: 40,height: 40,fit: BoxFit.contain,)),
          ),





             InkWell(
               onTap: (){
                 currentLang='ar';
                 setState(() {
                   context.setLocale(Locale('ar'));
                 });
               },
                 child: Container(
                   decoration: BoxDecoration(
                       shape: BoxShape.circle,
                     border:
                     currentLang=='ar'?Border.all(
                         color:Color(0xffF6BD00),width: 4 ):
                     Border.all(color:Colors.transparent)
                   ),
                     child:
                     SvgPicture.asset('assets/images/egypt.svg',width: 40,height: 40,fit: BoxFit.contain,))),


           ],
         ),

       );

  }
}