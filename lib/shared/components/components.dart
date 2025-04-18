import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hexcolor/hexcolor.dart';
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
Widget buttonGoogle({
  required VoidCallback? onPressed,

})=>SizedBox(
  width: double.infinity,
  child: ElevatedButton(

      onPressed: onPressed
      ,style:  ElevatedButton.styleFrom(
elevation: 0.0,
      backgroundColor:AppColor.boxColors,
      shape: RoundedRectangleBorder(

        borderRadius: BorderRadius.circular(12),

      ),
      padding: EdgeInsets.symmetric(vertical: 12)

  ),child: Image.asset("assets/images/google.png",height: 25,)
  ),
);
Widget defaultTextFieldLog({
  required TextEditingController controller,
  required TextInputType type,
  Function? onSubmit,
  Function? onChange,
  bool isPassword = false,
  required validate,
  String? label,
  String? hint,
  IconData? prefix,
  IconData? suffix,
  Function? suffixPressed,

}) =>
    TextFormField(
      controller: controller,
      keyboardType: type,
      obscureText: isPassword,
      cursorColor: AppColor.hintColor3,
      // onFieldSubmitted: onSubmit!(),
      //onChanged: onChange!(),
      validator: validate,

      decoration: InputDecoration(

        contentPadding: EdgeInsets.symmetric(horizontal: 20.0,vertical: 20.0), // ضبط موضع النص
        hintStyle:AppTextStyles.buttonTextStyle.copyWith(
            color: AppColor.hintColor3,
            fontWeight: FontWeight.normal,
          overflow: TextOverflow.fade
        ),

        //isDense: false,
        alignLabelWithHint: false,
        filled: true,

        fillColor:AppColor.boxColors,
        labelText: label,

        hintText: hint,
        // focusColor: P,
        border: OutlineInputBorder(

          borderSide: BorderSide.none,

          borderRadius: BorderRadius.circular(12),
        ),
        //  prefixIcon: Icon(prefix,color: AppColor.orangeColor),
//icon:Icons.email,
        suffixIcon: IconButton(
          onPressed: () {
            suffixPressed!();
          },
          icon: Icon(suffix,color: Colors.black,),
        ),
//icon:Icons.email,
      ),
    );
