 import 'package:flutter/material.dart';
import 'package:grabber/Home.dart';
import 'package:svg_flutter/svg.dart';
class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}
class _SplashState extends State<Splash> {
    @override
  void initState() {
      Future.delayed(Duration(seconds: 3),() {
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Home(),), (route) =>false);
      },);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        body:Center(
            child:
            SvgPicture.asset("assets/logo/logo.svg")
        ),
    );
  }
}
