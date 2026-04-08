import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/chef/Home/GroupedOrders.dart';
import 'package:home_chef/chef/Home/OrderRequests.dart';
import 'package:home_chef/chef/Home/RunningOrder.dart';
import 'package:home_chef/chef/Home/cubit.dart';
import 'package:home_chef/chef/Home/state.dart';
import 'package:home_chef/chef/Home/stateReview.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/drawer/drawer.dart';
import 'package:intl/intl.dart';

import '../../shared/components/constant.dart';
import 'AllReviewsScreen.dart';
import 'cubitReview.dart';

class HomeScreen extends StatefulWidget {
  final String chefId;

 const HomeScreen({Key? key, required this.chefId}) : super(key: key);
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedView = 'day';
  final List<String> views = ['day', 'week', 'month'];

  @override
  void initState() {
    super.initState();

    final cubit = HomeChefSalesCubit.get(context);
    final cubitt = ChefReviewsCubit.get(context);
    if ((widget.chefId ?? '').isNotEmpty) {
      cubitt.fetchChefReviews(widget.chefId);
      cubitt.fetchChefReviews(widget.chefId);
    } else {
      print("الـ chefId غير موجود!");
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      cubit.fetchSalesData(selectedView);
      cubit.getPendingOrderCount();
      cubit.getRunningOrderCount();
      cubit.fetchOrdersStatus();
      cubitt.fetchChefReviews(chefId!);
    });


  }

  @override
  Widget build(BuildContext context) {
    var orientation = MediaQuery.of(context).orientation;
    final cubit = HomeChefSalesCubit.get(context);
    final currentData = cubit.salesData[selectedView];
    final revenue = HomeChefSalesCubit.get(context).revenueByPeriod[selectedView] ?? 0;
    final revenueText = NumberFormat.decimalPattern().format(revenue);

    final List<FlSpot> spots = [];
    final List<String> labels = [];

    if (currentData != null) {
      int index = 0;
      currentData.forEach((key, value) {
        spots.add(FlSpot(index.toDouble(), value.toDouble()));
        labels.add(key);
        index++;
      });
    }

    return BlocConsumer<HomeChefSalesCubit, HomeChefSalesStates>(
      listener: (context, state) {
        if (state is RunningOrderCountSuccessState) {
          print("✅ Count loaded");
        }
        if (state is HomeChefSalesSuccessState) {
          showToast(text: "تم تحميل البيانات", state: ToastStates.SUCCESS);
        }
        if (state is OrdersStatusErrorState) {
          showToast(text: state.message, state: ToastStates.EROOR);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: HexColor("F0F5FA"),
          appBar: appbar(
            orientation: orientation,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text('Home', style: AppTextStyles.searchTextStyle)],
            ),
            context: context,
            visibleRight: false,
          ),

          body: SafeArea(
            child: RefreshIndicator(
                color: AppColor.primaryColor,
              onRefresh: () async {
                final sales = HomeChefSalesCubit.get(context);
                final reviews = ChefReviewsCubit.get(context);

                await Future.wait([
                  sales.fetchSalesData(selectedView),
                  sales.getPendingOrderCount(),
                  sales.getRunningOrderCount(),
                  sales.fetchOrdersStatus(),
                  reviews.fetchChefReviews(widget.chefId),
                ]);
              },
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          buildSummaryCard(
                            cubit.runningOrderCount?.toString() ?? "0",
                            "Running Orders",
                            context,
                          ),
                          SizedBox(width: 24),
                          buildSummaryCard(
                            cubit.pendingOrderCount?.toString() ?? "0",
                            "Order Requests",
                            context,
                          ),
                        ],
                      ),
                      buildOrderStatusCards(cubit),
                      SizedBox(height: 24),
                      ///////////////////////////////
                      Container(
                        width: 350,
                        height: 304,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 8.0),
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Total Revenue",
                                          style: AppTextStyles.textFieldStyle
                                              .copyWith(
                                            color: HexColor("#32343E"),
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                          ),
                                        ),
                                        Text(
                                          "\$$revenueText",
                                          style: AppTextStyles.textFieldStyle.copyWith(
                                            color: HexColor("#32343E"),
                                            fontWeight: FontWeight.w700,
                                            fontSize: 22,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Spacer(),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 16.0,
                                    ),
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: HexColor("E8EAED"),
                                          width: 1,
                                        ),
                                      ),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: selectedView,
                                          isDense: true,
                                          onChanged: (value) {
                                            if (value != null) {
                                              setState(() {
                                                selectedView = value;
                                              });
                                              HomeChefSalesCubit.get(
                                                context,
                                              ).fetchSalesData(value);
                                            }
                                          },
              
                                          items:
                                          views.map((v) {
                                            return DropdownMenuItem(
                                              value: v,
                                              child: Text(
                                                v,
                                                style: AppTextStyles
                                                    .textFieldStyle
                                                    .copyWith(
                                                  fontSize: 14,
                                                  fontWeight:
                                                  FontWeight.w500,
                                                  color: HexColor(
                                                    "#9C9BA6",
                                                  ),
                                                ),
                                              ),
                                            );
                                          }).toList(),
                                          icon: Icon(
                                            Icons.keyboard_arrow_down_rounded,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 16),
                                  Text(
                                    "See Details",
                                    style: AppTextStyles.appBarTextStyle.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColor.primaryColor,
                                      decorationThickness: 2.0,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Expanded(
                                child: LayoutBuilder(
                                  builder: (context, constraints) {
                                    final minWidth = spots.length * 60.0;
                                    final chartWidth =
                                    minWidth < constraints.maxWidth
                                        ? constraints.maxWidth
                                        : minWidth;
              
                                    return SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: SizedBox(
                                        width: chartWidth,
                                        child: LineChart(
                                          LineChartData(
                                            gridData: FlGridData(show: false),
                                            titlesData: FlTitlesData(
                                              leftTitles: AxisTitles(
                                                sideTitles: SideTitles(
                                                  showTitles: false,
                                                ),
                                              ),
                                              bottomTitles: AxisTitles(
                                                sideTitles: SideTitles(
                                                  showTitles: true,
                                                  getTitlesWidget: (value, meta) {
                                                    final label =
                                                    (value.toInt() <
                                                        labels.length)
                                                        ? labels[value
                                                        .toInt()]
                                                        : '';
              
                                                    return Text(
                                                      label,
                                                      style: AppTextStyles
                                                          .appBarTextStyle
                                                          .copyWith(
                                                        color: HexColor(
                                                          "#9C9BA6",
                                                        ),
                                                        fontWeight:
                                                        FontWeight.w400,
                                                        fontSize: 9,
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                              topTitles: AxisTitles(
                                                sideTitles: SideTitles(
                                                  showTitles: false,
                                                ),
                                              ),
                                              rightTitles: AxisTitles(
                                                sideTitles: SideTitles(
                                                  showTitles: false,
                                                ),
                                              ),
                                            ),
                                            lineTouchData: LineTouchData(
                                              handleBuiltInTouches: true,
                                              getTouchedSpotIndicator: (
                                                  barData,
                                                  spotIndexes,
                                                  ) {
                                                return spotIndexes.map((index) {
                                                  return TouchedSpotIndicatorData(
                                                    FlLine(
                                                      color:
                                                      AppColor.primaryColor,
                                                      strokeWidth: 3,
                                                    ),
                                                    FlDotData(
                                                      show: true,
                                                      getDotPainter: (
                                                          spot,
                                                          percent,
                                                          barData,
                                                          index,
                                                          ) {
                                                        return FlDotCirclePainter(
                                                          radius: 6,
                                                          color: Colors.white,
                                                          strokeWidth: 3,
                                                          strokeColor:
                                                          AppColor
                                                              .primaryColor,
                                                        );
                                                      },
                                                    ),
                                                  );
                                                }).toList();
                                              },
                                              touchTooltipData: LineTouchTooltipData(
                                                //     tooltipBgColor: HexColor("#32343E"),
                                                //      tooltipRoundedRadius: 12,
                                                getTooltipItems: (touchedSpots) {
                                                  return touchedSpots.map((spot) {
                                                    return LineTooltipItem(
                                                      spot.y.toInt().toString(),
                                                      const TextStyle(
                                                        color: Colors.white,
                                                        fontWeight:
                                                        FontWeight.bold,
                                                        fontSize: 14,
                                                      ),
                                                    );
                                                  }).toList();
                                                },
                                              ),
                                            ),
                                            borderData: FlBorderData(show: false),
                                            lineBarsData: [
                                              LineChartBarData(
                                                spots: spots,
                                                isCurved: true,
                                                color: AppColor.primaryColor,
                                                barWidth: 4,
                                                isStrokeCapRound: true,
                                                belowBarData: BarAreaData(
                                                  show: true,
                                                  gradient: LinearGradient(
                                                    begin: Alignment.topCenter,
                                                    end: Alignment.bottomCenter,
                                                    colors: [
                                                      HexColor("#FFF1F2"),
                                                      HexColor("#FFF1F2"),
                                                      Colors.white54,
                                                    ],
                                                  ),
                                                ),
                                                dotData: FlDotData(show: false),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      ////////////////////////////
                      SizedBox(height: 24,),
                      buildReviewsCard(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildSummaryCard(String count, String title, BuildContext context, {String? statusKey}) {
    return InkWell(
      onTap: () async {
        if (title == 'Running Orders') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => RunningOrdersScreen()),
          );
        } else if (title == 'Order Requests') {
          HomeChefSalesCubit.get(context).getAllGroupedOrders();
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => OrderRequestsScreen()),
          );
        } else if (statusKey != null) {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => GroupedOrdersScreen(
                statusKey: statusKey,
                title: title,
              ),
            ),
          );

          if (result == true) {
            final cubit = HomeChefSalesCubit.get(context);
            cubit.fetchOrdersStatus();
            cubit.getPendingOrderCount();
            cubit.getRunningOrderCount();
          }
        }
      },
      child: Container(
        width: 165.w,
        height: 115.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                count,
                style: AppTextStyles.textFieldStyle.copyWith(
                  fontSize: 52,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 10),
              Text(
                title,
                style: AppTextStyles.textFieldStyle.copyWith(
                  color: HexColor("838799"),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildOrderStatusCards(HomeChefSalesCubit cubit) {
    if (cubit.ordersStatusData != null) {
      final data = cubit.ordersStatusData!;
      final orderStats = [
        {"count": data.pending, "title": "Pending", "key": "pending"},
        {"count": data.scheduledPending, "title": "Scheduled", "key": "scheduled_pending"},
        {"count": data.waitingChefApproval, "title": "Chef Approval", "key": "waiting_chef_approval"},
        {"count": data.waitingDeposit, "title": "Waiting Deposit", "key": "waiting_deposit"},
        {"count": data.depositUnderReview, "title": "Deposit Review", "key": "deposit_under_review"},
      ];

      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24.0),
        child: Wrap(
          spacing: 16,
          runSpacing: 16,
          children: orderStats.map((item) {
            return buildSummaryCard(
              item['count'].toString(),
              item['title'] as String,
              context,
              statusKey: item['key'] as String,
            );
          }).toList(),
        ),
      );
    }

    if (cubit.state is OrdersStatusLoadingState) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24.0),
        child: Center(child:  CircularProgressIndicator(color: AppColor.primaryColor,)),
      );
    }

    if (cubit.state is OrdersStatusErrorState) {
      final msg = (cubit.state as OrdersStatusErrorState).message;
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24.0),
        child: Center(child: Text(msg, style: TextStyle(color: Colors.red))),
      );
    }

    return SizedBox();
  }

  Widget buildReviewsCard() {
    return BlocBuilder<ChefReviewsCubit, ChefReviewsStates>(
      builder: (context, state) {
        // لودينغ
        if (state is ChefReviewsLoadingState) {
          return Container(
            width: 350.w,
            height: 150,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child:  Center(child:  CircularProgressIndicator(color: AppColor.primaryColor,)),
          );
        }

        // خطأ
        if (state is ChefReviewsErrorState) {
          return Container(
            width: 350,
            height: 150,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(state.message, style: const TextStyle(color: Colors.red)),
            ),
          );
        }

        // نجاح
        double avg = 0;
        double total = 0;
        if (state is ChefReviewsSuccessState) {
          avg = state.data.averageRating;      // double
          total = state.data.totalReviews;     // double
        }

        return Container(
          width: 350,
          height: 150,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      "Reviews",
                      style: AppTextStyles.textFieldStyle.copyWith(
                        color: HexColor("#32343E"),
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: () {
                        if (state is ChefReviewsSuccessState) {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => AllReviewsScreen(
                                reviews: state.data.reviews, // <-- List<Review>
                              ),
                            ),
                          );
                        }
                      },
                      child: Text(
                        "See All Reviews",
                        style: AppTextStyles.appBarTextStyle.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColor.primaryColor,
                          decorationThickness: 2.0,
                        ),
                      ),
                    ),

                  ],
                ),
                const SizedBox(height: 40),
                Row(
                  children: [
                    Icon(Icons.star, size: 30.sp, color: AppColor.primaryColor),
                    SizedBox(width: 4.w),
                    Text(
                      avg.toStringAsFixed(1), // مثال: 2.3
                      style: AppTextStyles.bodyTextStyle.copyWith(
                        fontSize: 21,
                        fontWeight: FontWeight.w700,
                        color: AppColor.primaryColor,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      "Total ${total.toStringAsFixed(0)} Reviews", // مثال: 3
                      style: AppTextStyles.textFieldStyle.copyWith(
                        color: HexColor("#32343E"),
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

}