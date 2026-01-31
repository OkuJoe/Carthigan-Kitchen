//  this file will store a iwidget that will hold our grid

import 'package:carthigan_diner/category_data.dart';
import 'package:flutter/material.dart';
//import 'package:carthigan_diner/dummy_data.dart';

class CategoryGridItem extends StatelessWidget {
  const CategoryGridItem({super.key, required this.category,required this.onSelectCategory});

final void Function () onSelectCategory;
  final CategoryData
  category; // here we get the category ofwhere we want to get the category info
  @override
  Widget build(BuildContext context) {
    //
    return InkWell( onTap: onSelectCategory // it makes our items tappable 
      ,splashColor: Theme.of(context).primaryColor,
    borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              category.color.withOpacity(0.55),
              category.color.withOpacity(0.9),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomRight,
          ),
        ),
        child: Text(
          category.title,
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Theme.of(context).colorScheme.onBackground,
          ),
        ),
      ),
    );
  }
}
