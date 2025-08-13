import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/favorites/favorites_bloc.dart';
import '../blocs/favorites/favorites_state.dart';
import '../widgets/meal_item.dart';
import 'meal_detail_page.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesBloc, FavoritesState>(
      builder: (context, state) {
        if (state is FavoritesLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is FavoritesLoaded) {
          if (state.favoriteMeals.isEmpty) {
            return const Center(
              child: Text(
                'You have no favorites yet - start adding some!',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: state.favoriteMeals.length,
            itemBuilder: (context, index) {
              final meal = state.favoriteMeals[index];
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
        } else if (state is FavoritesError) {
          return Center(
            child: Text('Error: ${state.message}'),
          );
        }
        return const Center(child: Text('No favorites available'));
      },
    );
  }
}
