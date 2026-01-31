// here we are placinh the categories to be shown on the app
import 'package:carthigan_diner/category_data.dart';
import 'package:carthigan_diner/meal.dart';
import 'package:flutter/material.dart';
// these are the categories that will be displayed on the categories screen.

const availableCategories = [
  CategoryData(id: 'c1', title: 'italian', color: Colors.purpleAccent),
  CategoryData(id: 'c2', title: 'quick and easy ', color: Colors.redAccent),
  CategoryData(id: 'c3', title: 'hamburger', color: Colors.orangeAccent),
  CategoryData(id: 'c4', title: 'german', color: Colors.amber),
  CategoryData(id: 'c5', title: 'light and lovely', color: Colors.blue),
  CategoryData(id: 'c6', title: 'exotic', color: Colors.greenAccent),
  CategoryData(id: 'c7', title: 'breakfast ', color: Colors.lightBlue),
  CategoryData(id: 'c8', title: 'asian ', color: Colors.lightGreen),
  CategoryData(id: 'c9', title: 'french', color: Colors.cyanAccent),
  CategoryData(id: 'c10', title: 'summer', color: Colors.yellowAccent),
];

const dummyMeals = [
  Meal(
    id: 'm1',
    categories: ['c1', 'c2'],
    title: 'spaghetti with tomato',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl: 'https://share.google/52UAq8agEFS1lYyyT',
    duration: 20,
    ingredients: ['4 tomatoes', 'salt', 'cooking oil', 'spags'],
    steps: ['cut onions', 'boil water', 'add salt'],
    isGluttenfree: true,
    isLactosefree: true,
    isVegetarian: true,
    isvegan: true,
  ),

Meal(
    id: 'm2',
    categories: ['c3'],
    title: 'kikomando',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl: 'https://share.google/8IwuJ3e7wG9Eb8AKL',
    duration: 20,
    ingredients: ['4 tomatoes', 'salt', 'cooking oil', 'chapat'],
    steps: ['cut onions', 'add chapat', 'add salt'],
    isGluttenfree: true,
    isLactosefree: true,
    isVegetarian: true,
    isvegan: true,
  ),

];
