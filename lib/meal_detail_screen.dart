// this screen shows the details of the meals

import 'package:carthigan_diner/meal.dart';
import 'package:flutter/material.dart';

class MealDetailsScreen extends StatelessWidget {
  const MealDetailsScreen({super.key, required this.meals, required this.ontaggleFavourite});
  final Meal meals;
  final void Function (Meal meals) ontaggleFavourite; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(meals.title),
      actions: [IconButton(onPressed: (){ ontaggleFavourite(meals);}, icon: Icon(Icons.star))],
      ),
      body: SingleChildScrollView(
        child: Column( 
          children: [
            Image.network(
              meals.imageUrl,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 14),
            Text(
              'ingredeients',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.onPrimary, fontWeight: FontWeight.bold,
              ),
            ),
            for(final ingredient in meals.ingredients) // we are going thru all the ingredients 
            Text(ingredient, style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Theme.of(context).colorScheme.onBackground),),
            SizedBox(height: 4),
        
            Text(
              'steps',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.onPrimary, fontWeight: FontWeight.bold,
              ),
            ),
        
             SizedBox(height: 4),
        
             for(final step in meals.steps) // we are going thru all the ingredients 
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 8),
              child: Text(step, textAlign: TextAlign.center,style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Theme.of(context).colorScheme.onBackground),),
            ),
        
          ],
        ),
      ),
    );
  }
}
