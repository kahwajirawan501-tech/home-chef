import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';

void navigateTo({context,widget})=>Navigator.push(//الصفحات لسا معي اذا عملت باك
    context
    , MaterialPageRoute(
  builder: (context)=>widget,
));
void navigateAndFinish({context,widget})=>Navigator.pushAndRemoveUntil(//هي ماعد ارجع ع صفحة متل تسجيل الدخول
  context
  , MaterialPageRoute(
  builder: (context)=>widget,
),
      ( Route<dynamic>route)=>false,//هاد الصفحة يلي فاتت بدي ياها ولا لا
).then((_) {
  // Refresh the state when returning back
});
void showToast({
  required String text,
  required ToastStates state,
})=>Fluttertoast.showToast(
  msg: text,
  toastLength: Toast.LENGTH_SHORT,
  gravity: ToastGravity.BOTTOM,//ظهور
  timeInSecForIosWeb: 5,
  backgroundColor: chooseToastColor(state),
  textColor:AppColor.textColor1,
  fontSize: 12.0,

);

enum ToastStates{
  SUCCESS,EROOR,WARNING
}
Color chooseToastColor(ToastStates state)
{  Color color;
switch(state){
  case ToastStates.SUCCESS:
    color=AppColor.textColor1;

    break;
  case ToastStates.EROOR:
    color=  AppColor.backgroundColor;
    break;
  case ToastStates.WARNING:
    color=  Colors.amber;
    break;

}
return color;

}


Widget button({
  required VoidCallback? onPressed,
  required String text,
})=>SizedBox(
  width: double.infinity,

  child: ElevatedButton(

      onPressed: onPressed
      ,style:  ElevatedButton.styleFrom(

     backgroundColor:AppColor.primaryColor,
     shape: RoundedRectangleBorder(

      borderRadius: BorderRadius.circular(12),

    ),
padding: EdgeInsets.symmetric(vertical: 12)

  ),child: Text(text,style: AppTextStyles.buttonTextStyle)
  ),
);