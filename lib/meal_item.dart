//this widget wills show the list of meals with items

import 'package:carthigan_diner/meal.dart';
import 'package:carthigan_diner/meal_item_trait.dart';
import 'package:flutter/material.dart';
import 'package:transparent_image/transparent_image.dart';

class MealItem extends StatelessWidget {
  const MealItem({super.key, required this.meal, required this.onselectMeal});
  final Meal meal;
  final  void Function (Meal meal) onselectMeal;
  String get complexityText{
    return meal.complexity.name[0].toUpperCase() + meal.complexity.name.substring(1); // name gives access to the enum values 
  }

  String get affordabilityText{
    return meal.affordability.name[0].toUpperCase() + meal.affordability.name.substring(1); // name gives access to the enum values 
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      clipBehavior: Clip.hardEdge, // it will help us pass some of the widgets which are ignored by stack widget 
      elevation: 2, // this will give it a small shadow 
      child: InkWell(
        onTap: () { onselectMeal(meal);},
        child: Stack(
          children: [
            FadeInImage(
              placeholder: MemoryImage(kTransparentImage),
              image: NetworkImage(meal.imageUrl),
              fit: BoxFit.cover,// the image not to be distorted 
              height: 200,
              width: double.infinity, // to use as much space as possible 
            ),
            // the image will be loaded very well as transparent in the background
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                color: Colors.black54,
                padding: EdgeInsets.symmetric(horizontal: 44, vertical: 6),
                child: Column(
                  children: [
                    Text(
                      meal.title,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      softWrap: true,
                      overflow: TextOverflow
                          .ellipsis, // it cuts off very long texts and replaces them with dots
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 12),
                    Row(mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                      
                      MealItemTrait(icon: Icons.schedule, label: meal.duration.toString(),),
                      SizedBox(width: 12,),
                      MealItemTrait(icon: Icons.work, label:complexityText),
                      SizedBox(width: 12,),
                      MealItemTrait(icon: Icons.attach_money, label: affordabilityText),

                    ]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
