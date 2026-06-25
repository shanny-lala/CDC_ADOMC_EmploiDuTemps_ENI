// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'groupe_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Groupe {

 String get id; String get nom; String get niveau; String? get filiere; int get effectif; int get semestre; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of Groupe
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupeCopyWith<Groupe> get copyWith => _$GroupeCopyWithImpl<Groupe>(this as Groupe, _$identity);

  /// Serializes this Groupe to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Groupe&&(identical(other.id, id) || other.id == id)&&(identical(other.nom, nom) || other.nom == nom)&&(identical(other.niveau, niveau) || other.niveau == niveau)&&(identical(other.filiere, filiere) || other.filiere == filiere)&&(identical(other.effectif, effectif) || other.effectif == effectif)&&(identical(other.semestre, semestre) || other.semestre == semestre)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nom,niveau,filiere,effectif,semestre,createdAt,updatedAt);

@override
String toString() {
  return 'Groupe(id: $id, nom: $nom, niveau: $niveau, filiere: $filiere, effectif: $effectif, semestre: $semestre, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $GroupeCopyWith<$Res>  {
  factory $GroupeCopyWith(Groupe value, $Res Function(Groupe) _then) = _$GroupeCopyWithImpl;
@useResult
$Res call({
 String id, String nom, String niveau, String? filiere, int effectif, int semestre, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$GroupeCopyWithImpl<$Res>
    implements $GroupeCopyWith<$Res> {
  _$GroupeCopyWithImpl(this._self, this._then);

  final Groupe _self;
  final $Res Function(Groupe) _then;

/// Create a copy of Groupe
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nom = null,Object? niveau = null,Object? filiere = freezed,Object? effectif = null,Object? semestre = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nom: null == nom ? _self.nom : nom // ignore: cast_nullable_to_non_nullable
as String,niveau: null == niveau ? _self.niveau : niveau // ignore: cast_nullable_to_non_nullable
as String,filiere: freezed == filiere ? _self.filiere : filiere // ignore: cast_nullable_to_non_nullable
as String?,effectif: null == effectif ? _self.effectif : effectif // ignore: cast_nullable_to_non_nullable
as int,semestre: null == semestre ? _self.semestre : semestre // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Groupe].
extension GroupePatterns on Groupe {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Groupe value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Groupe() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Groupe value)  $default,){
final _that = this;
switch (_that) {
case _Groupe():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Groupe value)?  $default,){
final _that = this;
switch (_that) {
case _Groupe() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nom,  String niveau,  String? filiere,  int effectif,  int semestre,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Groupe() when $default != null:
return $default(_that.id,_that.nom,_that.niveau,_that.filiere,_that.effectif,_that.semestre,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nom,  String niveau,  String? filiere,  int effectif,  int semestre,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Groupe():
return $default(_that.id,_that.nom,_that.niveau,_that.filiere,_that.effectif,_that.semestre,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nom,  String niveau,  String? filiere,  int effectif,  int semestre,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Groupe() when $default != null:
return $default(_that.id,_that.nom,_that.niveau,_that.filiere,_that.effectif,_that.semestre,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Groupe implements Groupe {
  const _Groupe({required this.id, required this.nom, required this.niveau, this.filiere, required this.effectif, required this.semestre, this.createdAt, this.updatedAt});
  factory _Groupe.fromJson(Map<String, dynamic> json) => _$GroupeFromJson(json);

@override final  String id;
@override final  String nom;
@override final  String niveau;
@override final  String? filiere;
@override final  int effectif;
@override final  int semestre;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of Groupe
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupeCopyWith<_Groupe> get copyWith => __$GroupeCopyWithImpl<_Groupe>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GroupeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Groupe&&(identical(other.id, id) || other.id == id)&&(identical(other.nom, nom) || other.nom == nom)&&(identical(other.niveau, niveau) || other.niveau == niveau)&&(identical(other.filiere, filiere) || other.filiere == filiere)&&(identical(other.effectif, effectif) || other.effectif == effectif)&&(identical(other.semestre, semestre) || other.semestre == semestre)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nom,niveau,filiere,effectif,semestre,createdAt,updatedAt);

@override
String toString() {
  return 'Groupe(id: $id, nom: $nom, niveau: $niveau, filiere: $filiere, effectif: $effectif, semestre: $semestre, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$GroupeCopyWith<$Res> implements $GroupeCopyWith<$Res> {
  factory _$GroupeCopyWith(_Groupe value, $Res Function(_Groupe) _then) = __$GroupeCopyWithImpl;
@override @useResult
$Res call({
 String id, String nom, String niveau, String? filiere, int effectif, int semestre, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$GroupeCopyWithImpl<$Res>
    implements _$GroupeCopyWith<$Res> {
  __$GroupeCopyWithImpl(this._self, this._then);

  final _Groupe _self;
  final $Res Function(_Groupe) _then;

/// Create a copy of Groupe
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nom = null,Object? niveau = null,Object? filiere = freezed,Object? effectif = null,Object? semestre = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_Groupe(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nom: null == nom ? _self.nom : nom // ignore: cast_nullable_to_non_nullable
as String,niveau: null == niveau ? _self.niveau : niveau // ignore: cast_nullable_to_non_nullable
as String,filiere: freezed == filiere ? _self.filiere : filiere // ignore: cast_nullable_to_non_nullable
as String?,effectif: null == effectif ? _self.effectif : effectif // ignore: cast_nullable_to_non_nullable
as int,semestre: null == semestre ? _self.semestre : semestre // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
