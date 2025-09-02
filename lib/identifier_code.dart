import 'package:flutter/material.dart';
import 'package:new_app/question_identifier.dart';
import 'package:google_fonts/google_fonts.dart';

class IdentifierCode extends StatelessWidget{
  const IdentifierCode({super.key,required this.questionDetails});

  final Map<String,Object> questionDetails;
  @override
  Widget build(BuildContext context) {
    
    final isCorrect = questionDetails['user_ans'] == questionDetails['correct_ans'];
    return Row(crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      QuestionIdentifier(questionIndex: questionDetails['question_index']as int, isCorrect: isCorrect),
      SizedBox(width: 20,),
      Expanded(child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(questionDetails['question']as String,
          style: GoogleFonts.lato(color: Colors.white54,fontSize: 16,fontWeight: FontWeight.bold),),
          SizedBox(height: 5,),
          Text(questionDetails['user_ans']as String,
          style:TextStyle(color: const Color.fromARGB(255, 243, 208, 34))),
          Text(questionDetails['correct_ans']as String,
          style: TextStyle(color: Colors.greenAccent)),
        ],
      ))
    ],);
  }
}