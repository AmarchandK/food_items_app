import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';
import '../models/category.dart';
import '../models/meal.dart';
import '../models/filter.dart';

class MealRepository {
  static const String _mealsBoxName = 'meals';
  static const String _categoriesBoxName = 'categories';
  static const String _favoritesBoxName = 'favorites';
  static const String _filterBoxName = 'filter';
  late Box<Meal> _mealsBox;
  late Box<Category> _categoriesBox;
  late Box<String> _favoritesBox;
  late Box<Filter> _filterBox;

  Future<void> init() async {
    _mealsBox = await Hive.openBox<Meal>(_mealsBoxName);
    _categoriesBox = await Hive.openBox<Category>(_categoriesBoxName);
    _favoritesBox = await Hive.openBox<String>(_favoritesBoxName);
    _filterBox = await Hive.openBox<Filter>(_filterBoxName);

    if (_filterBox.isEmpty) {
      await _filterBox.put('filter', const Filter());
    }

    if (_categoriesBox.isEmpty || _mealsBox.isEmpty) {
      await _loadDataFromJson();
    }
  }

  Future<void> _loadDataFromJson() async {
    try {
      final String jsonString = await rootBundle.loadString(
        'assets/data/categories_1.json',
      );
      final Map<String, dynamic> jsonData = json.decode(jsonString);

      final List<dynamic> categoriesJson = jsonData['categories'] ?? [];
      for (var categoryJson in categoriesJson) {
        final category = Category.fromJson(categoryJson);
        await _categoriesBox.put(category.id, category);
      }

      final List<dynamic> mealsJson = jsonData['meals'] ?? [];
      for (var mealJson in mealsJson) {
        final meal = Meal.fromJson(mealJson);
        await _mealsBox.put(meal.id, meal);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Category>> getAllCategories() async {
    return _categoriesBox.values.toList();
  }

  Future<List<Meal>> getAllMeals() async {
    return _mealsBox.values.toList();
  }

  Future<List<Meal>> getMealsByCategory(String categoryId) async {
    final allMeals = _mealsBox.values.toList();
    final categoryMeals = allMeals
        .where((meal) => meal.categories.contains(categoryId))
        .toList();
    return categoryMeals;
  }

  Future<List<Meal>> getFilteredMeals(Filter filter) async {
    return _mealsBox.values.where((meal) {
      if (filter.glutenFree && !meal.isGlutenFree) return false;
      if (filter.lactoseFree && !meal.isLactoseFree) return false;
      if (filter.vegFree && !meal.isVegetarianFree) return false;
      if (filter.veganFree && !meal.isVeganFree) return false;
      return true;
    }).toList();
  }

  Future<List<Meal>> getFilteredMealsByCategory(
    String categoryId,
    Filter filter,
  ) async {
    final categoryMeals = await getMealsByCategory(categoryId);
    return categoryMeals.where((meal) {
      if (filter.glutenFree && !meal.isGlutenFree) return false;
      if (filter.lactoseFree && !meal.isLactoseFree) return false;
      if (filter.vegFree && !meal.isVegetarianFree) return false;
      if (filter.veganFree && !meal.isVeganFree) return false;
      return true;
    }).toList();
  }

  Future<Meal?> getMealById(String id) async {
    return _mealsBox.get(id);
  }

  Future<List<String>> getFavoriteMealIds() async {
    return _favoritesBox.values.toList();
  }

  Future<List<Meal>> getFavoriteMeals() async {
    final favoriteIds = await getFavoriteMealIds();
    return _mealsBox.values
        .where((meal) => favoriteIds.contains(meal.id))
        .toList();
  }
  Future<bool> isFavorite(String mealId) async {
    return _favoritesBox.values.contains(mealId);
  }
  Future<void> toggleFavorite(String mealId) async {
    final isFav = await isFavorite(mealId);
    if (isFav) {
      final key = _favoritesBox.keys.firstWhere(
        (k) => _favoritesBox.get(k) == mealId,
        orElse: () => null,
      );
      if (key != null) {
        await _favoritesBox.delete(key);
      }
    } else {
      await _favoritesBox.add(mealId);
    }
  }
  Future<Filter> getFilter() async {
    return _filterBox.get('filter') ?? const Filter();
  }
  Future<void> updateFilter(Filter filter) async {
    await _filterBox.put('filter', filter);
  }
}
