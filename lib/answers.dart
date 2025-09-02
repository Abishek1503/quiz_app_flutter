import 'package:flutter/material.dart';
import 'package:new_app/quiz.dart';
import 'package:new_app/start_screen.dart';
import 'package:new_app/data/question.dart';
import 'package:new_app/results_screen.dart';

class AnswerWid extends StatefulWidget{
  const AnswerWid({super.key});
  @override
  State<AnswerWid> createState(){
    return _AnswerWidState();
  }
}
class _AnswerWidState extends State<AnswerWid>{
  var activeScreen='start-screen';
  List<String> selectedAns=[];

  void selecAns(String ans){
      selectedAns.add(ans);

      if (selectedAns.length== questions.length){
        setState(() {
          //selectedAns=[];
          activeScreen='results-screen';
        });
      }
    }
  void execution(){
    setState(() {
      activeScreen='quiz-screen';
    });
  }

  void restart(){
    setState(() {
      selectedAns=[];
      activeScreen = 'quiz-screen';
    });
  }
  @override
  Widget build(context){
    Widget screenWidget = Startscreen(execution);
    if(activeScreen=='quiz-screen'){
      screenWidget = Quiz(selectedAnswers: selecAns,);
    }
    if (activeScreen=='results-screen'){
      screenWidget=ResultsScreen(choosenAnswers: selectedAns, onRestart: restart);
      //ResultsScreen(choosenAnswers: selectedAns,)
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [const Color.fromARGB(255, 21, 68, 179), const Color.fromARGB(255, 11, 146, 230)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight
            )
          ),
          child: screenWidget,
        ),
      ),
    );
  }
}



