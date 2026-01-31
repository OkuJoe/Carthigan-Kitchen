// this screen is for the tabs navigation

import 'package:carthigan_diner/categories.dart';
import 'package:carthigan_diner/filters_screen.dart';
import 'package:carthigan_diner/maindrawer.dart';
import 'package:carthigan_diner/meal.dart';
import 'package:carthigan_diner/meals_screen.dart';
import 'package:flutter/material.dart';

const kinitialFilters ={
    filter.gluttenfree: false,
    filter.lactoseFree:false,
  }; 

class TabsScreen extends StatefulWidget {
  // we are using a stateful widget cos we are switching state
  const TabsScreen({super.key});
  @override
  State<TabsScreen> createState() {
    return _TabsScreenState();
  }
}

class _TabsScreenState extends State<TabsScreen> {
  Map<filter, bool> _selectedfilters = kinitialFilters;
  int _selectedPageIndex = 0;
  final List<Meal> _favoutiteMeals = []; // this ie emppty initially
  void _showInfoMessage(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void _toggleMealstatusFav(Meal meals) {
    final isExisting = _favoutiteMeals.contains(meals);
    if (isExisting) {
      setState(() {
        _favoutiteMeals.remove(meals);
        _showInfoMessage('meal is no longer a favourite');
      });
    }
    // thi will make sure that a meal is added or removed
    else {
      setState(() {
        _favoutiteMeals.add(meals);
        _showInfoMessage('marked as a favourite');
      });
    }
  } // this function should add  a favourite and removing a favourite meal  from the screen

  void _selectPage(int index) {
    setState(() {
      // we call set state to update our selected page
      _selectedPageIndex = index;
    });
  }

  void _setScreen(String identifier) async {
    Navigator.of(context).pop();
    if (identifier == 'filters') {
      final result = await Navigator.of(context).push<Map<filter, bool>>(
        MaterialPageRoute(builder: (ctx) => FiltersScreen()),
      );

      setState(() {
        _selectedfilters=result ??  kinitialFilters;
      });

     
    }

    /*else {
      Navigator.of(context).pop();
    } */
  }

  @override
  Widget build(BuildContext context) {
    Widget activePage = CategoriesScreen(
      ontaggleFavourite: _toggleMealstatusFav,
    );
    var activePageTitle = 'Categories';
    if (_selectedPageIndex == 1) {
      activePage = MealsScreen(
        meals: _favoutiteMeals,
        ontaggleFavourite: _toggleMealstatusFav,
        title: 'favorites',
      );
      activePageTitle = 'favorites ';
    }

    return Scaffold(
      appBar: AppBar(title: Text(activePageTitle)),
      drawer: Maindrawer(onselectScreen: _setScreen),
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedPageIndex,
        onTap: _selectPage,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.set_meal),
            label: 'categories',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'favorites'),
        ],
      ),
    );
  }
}
