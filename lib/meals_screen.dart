// this screen shows the meals available on the menu

import 'package:carthigan_diner/meal.dart';
import 'package:carthigan_diner/meal_detail_screen.dart';
import 'package:carthigan_diner/meal_item.dart';
import 'package:flutter/material.dart';
//import 'package:flutter/widgets.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({super.key, required this.meals,  required this.title, required this.ontaggleFavourite});

  final String title;
  final List<Meal> meals;
    final void Function (Meal meals) ontaggleFavourite; 

  void selectMeal (BuildContext context,Meal meal){
    Navigator.of(context).push(MaterialPageRoute(builder: (ctx)=>MealDetailsScreen(meals: meal,ontaggleFavourite: ontaggleFavourite,),),);
  }
  @override
  Widget build(BuildContext context) {
    Widget content = ListView.builder(
      itemCount: meals.length,
      itemBuilder: (ctx, index) => MealItem(meal: meals[index],onselectMeal:(meal){
        selectMeal(context, meal);
      } ,),
    );

    if (meals.isEmpty) {
      content = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('nothing here ', style: Theme.of(context).textTheme.headlineLarge!.copyWith(color: Theme.of(context).colorScheme.onBackground),),
            SizedBox(height: 16),
            Text(
              'Try selecting another category ',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: Theme.of(context).colorScheme.onBackground,
              ),
            ),
          ],
        ),
      );
    }
//if (title==null){
 // return content;
//}
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: content,
    );
  }
}
