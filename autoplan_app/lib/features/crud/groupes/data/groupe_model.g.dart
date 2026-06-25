// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'groupe_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Groupe _$GroupeFromJson(Map<String, dynamic> json) => _Groupe(
  id: json['id'] as String,
  nom: json['nom'] as String,
  niveau: json['niveau'] as String,
  filiere: json['filiere'] as String?,
  effectif: (json['effectif'] as num).toInt(),
  semestre: (json['semestre'] as num).toInt(),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$GroupeToJson(_Groupe instance) => <String, dynamic>{
  'id': instance.id,
  'nom': instance.nom,
  'niveau': instance.niveau,
  'filiere': instance.filiere,
  'effectif': instance.effectif,
  'semestre': instance.semestre,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};
