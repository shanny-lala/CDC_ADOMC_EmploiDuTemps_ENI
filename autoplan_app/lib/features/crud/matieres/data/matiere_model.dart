import 'package:freezed_annotation/freezed_annotation.dart';

part 'matiere_model.freezed.dart';
part 'matiere_model.g.dart';

@freezed
abstract class Matiere with _$Matiere {
  const factory Matiere({
    required String id,
    required String code,
    required String intitule,
    required int volumeHoraireCM,
    required int volumeHoraireTD,
    required int volumeHoraireTP,
    required int credits,
    required int semestre,
    required String niveau,
    String? filiere,
  }) = _Matiere;

  factory Matiere.fromJson(Map<String, dynamic> json) => _$MatiereFromJson(json);
}
