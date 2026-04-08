import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';

navigateTo({context,widget})=>Navigator.push(//الصفحات لسا معي اذا عملت باك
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
  fontSize: 12.0.spMin,

);

enum ToastStates{
  SUCCESS,EROOR,WARNING
}
Color chooseToastColor(ToastStates state)
{  Color color;
switch(state){
  case ToastStates.SUCCESS:
    color=AppColor.boxColors;

    break;
  case ToastStates.EROOR:
    color=  AppColor.boxColors;
    break;
  case ToastStates.WARNING:
    color=  AppColor.boxColors;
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

      borderRadius: BorderRadius.circular(12.r),

    ),
padding: EdgeInsets.symmetric(vertical: 12.h)

  ),child: Text(text,style: AppTextStyles.buttonTextStyle)
  ),
);
Widget buttonGoogle({
  required VoidCallback? onPressed,

})=>SizedBox(

  child: Center(
    child: ElevatedButton(

        onPressed: onPressed
        ,style:  ElevatedButton.styleFrom(
    elevation: 0.0,
        backgroundColor:AppColor.boxColors,
        shape: RoundedRectangleBorder(

          borderRadius: BorderRadius.circular(12.r),

        ),
        padding: EdgeInsets.symmetric(vertical: 12.h)

    ),child: Image.asset("assets/images/google.png",height: 25.h,)
    ),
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
  bool? enabled,
  final GestureTapCallback? onTap

}) =>
    GestureDetector(
      onTap: onTap,
      child: TextFormField(
        enabled: enabled,
        controller: controller,
        keyboardType: type,
        obscureText: isPassword,
        cursorColor: AppColor.hintColor3,
        // onFieldSubmitted: onSubmit!(),
        //onChanged: onChange!(),
        validator: validate,

        decoration: InputDecoration(

          contentPadding: EdgeInsets.symmetric(horizontal: 20.0.w,vertical: 20.0.h), // ضبط موضع النص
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
focusColor: AppColor.primaryColor,

          hintText: hint,
          // focusColor: P,
          border: OutlineInputBorder(

            borderSide: BorderSide.none,

            borderRadius: BorderRadius.circular(12.r),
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
      ),
    );



Widget menuDrawer({
  final GestureTapCallback? onTap

})=>Container(

  decoration: BoxDecoration(
    color: HexColor("#ECF0F4"),
    shape: BoxShape.circle,
  ),
  child: GestureDetector(
    onTap: onTap,
    child: Image(

        image: AssetImage("assets/images/menuIcon.png",),

    ),
  )
);

Widget cart({
  final VoidCallback? onPressed,
  final double ? width,
  final double ? height,
})=>Container(
width:width?? 40.w,
  height: height??40.h,
    decoration: BoxDecoration(
      color: Colors.black,
      shape: BoxShape.circle,
    ),
    child: Center(child: IconButton(onPressed: onPressed,
        icon: Icon(Icons.card_travel_outlined,color: Colors.white,size: 20.spMin,))),
);

Widget textFieldSearch({
  required TextEditingController controller,
  final VoidCallback? onPressed,
  final bool? isClose,
  final GestureTapCallback? onTap,
  final bool? enabled,
  final ValueChanged<String>? onChanged,
  final ValueChanged<String>? onSubmitted, // ✅ أضف هذا

}) => TextField(
  controller: controller,
  enabled: enabled ?? true,
  onTap: onTap,
  onChanged: onChanged,
  onSubmitted:onSubmitted ,
  // يتم استدعاؤها عند تغيير النص
  decoration: InputDecoration(
    hintText: "Search meal, chef".tr,
    hintStyle: AppTextStyles.buttonTextStyle.copyWith(
      color: AppColor.appBarColors,
      fontWeight: FontWeight.normal,
    ),
    prefixIcon: Icon(Icons.search, color: AppColor.appBarColors),
    filled: true,
    fillColor: AppColor.boxSearchColors,
    suffixIcon: isClose == true
        ? IconButton(
      onPressed: onPressed,
      icon: Icon(Icons.close),
    )
        : null,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide.none,
    ),
  ),
);


Widget backIconsLeft({
  final VoidCallback? onPressed,
  final Color? color,
  final Color? colorIcon,
  final double? width,
  final double? height
})=>Container(
    width: width??20.w,
    height: height??20.h,
    decoration: BoxDecoration(
      color:color?? HexColor("#ECF0F4"),
      shape: BoxShape.circle,
    ),
    child: Center(child: IconButton(onPressed: onPressed,
        icon: Icon(Icons.arrow_back_ios_new_outlined,size: 14.spMin,color: colorIcon??AppColor.textColorSearch,)))

);

Widget backIconsRight({
  final VoidCallback? onPressed,
 final Color? color,
  final Color? colorIcon,
  final double? width,
  final double? height
})=>Container(
    width:width?? 20.w,
    height:height?? 20.h,
    decoration: BoxDecoration(
      color:color?? HexColor("#ECF0F4"),
      shape: BoxShape.circle,
    ),
    child: Center(child: IconButton(onPressed: onPressed, icon: Icon(Icons.arrow_back_ios,size: 14.spMin.spMin,color: colorIcon??AppColor.textColorSearch,)))

);
Widget myLine()=>Padding(
  padding:  EdgeInsets.symmetric(vertical: 8.0.h),
  child: Container(width:double.infinity ,height: 1,color:Colors.grey,),
);


Widget search({
  final VoidCallback? onPressed,
  final double ? width,
  final double ? height,
})=>Container(
  height:height?? 40.h,
  width:width?? 40.w,
  decoration: BoxDecoration(
    color: Colors.black,
    shape: BoxShape.circle,
  ),
  child: Center(child: IconButton(onPressed: onPressed,
      icon: Icon(Icons.search,color: Colors.white,size: 20.spMin,))),
);

Widget filter({
  final GestureTapCallback? onTap,
  final double ? width,
  final double ? height,
})=>Container(
    width: width??40.w,
    height:height?? 40.h,
    decoration: BoxDecoration(
      color: HexColor("#ECF0F4"),
      shape: BoxShape.circle,
    ),
    child: GestureDetector(
      onTap: onTap,
      child: Image(
        height: 10.h,
        width: 10.w,
        image: AssetImage("assets/images/filter.png",),

      ),
    )
);

Widget Counter({

  final GestureTapCallback? onTapMin,

  final GestureTapCallback? onTapAdd,
  final Color? color,
  final String? text,
final double?width,
  final double ?height
})=>Container(
  height:height?? 50.h,
  width: width??140.w,
  decoration: BoxDecoration(borderRadius: BorderRadius.circular(30.r), color:color?? Colors.black,),
  child: Padding(
    padding:  EdgeInsets.symmetric(horizontal: 12.0.w,vertical: 12.0.h),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        GestureDetector(
          onTap: onTapMin,
            child: Image.asset("assets/images/min.png")),
        Text(text??"0",style: TextStyle(color: Colors.white),),
        GestureDetector(
          onTap: onTapAdd,
            child: Image.asset("assets/images/add.png")),
      ],
    ),
  ),

);

void showCustomModal(BuildContext context,{
  required String title,
  required String  description,
  required String titleButton1,
  required String titleButton2,
  required VoidCallback? onPressed1 ,
  required VoidCallback? onPressed2 ,

}) {
  showModalBottomSheet(
    context: context,
    builder: (BuildContext context) {
      return Container(
        width: double.infinity,
        decoration:  BoxDecoration(
            color: AppColor.boxColors, // لون خلفية القائمة
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.r),
           topRight: Radius.circular(30.r),
          ),
        ),
        child: Padding(
  padding:  EdgeInsets.symmetric(horizontal: 16.w,vertical: 20.h),
          child: Column(

            mainAxisSize: MainAxisSize.min,
            children: [

              Text(
                title,
                style:AppTextStyles.categoriesTextStyle.copyWith(fontWeight: FontWeight.bold,fontSize: 18.sp),
              ),
               SizedBox(height: 8.h),
              Text(
                description,
                style: AppTextStyles.searchTextStyle.copyWith(color: AppColor.textColor2,fontSize: 16.sp,)
              ),
               SizedBox(height:16.h),
              buttonSheet(
                onPressed:onPressed1,
                text: titleButton1,
                height: 40.h,
                width: 200.w,
                // fontSize: AppFontStyles.descriptionSplashScreenFontSize,
                // fontWeight: AppFontStyles.fontWeightBold,
                color: Colors.white,
                colorBackground: AppColor.primaryColor,
                function: (){},
              ),
               SizedBox(height: 8.h),
              buttonSheet(
                onPressed: onPressed2,
                text: titleButton2,
                height: 40.h,
                width: 200.w,

                color: Colors.white,
                colorBackground: AppColor.primaryColor, function: (){},
              ),
            ],
          ),
        ),
      );
    },
  );
}
Widget buttonSheet({
  required VoidCallback? onPressed,
  required String text,
  required double height,
  required double width,
  required Color color,
  required Color colorBackground,
  Function? function,
  final double? fontSize,
  final ButtonStyle? style,
  bool isEnabled = true, // ✅ مضافة حديثاً

}) =>
    SizedBox(
      height: height,
      width: width,
      child: TextButton(

        onPressed: isEnabled ? onPressed : null, // ✅ تعطيل الزر هنا
        style: style ??
            ButtonStyle(
              backgroundColor: MaterialStateProperty.all(colorBackground),
              foregroundColor: MaterialStateProperty.all(color),
              shape: MaterialStateProperty.all(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6.r),
                  side: BorderSide(color: color, width: 1),
                ),
              ),
            ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: fontSize ?? 12.spMin,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );




Widget defaultTextFieldItem({
  required TextEditingController controller,
  required TextInputType type,
  String? Function(String?)? validate,
  void Function(String)? onSubmit,
  void Function(String)? onChange,
  bool isPassword = false,
  String? label,
  String? hint,
  IconData? prefix,
  IconData? suffix,
  VoidCallback? suffixPressed,
  Color? color,
  double? width,
  double? height,     // لو حاب تثبّت ارتفاع معيّن
  int? maxLines,      // مرّر null للتوسّع الحرّ (خصوصًا للـ multiline)
  int minLines = 1,
  TextInputAction? textInputAction,
  bool enabled = true,
  bool readOnly = false,
}) {
  final isMultiline = type == TextInputType.multiline || (maxLines == null && minLines > 1);

  final field = TextFormField(
    controller: controller,
    keyboardType: type,
    obscureText: isPassword,
    cursorColor: AppColor.primaryColor,
    validator: validate,
    onFieldSubmitted: onSubmit,
    onChanged: onChange,
    enabled: enabled,
    readOnly: readOnly,
    textInputAction: textInputAction ?? (isMultiline ? TextInputAction.newline : TextInputAction.done),
    minLines: isMultiline ? minLines : 1,
    maxLines: isMultiline ? maxLines : 1,
    decoration: InputDecoration(
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: HexColor("#E8EAED")),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: HexColor("#E8EAED"), width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
      hintStyle: AppTextStyles.buttonTextStyle.copyWith(
        color: HexColor("#9C9BA6"),
        fontWeight: FontWeight.normal,
        overflow: TextOverflow.fade,
      ),
      alignLabelWithHint: isMultiline,
      filled: true,
      fillColor: color ?? HexColor("#FDFDFD"),
      labelText: label,
      hintText: hint,
      prefixIcon: prefix != null ? Icon(prefix, color: Colors.black) : null,
      suffixIcon: suffix != null
          ? IconButton(
        onPressed: suffixPressed,
        icon: Icon(suffix, color: Colors.black),
      )
          : null,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );

  // لو بدك ارتفاع ثابت، لفّه بـ SizedBox؛ غير هيك رجّعه مباشرة ليتكيّف
  return SizedBox(
    width: width ?? double.infinity,
    height: height, // اتركها null للتكيّف مع عدد الأسطر
    child: field,
  );
}
Widget defaultTextButton({
  required VoidCallback? function,
  required String text,
  required Color color,
}) => TextButton(
  onPressed: function,
  child: Text(text, style: AppTextStyles.textButtonTextStyle),
);


Widget defaultIconButton({
  required VoidCallback? function,
  required HexColor color,
  required Icon icon,
}) => Container(
  padding: EdgeInsets.only(left: 8),
  width: 45,
  height: 45,
  clipBehavior: Clip.antiAliasWithSaveLayer,
  decoration: ShapeDecoration(shape: CircleBorder(), color: color),

  child: Center(child: IconButton(onPressed: function, icon: icon)),
);

