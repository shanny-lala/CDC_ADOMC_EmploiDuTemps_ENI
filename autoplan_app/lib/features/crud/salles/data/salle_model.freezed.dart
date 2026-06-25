// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'salle_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Salle {

 String get id; String get nom; String get code; int get capacite; String get type; bool get disponible;
/// Create a copy of Salle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalleCopyWith<Salle> get copyWith => _$SalleCopyWithImpl<Salle>(this as Salle, _$identity);

  /// Serializes this Salle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Salle&&(identical(other.id, id) || other.id == id)&&(identical(other.nom, nom) || other.nom == nom)&&(identical(other.code, code) || other.code == code)&&(identical(other.capacite, capacite) || other.capacite == capacite)&&(identical(other.type, type) || other.type == type)&&(identical(other.disponible, disponible) || other.disponible == disponible));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nom,code,capacite,type,disponible);

@override
String toString() {
  return 'Salle(id: $id, nom: $nom, code: $code, capacite: $capacite, type: $type, disponible: $disponible)';
}


}

/// @nodoc
abstract mixin class $SalleCopyWith<$Res>  {
  factory $SalleCopyWith(Salle value, $Res Function(Salle) _then) = _$SalleCopyWithImpl;
@useResult
$Res call({
 String id, String nom, String code, int capacite, String type, bool disponible
});




}
/// @nodoc
class _$SalleCopyWithImpl<$Res>
    implements $SalleCopyWith<$Res> {
  _$SalleCopyWithImpl(this._self, this._then);

  final Salle _self;
  final $Res Function(Salle) _then;

/// Create a copy of Salle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nom = null,Object? code = null,Object? capacite = null,Object? type = null,Object? disponible = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nom: null == nom ? _self.nom : nom // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,capacite: null == capacite ? _self.capacite : capacite // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,disponible: null == disponible ? _self.disponible : disponible // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Salle].
extension SallePatterns on Salle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Salle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Salle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Salle value)  $default,){
final _that = this;
switch (_that) {
case _Salle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Salle value)?  $default,){
final _that = this;
switch (_that) {
case _Salle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nom,  String code,  int capacite,  String type,  bool disponible)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Salle() when $default != null:
return $default(_that.id,_that.nom,_that.code,_that.capacite,_that.type,_that.disponible);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nom,  String code,  int capacite,  String type,  bool disponible)  $default,) {final _that = this;
switch (_that) {
case _Salle():
return $default(_that.id,_that.nom,_that.code,_that.capacite,_that.type,_that.disponible);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nom,  String code,  int capacite,  String type,  bool disponible)?  $default,) {final _that = this;
switch (_that) {
case _Salle() when $default != null:
return $default(_that.id,_that.nom,_that.code,_that.capacite,_that.type,_that.disponible);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Salle implements Salle {
  const _Salle({required this.id, required this.nom, required this.code, required this.capacite, required this.type, required this.disponible});
  factory _Salle.fromJson(Map<String, dynamic> json) => _$SalleFromJson(json);

@override final  String id;
@override final  String nom;
@override final  String code;
@override final  int capacite;
@override final  String type;
@override final  bool disponible;

/// Create a copy of Salle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SalleCopyWith<_Salle> get copyWith => __$SalleCopyWithImpl<_Salle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SalleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Salle&&(identical(other.id, id) || other.id == id)&&(identical(other.nom, nom) || other.nom == nom)&&(identical(other.code, code) || other.code == code)&&(identical(other.capacite, capacite) || other.capacite == capacite)&&(identical(other.type, type) || other.type == type)&&(identical(other.disponible, disponible) || other.disponible == disponible));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nom,code,capacite,type,disponible);

@override
String toString() {
  return 'Salle(id: $id, nom: $nom, code: $code, capacite: $capacite, type: $type, disponible: $disponible)';
}


}

/// @nodoc
abstract mixin class _$SalleCopyWith<$Res> implements $SalleCopyWith<$Res> {
  factory _$SalleCopyWith(_Salle value, $Res Function(_Salle) _then) = __$SalleCopyWithImpl;
@override @useResult
$Res call({
 String id, String nom, String code, int capacite, String type, bool disponible
});




}
/// @nodoc
class __$SalleCopyWithImpl<$Res>
    implements _$SalleCopyWith<$Res> {
  __$SalleCopyWithImpl(this._self, this._then);

  final _Salle _self;
  final $Res Function(_Salle) _then;

/// Create a copy of Salle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nom = null,Object? code = null,Object? capacite = null,Object? type = null,Object? disponible = null,}) {
  return _then(_Salle(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nom: null == nom ? _self.nom : nom // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,capacite: null == capacite ? _self.capacite : capacite // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,disponible: null == disponible ? _self.disponible : disponible // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
