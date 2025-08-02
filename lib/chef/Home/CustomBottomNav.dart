import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/chef/Home/HomeScreen.dart';
import 'package:home_chef/chef/Notification/NotificationScreen.dart';
import 'package:home_chef/chef/item/addNewItem.dart';
import 'package:home_chef/chef/order/pendingOrder.dart' show PendingOrder;
import 'package:home_chef/chef/profile/profile.dart';
import 'package:home_chef/shared/styles/colors.dart';

import '../../shared/network/local/cache_helper.dart';
import '../item/SelectCategoryScreen.dart';


class CustomBottomNav extends StatefulWidget {
  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {


  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    final chefId = CacheHelper.getData(key: 'id');
    print("Cached chefId: $chefId");

    final List<Widget> screens = [
      HomeScreen(),
      PendingOrder(),
      SelectCategoryScreen(chefId: chefId,),
      NotificationScreen(),
    if (chefId.isNotEmpty)
    ProfileScreen(chefId: chefId)
    else
    const Center(child: Text("No Chef ID found!")),
    ];

    return Scaffold(
      backgroundColor: Colors.grey,
      body: screens[currentIndex],
      bottomNavigationBar: BottomAppBar(
       // shape: CircularNotchedRectangle(),
       // notchMargin: 0.1,
        elevation: 10,
        color: Colors.white,
        child: Container(
          height: 45,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.white,

          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  _buildNavItem(icon: Icons.home_outlined, index: 0),
                  SizedBox(width: 50),
                  _buildNavItem(icon: Icons.receipt_long, index: 1),
                ],
              ),
              Row(
                children: [
                  _buildNavItem(icon: Icons.notifications_none_outlined, index: 3),
                  SizedBox(width: 50),
                  _buildNavItem(icon: Icons.person_outline, index: 4),
                ],
              ),
            ],
          ),
        ),


      ),
     floatingActionButton: Transform.translate(
        offset: Offset(0, 30), //
    child: FloatingActionButton(
    onPressed: () {
    setState(() {
    currentIndex = 2;
    });
    },
    backgroundColor: HexColor("#FFF1F2"),
    shape: CircleBorder(
    side: BorderSide(color: AppColor.primaryColor, width: 2),
    ),
    child: Icon(Icons.add, color: AppColor.primaryColor),
    ),
    ),

    floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildNavItem({required IconData icon, required int index}) {
    final isSelected = currentIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          currentIndex = index;
        });
      },
      child: Icon(
        icon,
        color: isSelected ? AppColor.primaryColor : HexColor("#AFAFAF"),
        size: 28,
      ),
    );
  }
}
