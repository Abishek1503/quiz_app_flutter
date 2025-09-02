import 'package:flutter/material.dart';
import 'package:new_app/style_button.dart';
import 'package:new_app/data/question.dart';
import 'package:google_fonts/google_fonts.dart';

class Quiz extends StatefulWidget{
   const Quiz({super.key,required this.selectedAnswers});
   final void Function(String chosen) selectedAnswers;


  @override
  State<Quiz> createState(){
    return _Quiz();

  }
}

class _Quiz extends State<Quiz>{
  
  var questionIndex=0;
  final List<String> selectedAns=[];

  @override
  Widget build(context){
    

    void changeQuestion(String ansr){
      widget.selectedAnswers(ansr);
      setState(() {
        questionIndex++;
      });
    }

    

    final renderingContent = questions[questionIndex];

    return  SizedBox(width: double.infinity,
      child: Container(
        margin: EdgeInsets.all(50),
        child: Column
          (mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch, 
          children: [
          Text(
            renderingContent.quest,textAlign: TextAlign.center,
            style:GoogleFonts.lato(color: const Color.fromARGB(255, 131, 181, 255),fontSize: 24,fontWeight: FontWeight.bold,) 
              ,
              )
              ,
          SizedBox(height: 30,),
          ...renderingContent.shuffledAnswers().map((answer) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 20), // space below each button
              child: StyledButton(tex: answer, onTap: (){
                changeQuestion(answer);
              },
              ),
            );
          })

          //StyledButton(
            //tex: renderingContent.choices[0], 
            //onTap: () {}),
          //SizedBox(height: 30,),
          //StyledButton(
            //tex: renderingContent.choices[1], 
            //onTap: () {}),
          //SizedBox(height: 30,),
          //StyledButton(
            //tex: renderingContent.choices[2], 
            //onTap: () {}),
          //SizedBox(height: 30,),
          //StyledButton(
            //tex: renderingContent.choices[3], 
            //onTap: () {}),
          
        ],),
      ),
    );
  }
}