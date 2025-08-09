import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/chef/Home/cubit.dart';
import 'package:home_chef/chef/Home/state.dart';

import '../../shared/components/components.dart';
import '../../shared/styles/colors.dart';
import '../../shared/styles/styles.dart';
import '../../user_screen/component/appbar_component.dart';
import 'CustomBottomNav.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedView = 'day';

  final List<String> views = ['day', 'week', 'month'];

  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      HomeChefSalesCubit.get(context).fetchSalesData(selectedView);
    });
    HomeChefSalesCubit.get(context).getPendingOrderCount();
    HomeChefSalesCubit.get(context).getRunningOrderCount();
  }

  @override
  Widget build(BuildContext context) {
    var orientation = MediaQuery.of(context).orientation;
    final cubit = HomeChefSalesCubit.get(context);
    final currentData = cubit.salesData[selectedView];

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
    print('Sales data for $selectedView: $currentData');

    return BlocConsumer<HomeChefSalesCubit, HomeChefSalesStates>(
      listener: (context, state) {
        if (state is HomeChefSalesSuccessState) {
          // if (state.statusCode == 200) {
          showToast(text: "true", state: ToastStates.SUCCESS);
          //   }
          // else if (state.statusCode == 401) {
          //   showToast(
          //     text: "The user credentials were incorrect.",
          //     state: ToastStates.EROOR,
          //   );
          // }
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
            leadingWidget: Builder(
              builder:
                  (context) =>
                      Directionality.of(context) == TextDirection.rtl
                          ? backIconsRight(
                            onPressed: () => Navigator.pop(context),
                          )
                          : backIconsLeft(
                            onPressed: () => Navigator.pop(context),
                          ),
            ),
            visibleRight: false,
          ),
          body: SafeArea(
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
                        ),
                        SizedBox(width: 24),
                        buildSummaryCard(
                          cubit.pendingOrderCount?.toString() ?? "0",
                          "Order Requests",
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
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
                                        "\$2,241",
                                        style: AppTextStyles.textFieldStyle
                                            .copyWith(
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
                    SizedBox(height: 24),
                    Container(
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
                                Spacer(),
                                Text(
                                  "See All Reviews",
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
                            SizedBox(height: 40),
                            Row(
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.star,
                                      size: 30.sp,
                                      color: AppColor.primaryColor,
                                    ),
                                    SizedBox(width: 4.w),
                                    Text(
                                      "6.9",
                                      style: AppTextStyles.bodyTextStyle
                                          .copyWith(
                                            fontSize: 21,
                                            fontWeight: FontWeight.w700,
                                            color: AppColor.primaryColor,
                                          ),
                                    ),
                                  ],
                                ),
                                SizedBox(width: 16),
                                Text(
                                  "Total 20 Reviews",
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
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildSummaryCard(String count, String title) {
    return Container(
      width: 165,
      height: 115,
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
    );
  }
}
