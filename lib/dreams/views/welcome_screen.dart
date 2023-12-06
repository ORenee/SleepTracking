import 'package:flutter/material.dart';
import 'components/CustomWidgets.dart';

class WelcomeScreen extends StatefulWidget {
  @override
  _WelcomeScreenState createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                PrimaryButton(
                  title: 'Log In',
                  onPress: () {
                    Navigator.pushNamed(context, 'login_screen');
                  },
                ),
                Padding(
                padding: EdgeInsets.only(top: 8),
                  child: PrimaryButton(
                      title: 'Register',
                      onPress: () {
                        Navigator.pushNamed(context, 'registration_screen');
                      }),
                )]),
        )
    );
  }
}