// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'salle_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Salle _$SalleFromJson(Map<String, dynamic> json) => _Salle(
  id: json['id'] as String,
  nom: json['nom'] as String,
  code: json['code'] as String,
  capacite: (json['capacite'] as num).toInt(),
  type: json['type'] as String,
  disponible: json['disponible'] as bool,
);

Map<String, dynamic> _$SalleToJson(_Salle instance) => <String, dynamic>{
  'id': instance.id,
  'nom': instance.nom,
  'code': instance.code,
  'capacite': instance.capacite,
  'type': instance.type,
  'disponible': instance.disponible,
};
