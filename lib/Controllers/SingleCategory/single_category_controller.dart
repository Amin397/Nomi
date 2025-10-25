import 'package:bestie/Blocs/blocs.dart';
import 'package:bestie/Models/Category/category_model.dart';
import 'package:bestie/Models/Question/category_questions_model.dart';
import 'package:bestie/Models/Question/question_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/ApiServices/compose_service.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:get/get.dart';

class SingleCategoryController extends GetxController {

  RxBool isLoaded = false.obs;

  late CategoryModel category;
  List<CategoryQuestionsModel> questionList = [];


  @override
  void onInit() {
    initData();
    super.onInit();
  }


  initData(){
    getSingleCategory();
  }


  Future<void> getSingleCategory()async{

    category = Get.arguments['cat'];

    getQuestions();
  }

  Future<void> getQuestions()async{
    ApiResult? result = await ComposeService.getQuestions(catId:category.id.toString(),);
    if(result  is ApiResult && result.statusCode == 200){
      questionList = CategoryQuestionsModel.listFromJson(result.body);
      isLoaded(true);
    }
  }


  //
  // List<QuestionModel> questionList = [
  //   QuestionModel(
  //     id: 0,
  //     title: 'What is my favorite color?',
  //     isExpanded: false.obs,
  //     answers: [
  //       AnswerModel(id: 0, title: 'Red', isCorrect: false.obs),
  //       AnswerModel(id: 1, title: 'Blue', isCorrect: true.obs),
  //       AnswerModel(id: 2, title: 'Green', isCorrect: false.obs),
  //       AnswerModel(id: 3, title: 'Yellow', isCorrect: false.obs),
  //     ],
  //   ),
  //   QuestionModel(
  //     id: 1,
  //     title: 'What is my favorite football team?',
  //     isExpanded: false.obs,
  //     answers: [
  //       AnswerModel(id: 0, title: 'Barcelona', isCorrect: false.obs),
  //       AnswerModel(id: 1, title: 'Chelsie', isCorrect: true.obs),
  //       AnswerModel(id: 2, title: 'Manchester UTD', isCorrect: false.obs),
  //       AnswerModel(id: 3, title: 'PSG', isCorrect: false.obs),
  //     ],
  //   ),
  // ];

  Future<void> goToCreateOwnQuestion() async{
    if(Blocs.infoBlock.info!.device!.isSubscribed!){
      Get.toNamed(NameRouts.createOwnQuestion);
    }else{
      showErrorSnackBar(body: 'You must buy premium account to create your own question');
    }
  }

  Future<void> setCorrectAnswer({required String answer, required CategoryQuestionsModel question}) async{



    ApiResult? result = await ComposeService.changeCorrectAnswer(
      questionModel: question,
      answer:answer,
    );

  }



}
