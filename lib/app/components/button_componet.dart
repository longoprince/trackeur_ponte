import 'package:flutter/material.dart';
import 'package:trackeur_ponte/utils/app_colors.dart';

class ButtonComponents extends StatelessWidget {
  final String textButton;
  final Color color;
  final VoidCallback onPressed;
  final TextStyle textStyle;

  const ButtonComponents({
    super.key,
    required this.textButton,
    required this.color,
    required this.onPressed,
    required this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: ButtonBg,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: onPressed,
        child: Text(textButton, style: textStyle),
      ),
    );
  }
}
