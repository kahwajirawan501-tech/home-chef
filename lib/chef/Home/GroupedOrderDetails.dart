import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import '../../shared/components/components.dart';
import '../../shared/components/constant.dart';
import '../../user_screen/component/appbar_component.dart';
import '../Model/GroupedOrderModel.dart';
import 'cubit.dart';
import 'state.dart';

class GroupedOrderDetails extends StatelessWidget {
  final GroupedOrderModel order;
  final Function(String status)? onStatusChange;

  const GroupedOrderDetails({
    super.key,
    required this.order,
    this.onStatusChange,
  });

  static const double _kBottomBarHeight = 92;

  String _resolveFinalStatus({
    required String currentStatus,
    required String intent, // 'accepted' | 'rejected'
  }) {
    final s = currentStatus.toLowerCase();

    if (intent == 'rejected') {
      return 'rejected';
    }

    // accept
    if (intent == 'accepted') {
      if (s == 'deposit_under_review') {
        return 'accept';
      }
      if (s == 'scheduled_pending') {
        return 'scheduled_accepted';
      }
      return 'accepted';
    }

    // fallback
    return intent;
  }

  Future<void> _showRejectionDialog(BuildContext context) async {
    final rejectionReasonController = TextEditingController();

    final isRejected = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("أدخل سبب الرفض"),
          content: TextField(
            controller: rejectionReasonController,
            decoration: const InputDecoration(hintText: 'اكتب سبب الرفض هنا'),
            maxLines: 3,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false); // إغلاق بدون إرسال
              },
              child: const Text("إلغاء"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primaryColor, // برتقاليك
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                elevation: 0,
              ),
              onPressed: () {
                if (rejectionReasonController.text.isNotEmpty) {
                  Navigator.pop(context, true); // إرسال الطلب
                } else {
                  showToast(
                    text: 'يرجى إدخال سبب الرفض',
                    state: ToastStates.EROOR,
                  );
                }
              },
              child: const Text("تأكيد الرفض"),
            ),
          ],
        );
      },
    );

    if (isRejected == true) {
      final reason = rejectionReasonController.text;
      await _sendRejectRequest(context, reason); // ننتظر إرسال الطلب
    }
  }

  Future<void> _sendRejectRequest(
      BuildContext context,
      String rejectionReason,
      ) async {
    final cubit = context.read<HomeChefSalesCubit>();

    try {
      // 🔁 استبدال الدالة القديمة بالدالة العامة
      final response = await cubit.reviewDepositRequest(
        orderId: order.id,
        action: "reject",
        reason: rejectionReason,
      );

      if (response != null &&
          response is Map &&
          response.containsKey('status') &&
          response['status'] == 'success') {
        showToast(text: "تم رفض الطلب بنجاح", state: ToastStates.SUCCESS);
        onStatusChange?.call('reject'); // أو اتركها حسب ما تستخدم فوق
      } else {
        showToast(text: "فشل في رفض الطلب", state: ToastStates.EROOR);
      }
    } catch (e) {
      showToast(text: "حدث خطأ أثناء رفض الطلب: $e", state: ToastStates.EROOR);
    }
  }

  Future<void> _confirmAndHandle(
    BuildContext context,
    String intent, // 'accepted' | 'rejected'
  ) async {
    final isAccept = intent == 'accepted';
    final confirm = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("تأكيد"),
            content: Text(
              "هل أنت متأكد من ${isAccept ? 'قبول' : 'رفض'} هذا الطلب؟",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text("إلغاء",
                  style: TextStyle(color: Colors.black),),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primaryColor, // برتقاليك
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  elevation: 0,
                ),
                onPressed: () => Navigator.pop(context, true),
                child: const Text("تأكيد"),
              ),
            ],
          ),
    );

    if (confirm == true) {
      _handleOrderAction(context, intent);
    }
  }

  void _handleOrderAction(BuildContext context, String intent) {
    final cubit = context.read<HomeChefSalesCubit>();
    final current = cubit.order ?? order; // fallback للأمان
    final finalStatus = _resolveFinalStatus(
      currentStatus: current.status,
      intent: intent,
    );
    cubit.updateOrderStatus(current.id, finalStatus);
  }

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<HomeChefSalesCubit, HomeChefSalesStates>(
      listener: (context, state) {
        if (state is OrderStatusSuccessState) {
          showToast(text: "تم تحديث الحالة بنجاح", state: ToastStates.SUCCESS);
          onStatusChange?.call(state.order.status);
        } else if (state is OrderStatusErrorState) {
          showToast(
            text: state.error?.toString() ?? 'حدث خطأ أثناء التحديث',
            state: ToastStates.EROOR,
          );
        }
      },
      builder: (context, state) {
        final cubit = context.read<HomeChefSalesCubit>();
        if (cubit.order == null || cubit.order!.id != order.id) {
          cubit.order = order;
        }

        final currentOrder = cubit.order!;

        final isLoading = state is OrderStatusLoadingState;
        final normalizedStatus = (currentOrder.status ?? '').trim().toLowerCase();

        // تنسيقات التاريخ
        final createdAtDt = DateTime.tryParse(currentOrder.createdAt);
        final formattedDate =
            createdAtDt != null
                ? DateFormat.yMMMd().format(createdAtDt)
                : '--/--/--';
        final formattedTime =
            createdAtDt != null ? DateFormat.Hm().format(createdAtDt) : '--:--';

        // صورة البروفايل
        final profileImagePath = currentOrder.user?.profileImage;
        final hasAvatar = (profileImagePath?.isNotEmpty ?? false);
        final profileImageUrl = hasAvatar ? "$api$profileImagePath" : null;

        // نصوص
        final userName = currentOrder.user?.fullName ?? 'No Name';
        final userEmail = currentOrder.user?.email ?? '';

        return Stack(
          children: [
            Scaffold(
              resizeToAvoidBottomInset: false,
              backgroundColor: AppColor.backgroundColor,
              appBar: appbar(
                orientation: orientation,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('OrderDetails', style: AppTextStyles.searchTextStyle),
                  ],
                ),
                context: context,
                visibleRight: false,
              ),
              body: SafeArea(
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Builder(
                    builder: (context) {
                      final normalizedStatus = (currentOrder.status ?? '').trim().toLowerCase();

                      final content = normalizedStatus == 'deposit_under_review'
                          ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text("الطلب قيد مراجعة العربون", style: AppTextStyles.searchTextStyle),
                          SizedBox(height: 16.h),
                          (currentOrder.depositReceiptImage != null &&
                              currentOrder.depositReceiptImage!.isNotEmpty)
                              ? Image.network(
                            "$api${currentOrder.depositReceiptImage}",
                            width: double.infinity,
                            height: 500.h,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stack) => Image.asset(
                              "assets/images/deposit.png",
                              width: 150.w,
                              height: 150.w,
                              fit: BoxFit.cover,
                            ),
                          )
                              : Image.asset(
                            "assets/images/deposit.png",
                            width: 150.w,
                            height: 150.w,
                            fit: BoxFit.cover,
                          ),
                        ],
                      )
                          : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 🧑 بيانات المستخدم
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 50.r,
                                backgroundImage: (currentOrder.user?.profileImage?.isNotEmpty ?? false)
                                    ? NetworkImage("$api${currentOrder.user!.profileImage!}")
                                    : const AssetImage("assets/images/Image.png") as ImageProvider,
                              ),
                              SizedBox(width: 20.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(userName, style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
                                  SizedBox(height: 6.h),
                                  Text(userEmail, style: TextStyle(color: Colors.grey[600], fontSize: 14.sp)),
                                ],
                              ),
                            ],
                          ),

                          SizedBox(height: 24.h),

                          // 📦 تفاصيل الطلب
                          buildDetailItem("طريقة التوصيل", currentOrder.deliveryMethod),
                          buildDetailItem("نوع الطلب", currentOrder.type),
                          buildDetailItem("الحالة", currentOrder.status),
                          buildDetailItem("بحاجة لعربون؟", currentOrder.needsDeposit ? "نعم" : "لا"),
                          if ((currentOrder.rejectionReason ?? '').isNotEmpty)
                            buildDetailItem("سبب الرفض", currentOrder.rejectionReason!),

                          buildDetailItem("التاريخ", formattedDate),
                          buildDetailItem("الوقت", formattedTime),

                          if ((currentOrder.timeText ?? '').isNotEmpty)
                            buildDetailItem("وقت الحجز", currentOrder.timeText!),
                          if ((currentOrder.dateText ?? '').isNotEmpty)
                            buildDetailItem("تاريخ الحجز (raw)", currentOrder.dateText!),

                          SizedBox(height: 24.h),

                          // 🍽️ العناصر
                          Text("الوجبات المطلوبة", style: AppTextStyles.searchTextStyle),
                          SizedBox(height: 8.h),

                          // خيار 1: الماب القديم (تمام لعدد قليل)
                          // ...currentOrder.items.map((item) => ...).toList(),

                          // خيار 2 (أفضل لو العناصر كتير): ListView.builder بدون سكرول داخلي
                          ListView.builder(
                            itemCount: currentOrder.items.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, i) {
                              final item = currentOrder.items[i];
                              final photo = item.meal.photos.isNotEmpty ? item.meal.photos.first : null;
                              final mealImageUrl = (photo != null && photo.isNotEmpty) ? "$api$photo" : null;
                              return Padding(
                                padding: EdgeInsets.symmetric(vertical: 8.h),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8.r),
                                      child: mealImageUrl != null
                                          ? Image.network(
                                        mealImageUrl,
                                        width: 80.w,
                                        height: 80.w,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) => Image.asset(
                                          "assets/images/Image.png",
                                          width: 80.w,
                                          height: 80.w,
                                          fit: BoxFit.cover,
                                        ),
                                      )
                                          : Image.asset(
                                        "assets/images/Image.png",
                                        width: 80.w,
                                        height: 80.w,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    SizedBox(width: 16.w),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(item.meal.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                                          SizedBox(height: 4.h),
                                          Text("الكمية: ${item.quantity}"),
                                          Text("السعر: ${item.meal.price}"),
                                          if ((item.meal.ingredients ?? '').isNotEmpty)
                                            Text("المكونات: ${item.meal.ingredients}"),
                                          if ((item.note ?? '').isNotEmpty) Text("ملاحظة: ${item.note!}"),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),

                          SizedBox(height: 24.h),

                          // 🏠 العنوان
                          Text("معلومات العنوان", style: AppTextStyles.searchTextStyle),
                          buildDetailItem("ID العنوان", currentOrder.addressId ?? 'غير محدد'),
                          if (currentOrder.hiddenFromUser) buildDetailItem("مخفي عن الزبون", "نعم"),
                          if (currentOrder.hiddenFromDelivery) buildDetailItem("مخفي عن التوصيل", "نعم"),
                        ],
                      );

                      // 👇 سكروول + padding سفلي يساوي ارتفاع الـ bottom bar
                      return SingleChildScrollView(
                        padding: EdgeInsets.only(
                          bottom: _kBottomBarHeight + MediaQuery.of(context).viewPadding.bottom + 16,
                        ),
                        child: content,
                      );
                    },
                  ),
                ),
              ),


              // ✅ أزرار القبول/الرفض + تأكيد
              bottomNavigationBar: Container(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: AppColor.boxColors,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30.r),
                    topRight: Radius.circular(30.r),
                  ),
                ),
                child:
                    orientation == Orientation.portrait
                        ? Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Accept
                            button(
                              onPressed: isLoading ? null : () async {
                                final status = (currentOrder.status ?? '').trim().toLowerCase();
                                if (status == 'deposit_under_review') {
                                  // (اختياري) تأكيد بسيط
                                  final ok = await showDialog<bool>(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: const Text("تأكيد"),
                                      content: const Text("تأكيد قبول العربون؟"),
                                      actions: [
                                        TextButton(
                                          onPressed: () => Navigator.pop(context, false),
                                          child: const Text("إلغاء", style: TextStyle(color: Colors.black)),
                                        ),
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: AppColor.primaryColor,
                                            foregroundColor: Colors.white,
                                          ),
                                          onPressed: () => Navigator.pop(context, true),
                                          child: const Text("تأكيد"),
                                        ),
                                      ],
                                    ),
                                  );

                                  if (ok == true) {
                                    final res = await context.read<HomeChefSalesCubit>().reviewDepositRequest(
                                      orderId: currentOrder.id,
                                      action: "accept",
                                      reason: null, // قبول بدون سبب
                                    );
                                    if (res != null) {
                                      onStatusChange?.call('accept'); // اختياري: لو بدك تحدث الحالة للأب
                                    }
                                  }
                                } else {
                                  // باقي الحالات كالمعتاد
                                  await _confirmAndHandle(context, "accepted");
                                }
                              },
                              text: "Accept",
                            ),

                            SizedBox(height: 16.h),
                            // Reject
                            button(
                              onPressed:
                                  isLoading
                                      ? null
                                      : () {
                                        if (currentOrder.status.toLowerCase() ==
                                            'deposit_under_review') {
                                          _showRejectionDialog(context);
                                        } else {
                                          _confirmAndHandle(
                                            context,
                                            "rejected",
                                          );
                                        }
                                      },
                              text: "Reject",
                            ),
                          ],
                        )
                        : Row(
                          children: [
                            Expanded(
                              child:button(
                                onPressed: isLoading ? null : () async {
                                  final status = (currentOrder.status ?? '').trim().toLowerCase();
                                  if (status == 'deposit_under_review') {
                                    // (اختياري) تأكيد بسيط
                                    final ok = await showDialog<bool>(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: const Text("تأكيد"),
                                        content: const Text("تأكيد قبول العربون؟"),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Navigator.pop(context, false),
                                            child: const Text("إلغاء", style: TextStyle(color: Colors.black)),
                                          ),
                                          ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: AppColor.primaryColor,
                                              foregroundColor: Colors.white,
                                            ),
                                            onPressed: () => Navigator.pop(context, true),
                                            child: const Text("تأكيد"),
                                          ),
                                        ],
                                      ),
                                    );

                                    if (ok == true) {
                                      final res = await context.read<HomeChefSalesCubit>().reviewDepositRequest(
                                        orderId: currentOrder.id,
                                        action: "accept",
                                        reason: null, // قبول بدون سبب
                                      );
                                      if (res != null) {
                                        onStatusChange?.call('accept'); // اختياري: لو بدك تحدث الحالة للأب
                                      }
                                    }
                                  } else {
                                    // باقي الحالات كالمعتاد
                                    await _confirmAndHandle(context, "accepted");
                                  }
                                },
                                text: "Accept",
                              ),

                            ),
                            SizedBox(width: 16.w),
                            Expanded(
                              child: // Reject
                                  button(
                                onPressed:
                                    isLoading
                                        ? null
                                        : () {
                                          if (currentOrder.status
                                                  .toLowerCase() ==
                                              'deposit_under_review') {
                                            _showRejectionDialog(context);
                                          } else {
                                            _confirmAndHandle(
                                              context,
                                              "rejected",
                                            );
                                          }
                                        },
                                text: "Reject",
                              ),
                            ),
                          ],
                        ),
              ),
            ),

            // Overlay لودنغ فوق كل الشاشة أثناء تحديث الحالة
            if (isLoading)
              Container(
                color: Colors.black.withOpacity(0.25),
                child: const Center(child: CircularProgressIndicator()),
              ),
          ],
        );
      },
    );
  }

  Widget buildDetailItem(String title, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.buttonTextStyle.copyWith(
              color: AppColor.textColorSearch,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            value,
            style: AppTextStyles.buttonTextStyle.copyWith(
              color: AppColor.textColorCategories,
            ),
          ),
        ],
      ),
    );
  }
}
