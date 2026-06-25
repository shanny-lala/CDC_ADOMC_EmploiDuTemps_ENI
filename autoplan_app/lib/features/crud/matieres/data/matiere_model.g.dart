// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'matiere_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Matiere _$MatiereFromJson(Map<String, dynamic> json) => _Matiere(
  id: json['id'] as String,
  code: json['code'] as String,
  intitule: json['intitule'] as String,
  volumeHoraireCM: (json['volumeHoraireCM'] as num).toInt(),
  volumeHoraireTD: (json['volumeHoraireTD'] as num).toInt(),
  volumeHoraireTP: (json['volumeHoraireTP'] as num).toInt(),
  credits: (json['credits'] as num).toInt(),
  semestre: (json['semestre'] as num).toInt(),
  niveau: json['niveau'] as String,
  filiere: json['filiere'] as String?,
);

Map<String, dynamic> _$MatiereToJson(_Matiere instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'intitule': instance.intitule,
  'volumeHoraireCM': instance.volumeHoraireCM,
  'volumeHoraireTD': instance.volumeHoraireTD,
  'volumeHoraireTP': instance.volumeHoraireTP,
  'credits': instance.credits,
  'semestre': instance.semestre,
  'niveau': instance.niveau,
  'filiere': instance.filiere,
};
