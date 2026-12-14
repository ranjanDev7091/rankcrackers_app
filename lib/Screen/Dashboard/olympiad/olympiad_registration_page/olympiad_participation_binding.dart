

import 'package:get/get.dart';

import 'olympiad_participation_controller.dart';

class OlympiadParticipationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OlympiadParticipationController>(() => OlympiadParticipationController());
  }
}