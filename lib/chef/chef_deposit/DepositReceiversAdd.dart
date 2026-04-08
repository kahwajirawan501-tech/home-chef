import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';

import 'cubit/cubit.dart';
import 'cubit/states.dart';
import 'package:home_chef/shared/components/components.dart'; // افترضت أن هذا المكون موجود كما في التصميم السابق

class DepositSettingsScreen extends StatefulWidget {
  const DepositSettingsScreen({super.key});

  @override
  State<DepositSettingsScreen> createState() => _DepositSettingsScreenState();
}

class _DepositSettingsScreenState extends State<DepositSettingsScreen> {
  var depositThreshold=TextEditingController();

  var depositPercentage=TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    // عند تحميل الشاشة، استرجاع البيانات السابقة من الكاش
    Future.microtask(() async {
      final cubit = DepositCubit.of(context);
      final depositData = CacheHelper.getData(key: 'depositData') ?? {};
      setState(() {
     ////   depositThreshold = depositData['depositThreshold']?.toString() ?? '';
     //   depositPercentage = depositData['depositPercentage']?.toString() ?? '';
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DepositCubit, HomeChefUpdateDepositStates>(
      listener: (context, state) {
        if (state is HomeChefUpdateDepositSaved) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('تم حفظ إعدادات الرعبون بنجاح')),
          );
          Navigator.pop(context);
        }
        if (state is HomeChefUpdateDepositError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('فشل الحفظ: ${state.errorMessage}')),
          );
        }
      },

      builder: (context, state) {
        final cubit = DepositCubit.of(context);
        final bool loading = state is HomeChefUpdateDepositLoading;
        Orientation orientation = MediaQuery.of(context).orientation;

        return Stack(
         children: [
          Scaffold(
          backgroundColor: AppColor.backgroundColor,
          appBar: appbar(orientation: orientation,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("إعدادات الرعبون",style: AppTextStyles.searchTextStyle,),
                ],
              ), context: context,
              leadingWidget: Builder(

                  builder: (context) =>Directionality.of(context) == TextDirection.rtl?backIconsRight(onPressed: () {
                    Navigator.pop(context);
                  },):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                    Navigator.pop(context);
                  },):Text("")
              ),

              visibleRight: true),

          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0.w, vertical: 16.h),
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("الحد الأدنى للإيداع", style: AppTextStyles.textFieldStyle),
                    SizedBox(height: 16.h),
                    defaultTextFieldLog(
                      controller: depositThreshold,
                      type: TextInputType.number,
                      hint: "أدخل الحد الأدنى للإيداع",
                      validate: (String? value) {
                        if (value!.isEmpty) {
                          return "الحد الأدنى للإيداع يجب أن لا يكون فارغاً";
                        }
                        return null;
                      },
                      // onChange غير ضروري
                    ),

                    SizedBox(height: 16.h),
                    Text("النسبة المئوية للإيداع", style: AppTextStyles.textFieldStyle),
                    SizedBox(height: 16.h),
                    defaultTextFieldLog(
                      controller: depositPercentage,
                      type: TextInputType.number,
                      hint: "أدخل النسبة المئوية للإيداع",
                      validate: (String? value) {
                        if (value!.isEmpty) {
                          return "النسبة المئوية للإيداع يجب أن لا تكون فارغة";
                        }
                        return null;
                      },
                      // onChange غير ضروري
                    ),

                    SizedBox(height: 16.h),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(16.0),
            child: button(
              onPressed: loading
                  ? null
                  : () {
                if (formKey.currentState!.validate()) {
                  cubit.updateDepositSettings(
                    depositThreshold: depositThreshold.text,
                    depositPercentage: depositPercentage.text,
                  );
                }
              },
              text: "حفظ",
            ),
          ),


        ),

        if (state is HomeChefUpdateDepositLoading)
        Container(
        color: Colors.black.withOpacity(0.2),
        child: Center(
        child: CircularProgressIndicator(color: AppColor.primaryColor),
        ),
        ),

         ], );
      },
    );
  }
}
