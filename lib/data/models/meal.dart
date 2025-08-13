import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'meal.g.dart';

@JsonSerializable()
@HiveType(typeId: 0)
class Meal extends Equatable {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final List<String> categories;
  
  @HiveField(2)
  final String title;
  
  @HiveField(3)
  final String imageUrl;
  
  @HiveField(4)
  final List<String> ingredients;
  
  @HiveField(5)
  final List<String> steps;
  
  @HiveField(6)
  final int duration;
  
  @HiveField(7)
  final Complexity complexity;
  
  @HiveField(8)
  final Affordability affordability;
  
  @HiveField(9)
  final bool isGlutenFree;
  
  @HiveField(10)
  final bool isLactoseFree;
  
  @HiveField(11)
  final bool isVeganFree;
  
  @HiveField(12)
  final bool isVegetarianFree;
  const Meal({
    required this.id,
    required this.categories,
    required this.title,
    required this.imageUrl,
    required this.ingredients,
    required this.steps,
    required this.duration,
    required this.complexity,
    required this.affordability,
    required this.isGlutenFree,
    required this.isLactoseFree,
    required this.isVeganFree,
    required this.isVegetarianFree,
  });

  factory Meal.fromJson(Map<String, dynamic> json) => _$MealFromJson(json);
  Map<String, dynamic> toJson() => _$MealToJson(this);

  @override
  List<Object?> get props => [
        id,
        categories,
        title,
        imageUrl,
        ingredients,
        steps,
        duration,
        complexity,
        affordability,
        isGlutenFree,
        isLactoseFree,
        isVeganFree,
        isVegetarianFree,
      ];
}

@HiveType(typeId: 3)
@JsonEnum()
enum Complexity {
  @HiveField(0)
  @JsonValue('Simple')
  simple,
  @HiveField(1)
  @JsonValue('Challenging')
  challenging,
  @HiveField(2)
  @JsonValue('Hard')
  hard,
}

@HiveType(typeId: 4)
@JsonEnum()
enum Affordability {
  @HiveField(0)
  @JsonValue('Affordable')
  affordable,
  @HiveField(1)
  @JsonValue('Pricey')
  pricey,
  @HiveField(2)
  @JsonValue('Luxurious')
  luxurious,
}
