import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import 'test_instruction_controller.dart';

class InstructionBinding extends Bindings {

  @override
  void dependencies() {

    Get.lazyPut<InstructionController>(
          () => InstructionController(),
    );

  }

}