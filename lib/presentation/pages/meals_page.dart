import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/category.dart';
import '../../data/models/meal.dart';
import '../../data/models/filter.dart';
import '../../data/repositories/meal_repository.dart';
import '../blocs/filter/filter_bloc.dart';
import '../blocs/filter/filter_state.dart';
import '../widgets/meal_item.dart';
import 'meal_detail_page.dart';

class MealsPage extends StatelessWidget {
  final Category category;

  const MealsPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(category.title),
      ),
      body: BlocBuilder<FilterBloc, FilterState>(
        builder: (context, filterState) {
          final filter = filterState is FilterLoaded
              ? filterState.filter
              : const Filter();
          return FutureBuilder<List<Meal>>(
            future: context
                .read<MealRepository>()
                .getFilteredMealsByCategory(category.id, filter),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(
                  child: Text('Error: ${snapshot.error}'),
                );
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(
                  child: Text('No meals found in this category'),
                );
              }
              final meals = snapshot.data!;
              return ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: meals.length,
                itemBuilder: (context, index) {
                  final meal = meals[index];
                  return MealItem(
                    meal: meal,
                    onSelectMeal: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => MealDetailPage(meal: meal),
                        ),
                      );
                    },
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
