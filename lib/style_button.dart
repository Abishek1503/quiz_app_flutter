import 'package:flutter/material.dart';

class StyledButton extends StatelessWidget{
  const StyledButton({
    super.key,
    required this.tex,
    required this.onTap
  });

  final String tex;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 10,horizontal: 40),
            backgroundColor: const Color.fromARGB(255, 16, 134, 214),
            foregroundColor: Colors.white
          ),
          child: Text(tex,textAlign: TextAlign.center,)
        );
  }
}