import 'package:equatable/equatable.dart';

abstract class FilterEvent extends Equatable {
  const FilterEvent();

  @override
  List<Object?> get props => [];
}

class LoadFilter extends FilterEvent {}
class UpdateGlutenFree extends FilterEvent {
  final bool value;

  const UpdateGlutenFree(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateLactoseFree extends FilterEvent {
  final bool value;

  const UpdateLactoseFree(this.value);

  @override
  List<Object?> get props => [value];
}
class UpdateVegFree extends FilterEvent {
  final bool value;

  const UpdateVegFree(this.value);

  @override
  List<Object?> get props => [value];
}
class UpdateVeganFree extends FilterEvent {
  final bool value;

  const UpdateVeganFree(this.value);

  @override
  List<Object?> get props => [value];
}
