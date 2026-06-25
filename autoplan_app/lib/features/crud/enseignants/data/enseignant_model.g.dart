// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enseignant_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Enseignant _$EnseignantFromJson(Map<String, dynamic> json) => _Enseignant(
  id: json['id'] as String,
  nom: json['nom'] as String,
  prenom: json['prenom'] as String,
  email: json['email'] as String,
  telephone: json['telephone'] as String?,
  grade: json['grade'] as String,
  specialite: json['specialite'] as String?,
  maxHeuresParSemaine: (json['maxHeuresParSemaine'] as num).toInt(),
);

Map<String, dynamic> _$EnseignantToJson(_Enseignant instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nom': instance.nom,
      'prenom': instance.prenom,
      'email': instance.email,
      'telephone': instance.telephone,
      'grade': instance.grade,
      'specialite': instance.specialite,
      'maxHeuresParSemaine': instance.maxHeuresParSemaine,
    };
