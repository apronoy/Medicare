import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class SignupControler extends GetxController {

 // textediting controler .. 
  
  final passwordControler=TextEditingController();
  final confirpassControler=TextEditingController();
 


  final ispassShow=true.obs;
  final isConfirmPassShow=true.obs;

 
  void passwordToggle()=> ispassShow.toggle();
  void confirmPasswordToggle()=> isConfirmPassShow.toggle();


@override
  void onClose() {
passwordControler.dispose();
confirpassControler.dispose();

      super.onClose();
  }
 


}