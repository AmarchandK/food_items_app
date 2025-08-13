import 'package:equatable/equatable.dart';
import '../../../data/models/filter.dart';

abstract class FilterState extends Equatable {
  const FilterState();

  @override
  List<Object?> get props => [];
}
class FilterInitial extends FilterState {}

class FilterLoading extends FilterState {}

class FilterLoaded extends FilterState {
  final Filter filter;
  const FilterLoaded(this.filter);
  @override
  List<Object?> get props => [filter];
}

class FilterError extends FilterState {
  final String message;
  const FilterError(this.message);
  @override
  List<Object?> get props => [message];
}
