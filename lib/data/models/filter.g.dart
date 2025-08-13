// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filter.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FilterAdapter extends TypeAdapter<Filter> {
  @override
  final int typeId = 1;

  @override
  Filter read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Filter(
      glutenFree: fields[0] as bool,
      lactoseFree: fields[1] as bool,
      vegFree: fields[2] as bool,
      veganFree: fields[3] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, Filter obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.glutenFree)
      ..writeByte(1)
      ..write(obj.lactoseFree)
      ..writeByte(2)
      ..write(obj.vegFree)
      ..writeByte(3)
      ..write(obj.veganFree);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FilterAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
