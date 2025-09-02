import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_app/data/question.dart';
import 'package:new_app/summary_data.dart';

class ResultsScreen extends StatelessWidget{
  const ResultsScreen({super.key,required this.choosenAnswers,required this.onRestart});
  final List<String> choosenAnswers;
  final void Function() onRestart;

    List<Map<String,Object>> summaryfn(){
    final List<Map<String,Object>> summary =[];
    for (int i=0;i<choosenAnswers.length;i++){
      summary.add(
        {
          'question_index':i,
          'question':questions[i].quest,
          'correct_ans':questions[i].choices[0],
          'user_ans':choosenAnswers[i],
        }
      );
    }
    return summary;

  }

  @override
  Widget build(BuildContext context) {
    final summaryData = summaryfn();
    final totalQuestions = questions.length;
    final correctAnswers = summaryData.where((data){
      return  data['user_ans'] == data['correct_ans'];
    }).length;
    
      return SizedBox(width: double.infinity,
      child: Container(
        margin: EdgeInsets.all(50),
        child: Column
          (mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('You correctly answered $correctAnswers questions out of $totalQuestions',
            style:GoogleFonts.lato(color: Colors.white,fontSize: 24,fontWeight: FontWeight.bold)),
            SizedBox(height: 30,),
            SummaryDatum(summData: summaryData),
            SizedBox(height: 30,),
            ElevatedButton.icon(
              icon: Icon(Icons.refresh),
              onPressed: onRestart,
              style: 
              ElevatedButton.styleFrom(
                foregroundColor: const Color.fromARGB(255, 209, 227, 241),
                backgroundColor: Colors.blue),
                 label: Text('Try again!'),
              )
          ],
          ),
      ),
    );
  }
}