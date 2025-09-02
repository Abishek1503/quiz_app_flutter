class QuizModel{
  QuizModel(this.quest,this.choices);
  String quest;
  List<String> choices;

  List<String> shuffledAnswers(){
    final newList =List.of(choices);
    newList.shuffle();
    return newList;


  }
}