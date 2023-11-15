import 'package:flutter/material.dart';
import 'package:units/dreams/views/components/Constants.dart';

class PrimaryButton extends StatelessWidget {
//Here we make some parameters optional because they remain same in alot of screens in Flutter app
//however the required parametes are different on different screens

  final String title;
  final VoidCallback? onPress;
  final bool? isSelected;

  const PrimaryButton(
      {super.key,
        required this.title,
        required this.onPress,
        this.isSelected =
        true //This is for dissable and enable functionality by default it will be
        //enabled then when some condition meet you can disable it by passing isSelelcted = true
      });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 10, top: 0, right: 10, bottom: 0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6!),
        color: onPress == null || !isSelected!
            ? AppColors.darkPink?.withOpacity(.5)
            : AppColors.darkPink,
        //when button is dissable means isSelected = false the color is with 50% opacity
      ),
      child: TextButton(
        onPressed: isSelected!
            ? onPress
            : null, //onpressed will enable when isSelected is true
        child: Text(
          title,
          style: TextStyle(
            color: AppColors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}



class SecondaryButton extends StatelessWidget {
//Here we make some parameters optional because they remain same in alot of screens in Flutter app
//however the required parametes are different on different screens

  final String title;
  final VoidCallback? onPress;
  final bool? isSelected;

  const SecondaryButton(
      {super.key,
        required this.title,
        required this.onPress,
        this.isSelected =
        true //This is for dissable and enable functionality by default it will be
        //enabled then when some condition meet you can disable it by passing isSelelcted = true
      });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 10, top: 0, right: 10, bottom: 0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6!),
        //when button is dissable means isSelected = false the color is with 50% opacity
      ),
      child: TextButton(
        onPressed: isSelected!
            ? onPress
            : null, //onpressed will enable when isSelected is true
        child: Text(
          title,
          style: TextStyle(
            color: onPress == null || !isSelected!
                ? AppColors.black?.withOpacity(.5)
                : AppColors.darkGreen,
            fontSize: 16,
            fontWeight: FontWeight.w500,
            decoration: TextDecoration.underline,

          ),
        ),
      ),
    );
  }
}