// this screen shows the categorie of food available

//import 'package:carthigan_diner/category_data.dart';
import 'package:carthigan_diner/category_data.dart';
import 'package:carthigan_diner/category_grid_item.dart';
import 'package:carthigan_diner/dummy_data.dart';
//import 'package:carthigan_diner/meal.dart';
import 'package:carthigan_diner/meals_screen.dart';
import 'package:flutter/material.dart';
import 'package:carthigan_diner/meal.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key, required this.ontaggleFavourite});
    final void Function (Meal meals) ontaggleFavourite; 

  void _selectCategories(BuildContext context,CategoryData category) {
    final filteredMeals=dummyMeals.where((Meal) => Meal.categories.contains(category.id)).toList() ; // here we are filteing the list 
    Navigator.push(
      context,
      (MaterialPageRoute(
        builder: (ctx) => MealsScreen(meals: filteredMeals, title: category.title,ontaggleFavourite: ontaggleFavourite,),
      )),
    ); // Nvaigator.of(context).push.(route) going to the next screen
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pick your category ')),
      body: 
       GridView(
        padding: EdgeInsets.all(24),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.5,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        children: [
          //availableCategories.map((CategoryData)=>CategoryGridItem(category: CategoryData)).toList()
          for (final CategoryData in availableCategories)
            CategoryGridItem(category: CategoryData,onSelectCategory: () {
              _selectCategories(context,CategoryData);
            },),
        ],
      ),
    );
    
  }
}
