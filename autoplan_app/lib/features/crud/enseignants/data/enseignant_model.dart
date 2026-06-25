import 'package:freezed_annotation/freezed_annotation.dart';

part 'enseignant_model.freezed.dart';
part 'enseignant_model.g.dart';

@freezed
abstract class Enseignant with _$Enseignant {
  const factory Enseignant({
    required String id,
    required String nom,
    required String prenom,
    required String email,
    String? telephone,
    required String grade,
    String? specialite,
    required int maxHeuresParSemaine,
  }) = _Enseignant;

  factory Enseignant.fromJson(Map<String, dynamic> json) => _$EnseignantFromJson(json);
}
