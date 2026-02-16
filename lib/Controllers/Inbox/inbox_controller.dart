import 'package:bestie/Models/Inbox/inbox_model.dart';
import 'package:bestie/Models/Inbox/inbox_session_model.dart';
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

  InboxSessionModel? sessionModel;
  RxBool hasError = false.obs;
  RxString errorText = ''.obs;

  RxBool isLoadMore = false.obs;
  int page = 1;
  bool hasNext = false;

  late ScrollController scrollController;

  TextEditingController quizTokenTextController = TextEditingController();

  @override
  void onInit() {
    scrollController = ScrollController();
    initData();
    super.onInit();
  }

  Future<void> initData() async {
    getAllInbox();
  }

  Future<void> getAllInbox() async {
    ApiResult? result = await _inboxService.getAllInbox(
      page: page.toString(),
      perPage: '10',
    );

    if (result is ApiResult && result.statusCode == 200) {
      inboxList = InboxModel.listFromJson(result.body!['data']);
      hasNext = (page < result.body!['totalPages']);

      Future.delayed(const Duration(seconds: 2), () {
        if (page == 1 && !scrollController.hasListeners) {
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
      perPage: '10',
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

  void goToSingleInbox({required int index, required InboxModel inbox}) async {
    await Get.toNamed(
      NameRouts.singleInbox,
      arguments: {'index': index, 'inbox': inbox},
    );
    closeKeyboard();
  }

  Future<void> goToSetting() async {
    await Get.toNamed(NameRouts.setting);
    closeKeyboard();
  }

  void onTabResumed() {
    isLoaded(false);
    page = 1;
    getAllInbox();
  }

  Future<void> answerNewQuestion() async {
    if (quizTokenTextController.text.isNotEmpty) {
      if (hasError.isFalse) {
        String code = extractKnCode(quizTokenTextController.text);


        showLoadingAlert();
        ApiResult? result = await _inboxService.openSession(
          token: code,
        );
        Get.back();
        if (result is ApiResult && result.statusCode == 200) {
          sessionModel = InboxSessionModel.fromJson(result.body!);
          await Get.toNamed(
            NameRouts.singleSession,
            arguments: {'session': sessionModel},
          );
          closeKeyboard();
          quizTokenTextController.clear();
        } else {
          showErrorSnackBar();
        }
      } else {
        showErrorSnackBar(body: 'The Session Code must be started with "KN"');
      }
    } else {
      showErrorSnackBar(body: 'Please Enter The Session Code');
    }
  }

  void validateSessionCode() {
    if (quizTokenTextController.text.isEmpty) {
      hasError(false);
      errorText.value = '';
      return;
    }
    print(quizTokenTextController.text.toLowerCase().startsWith('kn'));

    if (!quizTokenTextController.text.toLowerCase().startsWith('kn')) {
      errorText('The Session Code must be started with "KN"');
      hasError(true);
      return;
    } else {
      hasError(false);
    }
  }



  String extractKnCode(String text) {
    final regex = RegExp(r'\bkn[0-9]{8}');
    final match = regex.firstMatch(text.toLowerCase());
    return match?.group(0) ?? '';
  }


  Future<bool> deleteQuizLink({required InboxModel inbox}) async {
    showLoadingAlert();
    ApiResult? result = await _inboxService.deleteQuizLink(token: inbox.token!);

    Get.back();

    if (result is ApiResult && result.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }
}
