import 'package:freezed_annotation/freezed_annotation.dart';

part 'salle_model.freezed.dart';
part 'salle_model.g.dart';

@freezed
abstract class Salle with _$Salle {
  const factory Salle({
    required String id,
    required String nom,
    required String code,
    required int capacite,
    required String type,
    required bool disponible,
  }) = _Salle;

  factory Salle.fromJson(Map<String, dynamic> json) => _$SalleFromJson(json);
}
