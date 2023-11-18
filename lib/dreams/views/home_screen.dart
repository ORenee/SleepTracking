import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../views/dreams_component.dart';
import '../presenter/dreams_presenter.dart';


class SplashScreen extends StatefulWidget {
  @override
  _SplashScreen createState() => _SplashScreen();
}

class _SplashScreen extends State<SplashScreen> {
  final _auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return new HomePage(
      new BasicPresenter(), title: 'Sweet Dreams', key: Key("UNITS"),);
  }
}