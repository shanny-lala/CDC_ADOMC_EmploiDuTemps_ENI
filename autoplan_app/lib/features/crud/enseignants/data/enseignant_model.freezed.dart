// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'enseignant_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Enseignant {

 String get id; String get nom; String get prenom; String get email; String? get telephone; String get grade; String? get specialite; int get maxHeuresParSemaine;
/// Create a copy of Enseignant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnseignantCopyWith<Enseignant> get copyWith => _$EnseignantCopyWithImpl<Enseignant>(this as Enseignant, _$identity);

  /// Serializes this Enseignant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Enseignant&&(identical(other.id, id) || other.id == id)&&(identical(other.nom, nom) || other.nom == nom)&&(identical(other.prenom, prenom) || other.prenom == prenom)&&(identical(other.email, email) || other.email == email)&&(identical(other.telephone, telephone) || other.telephone == telephone)&&(identical(other.grade, grade) || other.grade == grade)&&(identical(other.specialite, specialite) || other.specialite == specialite)&&(identical(other.maxHeuresParSemaine, maxHeuresParSemaine) || other.maxHeuresParSemaine == maxHeuresParSemaine));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nom,prenom,email,telephone,grade,specialite,maxHeuresParSemaine);

@override
String toString() {
  return 'Enseignant(id: $id, nom: $nom, prenom: $prenom, email: $email, telephone: $telephone, grade: $grade, specialite: $specialite, maxHeuresParSemaine: $maxHeuresParSemaine)';
}


}

/// @nodoc
abstract mixin class $EnseignantCopyWith<$Res>  {
  factory $EnseignantCopyWith(Enseignant value, $Res Function(Enseignant) _then) = _$EnseignantCopyWithImpl;
@useResult
$Res call({
 String id, String nom, String prenom, String email, String? telephone, String grade, String? specialite, int maxHeuresParSemaine
});




}
/// @nodoc
class _$EnseignantCopyWithImpl<$Res>
    implements $EnseignantCopyWith<$Res> {
  _$EnseignantCopyWithImpl(this._self, this._then);

  final Enseignant _self;
  final $Res Function(Enseignant) _then;

/// Create a copy of Enseignant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nom = null,Object? prenom = null,Object? email = null,Object? telephone = freezed,Object? grade = null,Object? specialite = freezed,Object? maxHeuresParSemaine = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nom: null == nom ? _self.nom : nom // ignore: cast_nullable_to_non_nullable
as String,prenom: null == prenom ? _self.prenom : prenom // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,telephone: freezed == telephone ? _self.telephone : telephone // ignore: cast_nullable_to_non_nullable
as String?,grade: null == grade ? _self.grade : grade // ignore: cast_nullable_to_non_nullable
as String,specialite: freezed == specialite ? _self.specialite : specialite // ignore: cast_nullable_to_non_nullable
as String?,maxHeuresParSemaine: null == maxHeuresParSemaine ? _self.maxHeuresParSemaine : maxHeuresParSemaine // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Enseignant].
extension EnseignantPatterns on Enseignant {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Enseignant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Enseignant() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Enseignant value)  $default,){
final _that = this;
switch (_that) {
case _Enseignant():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Enseignant value)?  $default,){
final _that = this;
switch (_that) {
case _Enseignant() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nom,  String prenom,  String email,  String? telephone,  String grade,  String? specialite,  int maxHeuresParSemaine)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Enseignant() when $default != null:
return $default(_that.id,_that.nom,_that.prenom,_that.email,_that.telephone,_that.grade,_that.specialite,_that.maxHeuresParSemaine);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nom,  String prenom,  String email,  String? telephone,  String grade,  String? specialite,  int maxHeuresParSemaine)  $default,) {final _that = this;
switch (_that) {
case _Enseignant():
return $default(_that.id,_that.nom,_that.prenom,_that.email,_that.telephone,_that.grade,_that.specialite,_that.maxHeuresParSemaine);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nom,  String prenom,  String email,  String? telephone,  String grade,  String? specialite,  int maxHeuresParSemaine)?  $default,) {final _that = this;
switch (_that) {
case _Enseignant() when $default != null:
return $default(_that.id,_that.nom,_that.prenom,_that.email,_that.telephone,_that.grade,_that.specialite,_that.maxHeuresParSemaine);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Enseignant implements Enseignant {
  const _Enseignant({required this.id, required this.nom, required this.prenom, required this.email, this.telephone, required this.grade, this.specialite, required this.maxHeuresParSemaine});
  factory _Enseignant.fromJson(Map<String, dynamic> json) => _$EnseignantFromJson(json);

@override final  String id;
@override final  String nom;
@override final  String prenom;
@override final  String email;
@override final  String? telephone;
@override final  String grade;
@override final  String? specialite;
@override final  int maxHeuresParSemaine;

/// Create a copy of Enseignant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnseignantCopyWith<_Enseignant> get copyWith => __$EnseignantCopyWithImpl<_Enseignant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnseignantToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Enseignant&&(identical(other.id, id) || other.id == id)&&(identical(other.nom, nom) || other.nom == nom)&&(identical(other.prenom, prenom) || other.prenom == prenom)&&(identical(other.email, email) || other.email == email)&&(identical(other.telephone, telephone) || other.telephone == telephone)&&(identical(other.grade, grade) || other.grade == grade)&&(identical(other.specialite, specialite) || other.specialite == specialite)&&(identical(other.maxHeuresParSemaine, maxHeuresParSemaine) || other.maxHeuresParSemaine == maxHeuresParSemaine));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nom,prenom,email,telephone,grade,specialite,maxHeuresParSemaine);

@override
String toString() {
  return 'Enseignant(id: $id, nom: $nom, prenom: $prenom, email: $email, telephone: $telephone, grade: $grade, specialite: $specialite, maxHeuresParSemaine: $maxHeuresParSemaine)';
}


}

/// @nodoc
abstract mixin class _$EnseignantCopyWith<$Res> implements $EnseignantCopyWith<$Res> {
  factory _$EnseignantCopyWith(_Enseignant value, $Res Function(_Enseignant) _then) = __$EnseignantCopyWithImpl;
@override @useResult
$Res call({
 String id, String nom, String prenom, String email, String? telephone, String grade, String? specialite, int maxHeuresParSemaine
});




}
/// @nodoc
class __$EnseignantCopyWithImpl<$Res>
    implements _$EnseignantCopyWith<$Res> {
  __$EnseignantCopyWithImpl(this._self, this._then);

  final _Enseignant _self;
  final $Res Function(_Enseignant) _then;

/// Create a copy of Enseignant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nom = null,Object? prenom = null,Object? email = null,Object? telephone = freezed,Object? grade = null,Object? specialite = freezed,Object? maxHeuresParSemaine = null,}) {
  return _then(_Enseignant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nom: null == nom ? _self.nom : nom // ignore: cast_nullable_to_non_nullable
as String,prenom: null == prenom ? _self.prenom : prenom // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,telephone: freezed == telephone ? _self.telephone : telephone // ignore: cast_nullable_to_non_nullable
as String?,grade: null == grade ? _self.grade : grade // ignore: cast_nullable_to_non_nullable
as String,specialite: freezed == specialite ? _self.specialite : specialite // ignore: cast_nullable_to_non_nullable
as String?,maxHeuresParSemaine: null == maxHeuresParSemaine ? _self.maxHeuresParSemaine : maxHeuresParSemaine // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
