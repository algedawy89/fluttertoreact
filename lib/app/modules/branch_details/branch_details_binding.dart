import 'package:get/get.dart';
import 'branch_details_controller.dart';

class BranchDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BranchDetailsController>(() => BranchDetailsController());
  }
}
