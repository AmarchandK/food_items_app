// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MealAdapter extends TypeAdapter<Meal> {
  @override
  final int typeId = 0;

  @override
  Meal read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Meal(
      id: fields[0] as String,
      categories: (fields[1] as List).cast<String>(),
      title: fields[2] as String,
      imageUrl: fields[3] as String,
      ingredients: (fields[4] as List).cast<String>(),
      steps: (fields[5] as List).cast<String>(),
      duration: fields[6] as int,
      complexity: fields[7] as Complexity,
      affordability: fields[8] as Affordability,
      isGlutenFree: fields[9] as bool,
      isLactoseFree: fields[10] as bool,
      isVeganFree: fields[11] as bool,
      isVegetarianFree: fields[12] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, Meal obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.categories)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.imageUrl)
      ..writeByte(4)
      ..write(obj.ingredients)
      ..writeByte(5)
      ..write(obj.steps)
      ..writeByte(6)
      ..write(obj.duration)
      ..writeByte(7)
      ..write(obj.complexity)
      ..writeByte(8)
      ..write(obj.affordability)
      ..writeByte(9)
      ..write(obj.isGlutenFree)
      ..writeByte(10)
      ..write(obj.isLactoseFree)
      ..writeByte(11)
      ..write(obj.isVeganFree)
      ..writeByte(12)
      ..write(obj.isVegetarianFree);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MealAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ComplexityAdapter extends TypeAdapter<Complexity> {
  @override
  final int typeId = 3;

  @override
  Complexity read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return Complexity.simple;
      case 1:
        return Complexity.challenging;
      case 2:
        return Complexity.hard;
      default:
        return Complexity.simple;
    }
  }

  @override
  void write(BinaryWriter writer, Complexity obj) {
    switch (obj) {
      case Complexity.simple:
        writer.writeByte(0);
        break;
      case Complexity.challenging:
        writer.writeByte(1);
        break;
      case Complexity.hard:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ComplexityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AffordabilityAdapter extends TypeAdapter<Affordability> {
  @override
  final int typeId = 4;

  @override
  Affordability read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return Affordability.affordable;
      case 1:
        return Affordability.pricey;
      case 2:
        return Affordability.luxurious;
      default:
        return Affordability.affordable;
    }
  }

  @override
  void write(BinaryWriter writer, Affordability obj) {
    switch (obj) {
      case Affordability.affordable:
        writer.writeByte(0);
        break;
      case Affordability.pricey:
        writer.writeByte(1);
        break;
      case Affordability.luxurious:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AffordabilityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Meal _$MealFromJson(Map<String, dynamic> json) => Meal(
      id: json['id'] as String,
      categories: (json['categories'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      title: json['title'] as String,
      imageUrl: json['imageUrl'] as String,
      ingredients: (json['ingredients'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      steps: (json['steps'] as List<dynamic>).map((e) => e as String).toList(),
      duration: (json['duration'] as num).toInt(),
      complexity: $enumDecode(_$ComplexityEnumMap, json['complexity']),
      affordability: $enumDecode(_$AffordabilityEnumMap, json['affordability']),
      isGlutenFree: json['isGlutenFree'] as bool,
      isLactoseFree: json['isLactoseFree'] as bool,
      isVeganFree: json['isVeganFree'] as bool,
      isVegetarianFree: json['isVegetarianFree'] as bool,
    );

Map<String, dynamic> _$MealToJson(Meal instance) => <String, dynamic>{
      'id': instance.id,
      'categories': instance.categories,
      'title': instance.title,
      'imageUrl': instance.imageUrl,
      'ingredients': instance.ingredients,
      'steps': instance.steps,
      'duration': instance.duration,
      'complexity': _$ComplexityEnumMap[instance.complexity]!,
      'affordability': _$AffordabilityEnumMap[instance.affordability]!,
      'isGlutenFree': instance.isGlutenFree,
      'isLactoseFree': instance.isLactoseFree,
      'isVeganFree': instance.isVeganFree,
      'isVegetarianFree': instance.isVegetarianFree,
    };

const _$ComplexityEnumMap = {
  Complexity.simple: 'Simple',
  Complexity.challenging: 'Challenging',
  Complexity.hard: 'Hard',
};

const _$AffordabilityEnumMap = {
  Affordability.affordable: 'Affordable',
  Affordability.pricey: 'Pricey',
  Affordability.luxurious: 'Luxurious',
};
