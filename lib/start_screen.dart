import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Startscreen extends StatelessWidget{
  const Startscreen(this.start,{super.key});
  final void Function() start;
 
  
  @override
  Widget build(context){
    return Center(
      child: Column( 
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/quiz-logo.png',
           width: 300,
           color: const Color.fromARGB(120, 255, 255, 255),
           ),
          SizedBox(height: 50),
          Text("Learn Flutter the fun way!",style:GoogleFonts.lato(color: Colors.white60,fontSize: 24,fontWeight: FontWeight.bold,),),
          SizedBox(height: 30),
          OutlinedButton.icon(
            icon: Icon(Icons.arrow_right_alt),
            onPressed: start,
            style: ElevatedButton.styleFrom(foregroundColor:const Color.fromARGB(255, 184, 237, 232), ),
            label: Text('Start Quiz'))
        ],
      ),
    );
  }
}
