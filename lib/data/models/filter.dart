import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'filter.g.dart';

@HiveType(typeId: 1)
class Filter extends Equatable {
  @HiveField(0)
  final bool glutenFree;
  
  @HiveField(1)
  final bool lactoseFree;
  
  @HiveField(2)
  final bool vegFree;
  
  @HiveField(3)
  final bool veganFree;

  const Filter({
    this.glutenFree = false,
    this.lactoseFree = false,
    this.vegFree = false,
    this.veganFree = false,
  });
  Filter copyWith({
    bool? glutenFree,
    bool? lactoseFree,
    bool? vegFree,
    bool? veganFree,
  }) {
    return Filter(
      glutenFree: glutenFree ?? this.glutenFree,
      lactoseFree: lactoseFree ?? this.lactoseFree,
      vegFree: vegFree ?? this.vegFree,
      veganFree: veganFree ?? this.veganFree,
    );
  }

  @override
  List<Object?> get props => [glutenFree, lactoseFree, vegFree, veganFree];
}
