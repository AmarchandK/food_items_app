import 'package:equatable/equatable.dart';
import '../../../data/models/meal.dart';

abstract class FavoritesState extends Equatable {
  const FavoritesState();

  @override
  List<Object?> get props => [];
}

class FavoritesInitial extends FavoritesState {}

class FavoritesLoading extends FavoritesState {}

class FavoritesLoaded extends FavoritesState {
  final List<Meal> favoriteMeals;
  final Set<String> favoriteIds;

  const FavoritesLoaded({
    required this.favoriteMeals,
    required this.favoriteIds,
  });

  @override
  List<Object?> get props => [favoriteMeals, favoriteIds];
}

class FavoritesError extends FavoritesState {
  final String message;

  const FavoritesError(this.message);

  @override
  List<Object?> get props => [message];
}
