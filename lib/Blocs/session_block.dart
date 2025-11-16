import 'dart:async';
import 'dart:math';

import 'package:bestie/Blocs/blocs.dart';
import 'package:bestie/Models/Auth/device_model.dart';
import 'package:bestie/Models/Auth/init_model.dart';
import 'package:bestie/Models/Question/category_questions_model.dart';
import 'package:bestie/Models/Question/question_model.dart';
import 'package:bestie/Models/Question/quiz_links_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/ApiServices/auth_service.dart';
import 'package:bestie/Utils/storage_utils.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:get/get.dart';

class SessionBloc {
  final streamController = StreamController.broadcast();

  /// The [getStream] getter would be used to expose our stream to other classes
  Stream get getStream => streamController.stream;

  List<CategoryQuestionsModel> sessionQuiz = [];

  void addQuiz({required CategoryQuestionsModel newQuiz}) {
    if(sessionQuiz.length < 5){

      sessionQuiz.insert(0, newQuiz);
    }else{
      showErrorSnackBar(body: 'You can add a maximum of 5 questions.');
    }
    sync();
  }

  void removeQuiz({required CategoryQuestionsModel quiz}) {

    if(sessionQuiz.isNotEmpty){
      sessionQuiz.removeWhere((q)=>q.id == quiz.id);
    }
    sync();
  }


  void sync() {
    streamController.sink.add(sessionQuiz);
  }

  void clearAll() {
    sessionQuiz.clear();
    sync();
  }

  void deleteAllQuiz() {
    sessionQuiz.clear();
    sync();
  }
}
