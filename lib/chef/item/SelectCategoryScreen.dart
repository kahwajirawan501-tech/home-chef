import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/chef/item/addNewItem.dart';
import 'package:home_chef/chef/item/cubit.dart';
import 'package:home_chef/chef/item/state.dart';
import 'package:home_chef/shared/components/components.dart';

class SelectCategoryScreen extends StatelessWidget {
  final String chefId;

   SelectCategoryScreen({required this.chefId});

  @override
  Widget build(BuildContext context) {

    final cubit = HomeChefAddItemCubit.get(context);

    // ✅ نادينا الدالة هنا حتى تجيب الفئات
    Future.microtask(() {
      if (cubit.categories.isEmpty) {
        cubit.getCategoriesByChef(chefId);
      }
    });
    return Scaffold(
      appBar: AppBar(
        title: Text("Select Category to add new item"),
      ),
      body: BlocBuilder<HomeChefAddItemCubit, HomeChefAddItemStates>(
        builder: (context, state) {
          if (state is HomeChefProfileCategoryLoadingState) {
            return Center(child: CircularProgressIndicator());
          } else if (cubit.categories.isEmpty) {
            return Center(child: Text("No categories found."));
          }

          return ListView.separated(
            padding: EdgeInsets.all(16),
            itemCount: cubit.categories.length,
            separatorBuilder: (_, __) => SizedBox(height: 10),
            itemBuilder: (context, index) {
              final category = cubit.categories[index];
              return ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(color: Colors.grey.shade300),
                ),
                title: Center(child: Text(category.name)),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AddNewItem(categoryId: category.id),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
