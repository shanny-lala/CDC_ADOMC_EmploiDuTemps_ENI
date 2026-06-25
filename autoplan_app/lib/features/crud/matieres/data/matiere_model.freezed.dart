// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'matiere_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Matiere {

 String get id; String get code; String get intitule; int get volumeHoraireCM; int get volumeHoraireTD; int get volumeHoraireTP; int get credits; int get semestre; String get niveau; String? get filiere;
/// Create a copy of Matiere
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MatiereCopyWith<Matiere> get copyWith => _$MatiereCopyWithImpl<Matiere>(this as Matiere, _$identity);

  /// Serializes this Matiere to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Matiere&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.intitule, intitule) || other.intitule == intitule)&&(identical(other.volumeHoraireCM, volumeHoraireCM) || other.volumeHoraireCM == volumeHoraireCM)&&(identical(other.volumeHoraireTD, volumeHoraireTD) || other.volumeHoraireTD == volumeHoraireTD)&&(identical(other.volumeHoraireTP, volumeHoraireTP) || other.volumeHoraireTP == volumeHoraireTP)&&(identical(other.credits, credits) || other.credits == credits)&&(identical(other.semestre, semestre) || other.semestre == semestre)&&(identical(other.niveau, niveau) || other.niveau == niveau)&&(identical(other.filiere, filiere) || other.filiere == filiere));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,intitule,volumeHoraireCM,volumeHoraireTD,volumeHoraireTP,credits,semestre,niveau,filiere);

@override
String toString() {
  return 'Matiere(id: $id, code: $code, intitule: $intitule, volumeHoraireCM: $volumeHoraireCM, volumeHoraireTD: $volumeHoraireTD, volumeHoraireTP: $volumeHoraireTP, credits: $credits, semestre: $semestre, niveau: $niveau, filiere: $filiere)';
}


}

/// @nodoc
abstract mixin class $MatiereCopyWith<$Res>  {
  factory $MatiereCopyWith(Matiere value, $Res Function(Matiere) _then) = _$MatiereCopyWithImpl;
@useResult
$Res call({
 String id, String code, String intitule, int volumeHoraireCM, int volumeHoraireTD, int volumeHoraireTP, int credits, int semestre, String niveau, String? filiere
});




}
/// @nodoc
class _$MatiereCopyWithImpl<$Res>
    implements $MatiereCopyWith<$Res> {
  _$MatiereCopyWithImpl(this._self, this._then);

  final Matiere _self;
  final $Res Function(Matiere) _then;

/// Create a copy of Matiere
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? intitule = null,Object? volumeHoraireCM = null,Object? volumeHoraireTD = null,Object? volumeHoraireTP = null,Object? credits = null,Object? semestre = null,Object? niveau = null,Object? filiere = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,intitule: null == intitule ? _self.intitule : intitule // ignore: cast_nullable_to_non_nullable
as String,volumeHoraireCM: null == volumeHoraireCM ? _self.volumeHoraireCM : volumeHoraireCM // ignore: cast_nullable_to_non_nullable
as int,volumeHoraireTD: null == volumeHoraireTD ? _self.volumeHoraireTD : volumeHoraireTD // ignore: cast_nullable_to_non_nullable
as int,volumeHoraireTP: null == volumeHoraireTP ? _self.volumeHoraireTP : volumeHoraireTP // ignore: cast_nullable_to_non_nullable
as int,credits: null == credits ? _self.credits : credits // ignore: cast_nullable_to_non_nullable
as int,semestre: null == semestre ? _self.semestre : semestre // ignore: cast_nullable_to_non_nullable
as int,niveau: null == niveau ? _self.niveau : niveau // ignore: cast_nullable_to_non_nullable
as String,filiere: freezed == filiere ? _self.filiere : filiere // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Matiere].
extension MatierePatterns on Matiere {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Matiere value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Matiere() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Matiere value)  $default,){
final _that = this;
switch (_that) {
case _Matiere():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Matiere value)?  $default,){
final _that = this;
switch (_that) {
case _Matiere() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  String intitule,  int volumeHoraireCM,  int volumeHoraireTD,  int volumeHoraireTP,  int credits,  int semestre,  String niveau,  String? filiere)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Matiere() when $default != null:
return $default(_that.id,_that.code,_that.intitule,_that.volumeHoraireCM,_that.volumeHoraireTD,_that.volumeHoraireTP,_that.credits,_that.semestre,_that.niveau,_that.filiere);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  String intitule,  int volumeHoraireCM,  int volumeHoraireTD,  int volumeHoraireTP,  int credits,  int semestre,  String niveau,  String? filiere)  $default,) {final _that = this;
switch (_that) {
case _Matiere():
return $default(_that.id,_that.code,_that.intitule,_that.volumeHoraireCM,_that.volumeHoraireTD,_that.volumeHoraireTP,_that.credits,_that.semestre,_that.niveau,_that.filiere);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  String intitule,  int volumeHoraireCM,  int volumeHoraireTD,  int volumeHoraireTP,  int credits,  int semestre,  String niveau,  String? filiere)?  $default,) {final _that = this;
switch (_that) {
case _Matiere() when $default != null:
return $default(_that.id,_that.code,_that.intitule,_that.volumeHoraireCM,_that.volumeHoraireTD,_that.volumeHoraireTP,_that.credits,_that.semestre,_that.niveau,_that.filiere);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Matiere implements Matiere {
  const _Matiere({required this.id, required this.code, required this.intitule, required this.volumeHoraireCM, required this.volumeHoraireTD, required this.volumeHoraireTP, required this.credits, required this.semestre, required this.niveau, this.filiere});
  factory _Matiere.fromJson(Map<String, dynamic> json) => _$MatiereFromJson(json);

@override final  String id;
@override final  String code;
@override final  String intitule;
@override final  int volumeHoraireCM;
@override final  int volumeHoraireTD;
@override final  int volumeHoraireTP;
@override final  int credits;
@override final  int semestre;
@override final  String niveau;
@override final  String? filiere;

/// Create a copy of Matiere
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MatiereCopyWith<_Matiere> get copyWith => __$MatiereCopyWithImpl<_Matiere>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MatiereToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Matiere&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.intitule, intitule) || other.intitule == intitule)&&(identical(other.volumeHoraireCM, volumeHoraireCM) || other.volumeHoraireCM == volumeHoraireCM)&&(identical(other.volumeHoraireTD, volumeHoraireTD) || other.volumeHoraireTD == volumeHoraireTD)&&(identical(other.volumeHoraireTP, volumeHoraireTP) || other.volumeHoraireTP == volumeHoraireTP)&&(identical(other.credits, credits) || other.credits == credits)&&(identical(other.semestre, semestre) || other.semestre == semestre)&&(identical(other.niveau, niveau) || other.niveau == niveau)&&(identical(other.filiere, filiere) || other.filiere == filiere));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,intitule,volumeHoraireCM,volumeHoraireTD,volumeHoraireTP,credits,semestre,niveau,filiere);

@override
String toString() {
  return 'Matiere(id: $id, code: $code, intitule: $intitule, volumeHoraireCM: $volumeHoraireCM, volumeHoraireTD: $volumeHoraireTD, volumeHoraireTP: $volumeHoraireTP, credits: $credits, semestre: $semestre, niveau: $niveau, filiere: $filiere)';
}


}

/// @nodoc
abstract mixin class _$MatiereCopyWith<$Res> implements $MatiereCopyWith<$Res> {
  factory _$MatiereCopyWith(_Matiere value, $Res Function(_Matiere) _then) = __$MatiereCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, String intitule, int volumeHoraireCM, int volumeHoraireTD, int volumeHoraireTP, int credits, int semestre, String niveau, String? filiere
});




}
/// @nodoc
class __$MatiereCopyWithImpl<$Res>
    implements _$MatiereCopyWith<$Res> {
  __$MatiereCopyWithImpl(this._self, this._then);

  final _Matiere _self;
  final $Res Function(_Matiere) _then;

/// Create a copy of Matiere
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? intitule = null,Object? volumeHoraireCM = null,Object? volumeHoraireTD = null,Object? volumeHoraireTP = null,Object? credits = null,Object? semestre = null,Object? niveau = null,Object? filiere = freezed,}) {
  return _then(_Matiere(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,intitule: null == intitule ? _self.intitule : intitule // ignore: cast_nullable_to_non_nullable
as String,volumeHoraireCM: null == volumeHoraireCM ? _self.volumeHoraireCM : volumeHoraireCM // ignore: cast_nullable_to_non_nullable
as int,volumeHoraireTD: null == volumeHoraireTD ? _self.volumeHoraireTD : volumeHoraireTD // ignore: cast_nullable_to_non_nullable
as int,volumeHoraireTP: null == volumeHoraireTP ? _self.volumeHoraireTP : volumeHoraireTP // ignore: cast_nullable_to_non_nullable
as int,credits: null == credits ? _self.credits : credits // ignore: cast_nullable_to_non_nullable
as int,semestre: null == semestre ? _self.semestre : semestre // ignore: cast_nullable_to_non_nullable
as int,niveau: null == niveau ? _self.niveau : niveau // ignore: cast_nullable_to_non_nullable
as String,filiere: freezed == filiere ? _self.filiere : filiere // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
