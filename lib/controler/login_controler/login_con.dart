import 'package:get/get.dart';

class LoginCon extends GetxController {

final isShowPass=true.obs;

final remamberme=false.obs;

void showpass(){
  isShowPass.toggle();
}
void remember(bool value){
 remamberme.value=value;
}
 
}