import 'package:bestie/Models/Inbox/inbox_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/ApiServices/inbox_service.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:bestie/Views/Inbox/Widgets/build_delete_confirm_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InboxController extends GetxController {

  final InboxService _inboxService;
  InboxController(this._inboxService);



  List<InboxModel> inboxList = [];
  RxBool isLoaded = false.obs;
  RxBool isLoadMore = false.obs;
  int page = 1;
  bool hasNext = false;

  late ScrollController scrollController;

  @override
  void onInit() {

    scrollController = ScrollController();
    initData();
    super.onInit();
  }



  Future<void> initData()async{
    getAllInbox();
  }


  Future<void> getAllInbox()async{
    ApiResult? result = await _inboxService.getAllInbox(
      page: page.toString(),
    );

    if(result is ApiResult && result.statusCode == 200){

      inboxList = InboxModel.listFromJson(result.body!['data']);
      hasNext = (page < result.body!['totalPages']);

      Future.delayed(const Duration(seconds: 2), () {
        if (page == 1 && !scrollController.hasListeners) {
          print('AAAAAAAAAAAA');
          scrollController.addListener(_onScroll);
        }
      });
      isLoaded(true);
    }
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 10 &&
        isLoadMore.isFalse &&
        hasNext) {
      loadMoreInboxes();
    }
  }


  Future<void> loadMoreInboxes() async {
    page = page + 1;
    isLoadMore(true);
    ApiResult? apiResult = await _inboxService.getAllInbox(
      page: page.toString(),
    );

    if (apiResult is ApiResult && apiResult.statusCode == 200) {

      hasNext = (page < apiResult.body!['totalPages']);
      inboxList.addAll(InboxModel.listFromJson(apiResult.body!['data']));
      update(['updateInbox']);
      isLoadMore(false);
    } else {
      showErrorSnackBar();
    }
  }

  Future<bool>? showDeleteConfirmAlert() async {
    return await showDialog(
          context: Get.context!,
          builder: (BuildContext context) => AlertDialog(
            backgroundColor: Colors.transparent,
            contentPadding: EdgeInsets.zero,
            content: BuildDeleteConfirmWidget(),
          ),
        ) ??
        false;
  }

  void goToSingleInbox({required int index , required String title}) async{
    Get.toNamed(NameRouts.singleInbox  ,arguments: {
      'index':index,
      'title':title,
    });
  }

  void goToSetting() {

    Get.toNamed(NameRouts.setting);
  }



  void onTabResumed() {

  }
}
