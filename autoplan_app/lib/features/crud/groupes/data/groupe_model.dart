import 'package:freezed_annotation/freezed_annotation.dart';

part 'groupe_model.freezed.dart';
part 'groupe_model.g.dart';

@freezed
abstract class Groupe with _$Groupe {
  const factory Groupe({
    required String id,
    required String nom,
    required String niveau,
    String? filiere,
    required int effectif,
    required int semestre,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Groupe;

  factory Groupe.fromJson(Map<String, dynamic> json) => _$GroupeFromJson(json);
}
