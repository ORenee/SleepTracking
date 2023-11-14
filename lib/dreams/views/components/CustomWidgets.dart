import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
//Here we make some parameters optional because they remain same in alot of screens in Flutter app
//however the required parametes are different on different screens

  final Color? bgColor, titleColor; //pass title color and background colors
  final String title;
  final VoidCallback? onPress;
  final bool? isSelected;

  const PrimaryButton(
      {super.key,
        required this.title,
        required this.onPress,
        this.bgColor = Colors.black,
        this.titleColor = Colors.white,
        this.isSelected =
        false //This is for dissable and enable functionality by default it will be
        //dissable then when some condition meet you can enable it by passing isSelelcted = true
      });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      width: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6!),
        color: onPress == null || !isSelected!
            ? bgColor?.withOpacity(.5)
            : bgColor,
        //when button is dissable means isSelected = false the color is with 50% opacity
      ),
      child: TextButton(
        onPressed: isSelected!
            ? onPress
            : null, //onpressed will enable when isSelected is true
        child: Text(
          title,
          style: TextStyle(
            color: titleColor,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}