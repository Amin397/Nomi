import 'package:bestie/Models/Inbox/single_participant_model.dart';
import 'package:get/get.dart';

class SingleFriendController extends GetxController{



  late SingleParticipantModel singleParticipant;
  late String participantNickName;



  @override
  void onInit() {
    initData();
    super.onInit();
  }


  void initData(){
    singleParticipant = Get.arguments['singleParticipant'];
    participantNickName = Get.arguments['participantNickName'];
  }

}