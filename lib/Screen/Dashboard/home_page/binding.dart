import 'package:get/get.dart';
import 'package:rank_crackers/Screen/Dashboard/home_page/Controller.dart';

class DashBoardBinding extends Bindings{
  @override
  void dependencies() {
   Get.lazyPut<Dashboard_Controller>(() =>Dashboard_Controller(),);
  }

}