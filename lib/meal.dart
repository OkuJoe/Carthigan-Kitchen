// this holds the structure for our meals that will be available on th menu and we shall pass it on  to the dummy data

enum Complexity {simple,challenging,hard}
enum Affordability {affordable,pricey,luxurious}


class Meal {
const Meal({required this.id,required this.categories,required this.title,
required this.imageUrl, required this.ingredients,required this.complexity,
required this.affordability, required this.isGluttenfree, required this.isLactosefree,
required this.isVegetarian, required this.isvegan,required this.duration,required this.steps


});





final String id;
final List<String> categories;
final String title;
final String imageUrl;
final List <String> ingredients;
final int duration;
final List<String> steps;
final Complexity complexity;
final Affordability affordability;
final bool isGluttenfree;
final bool isLactosefree;
final bool isvegan;
final bool isVegetarian;

}
