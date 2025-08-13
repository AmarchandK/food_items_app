import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/meal_repository.dart';
import 'filter_event.dart';
import 'filter_state.dart';

class FilterBloc extends Bloc<FilterEvent, FilterState> {
  final MealRepository mealRepository;
  FilterBloc({required this.mealRepository}) : super(FilterInitial()) {
    on<LoadFilter>(_onLoadFilter);
    on<UpdateGlutenFree>(_onUpdateGlutenFree);
    on<UpdateLactoseFree>(_onUpdateLactoseFree);
    on<UpdateVegFree>(_onUpdateVegFree);
    on<UpdateVeganFree>(_onUpdateVeganFree);
  }
  Future<void> _onLoadFilter(
    LoadFilter event,
    Emitter<FilterState> emit,
  ) async {
    emit(FilterLoading());
    try {
      final filter = await mealRepository.getFilter();
      emit(FilterLoaded(filter));
    } catch (e) {
      emit(FilterError(e.toString()));
    }
  }

  Future<void> _onUpdateGlutenFree(
    UpdateGlutenFree event,
    Emitter<FilterState> emit,
  ) async {
    if (state is FilterLoaded) {
      final currentFilter = (state as FilterLoaded).filter;
      final updatedFilter = currentFilter.copyWith(glutenFree: event.value);
      await mealRepository.updateFilter(updatedFilter);
      emit(FilterLoaded(updatedFilter));
    }
  }
  Future<void> _onUpdateLactoseFree(
    UpdateLactoseFree event,
    Emitter<FilterState> emit,
  ) async {
    if (state is FilterLoaded) {
      final currentFilter = (state as FilterLoaded).filter;
      final updatedFilter = currentFilter.copyWith(lactoseFree: event.value);
      await mealRepository.updateFilter(updatedFilter);
      emit(FilterLoaded(updatedFilter));
    }
  }
  Future<void> _onUpdateVegFree(
    UpdateVegFree event,
    Emitter<FilterState> emit,
  ) async {
    if (state is FilterLoaded) {
      final currentFilter = (state as FilterLoaded).filter;
      final updatedFilter = currentFilter.copyWith(vegFree: event.value);
      await mealRepository.updateFilter(updatedFilter);
      emit(FilterLoaded(updatedFilter));
    }
  }
  Future<void> _onUpdateVeganFree(
    UpdateVeganFree event,
    Emitter<FilterState> emit,
  ) async {
    if (state is FilterLoaded) {
      final currentFilter = (state as FilterLoaded).filter;
      final updatedFilter = currentFilter.copyWith(veganFree: event.value);
      await mealRepository.updateFilter(updatedFilter);
      emit(FilterLoaded(updatedFilter));
    }
  }
}
