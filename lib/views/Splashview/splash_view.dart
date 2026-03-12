import 'dart:async';

import 'package:flutter/material.dart';
import 'package:whatsapp_ui/views/HomeView/home_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State <SplashView> createState() =>  SplashViewState();
}

class  SplashViewState extends State<SplashView> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(
      Duration(seconds: 3),
      
      () {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return const HomeView();
        }));

      },);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset('assets/images/logo.png',
        width: 100,
        height: 100,
        
        ),
      ),

    );
    
  }
}