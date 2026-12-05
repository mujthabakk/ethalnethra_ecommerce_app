// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'filters_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FiltersResponse {

@JsonKey(fromJson: stringListFlexibleFromJson) List<String> get categories;@JsonKey(fromJson: stringListFlexibleFromJson) List<String> get brands;
/// Create a copy of FiltersResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FiltersResponseCopyWith<FiltersResponse> get copyWith => _$FiltersResponseCopyWithImpl<FiltersResponse>(this as FiltersResponse, _$identity);

  /// Serializes this FiltersResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FiltersResponse&&const DeepCollectionEquality().equals(other.categories, categories)&&const DeepCollectionEquality().equals(other.brands, brands));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(categories),const DeepCollectionEquality().hash(brands));

@override
String toString() {
  return 'FiltersResponse(categories: $categories, brands: $brands)';
}


}

/// @nodoc
abstract mixin class $FiltersResponseCopyWith<$Res>  {
  factory $FiltersResponseCopyWith(FiltersResponse value, $Res Function(FiltersResponse) _then) = _$FiltersResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringListFlexibleFromJson) List<String> categories,@JsonKey(fromJson: stringListFlexibleFromJson) List<String> brands
});




}
/// @nodoc
class _$FiltersResponseCopyWithImpl<$Res>
    implements $FiltersResponseCopyWith<$Res> {
  _$FiltersResponseCopyWithImpl(this._self, this._then);

  final FiltersResponse _self;
  final $Res Function(FiltersResponse) _then;

/// Create a copy of FiltersResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categories = null,Object? brands = null,}) {
  return _then(_self.copyWith(
categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<String>,brands: null == brands ? _self.brands : brands // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [FiltersResponse].
extension FiltersResponsePatterns on FiltersResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FiltersResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FiltersResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FiltersResponse value)  $default,){
final _that = this;
switch (_that) {
case _FiltersResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FiltersResponse value)?  $default,){
final _that = this;
switch (_that) {
case _FiltersResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringListFlexibleFromJson)  List<String> categories, @JsonKey(fromJson: stringListFlexibleFromJson)  List<String> brands)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FiltersResponse() when $default != null:
return $default(_that.categories,_that.brands);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringListFlexibleFromJson)  List<String> categories, @JsonKey(fromJson: stringListFlexibleFromJson)  List<String> brands)  $default,) {final _that = this;
switch (_that) {
case _FiltersResponse():
return $default(_that.categories,_that.brands);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: stringListFlexibleFromJson)  List<String> categories, @JsonKey(fromJson: stringListFlexibleFromJson)  List<String> brands)?  $default,) {final _that = this;
switch (_that) {
case _FiltersResponse() when $default != null:
return $default(_that.categories,_that.brands);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _FiltersResponse implements FiltersResponse {
  const _FiltersResponse({@JsonKey(fromJson: stringListFlexibleFromJson) required final  List<String> categories, @JsonKey(fromJson: stringListFlexibleFromJson) required final  List<String> brands}): _categories = categories,_brands = brands;
  factory _FiltersResponse.fromJson(Map<String, dynamic> json) => _$FiltersResponseFromJson(json);

 final  List<String> _categories;
@override@JsonKey(fromJson: stringListFlexibleFromJson) List<String> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

 final  List<String> _brands;
@override@JsonKey(fromJson: stringListFlexibleFromJson) List<String> get brands {
  if (_brands is EqualUnmodifiableListView) return _brands;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_brands);
}


/// Create a copy of FiltersResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FiltersResponseCopyWith<_FiltersResponse> get copyWith => __$FiltersResponseCopyWithImpl<_FiltersResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FiltersResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FiltersResponse&&const DeepCollectionEquality().equals(other._categories, _categories)&&const DeepCollectionEquality().equals(other._brands, _brands));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_categories),const DeepCollectionEquality().hash(_brands));

@override
String toString() {
  return 'FiltersResponse(categories: $categories, brands: $brands)';
}


}

/// @nodoc
abstract mixin class _$FiltersResponseCopyWith<$Res> implements $FiltersResponseCopyWith<$Res> {
  factory _$FiltersResponseCopyWith(_FiltersResponse value, $Res Function(_FiltersResponse) _then) = __$FiltersResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringListFlexibleFromJson) List<String> categories,@JsonKey(fromJson: stringListFlexibleFromJson) List<String> brands
});




}
/// @nodoc
class __$FiltersResponseCopyWithImpl<$Res>
    implements _$FiltersResponseCopyWith<$Res> {
  __$FiltersResponseCopyWithImpl(this._self, this._then);

  final _FiltersResponse _self;
  final $Res Function(_FiltersResponse) _then;

/// Create a copy of FiltersResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categories = null,Object? brands = null,}) {
  return _then(_FiltersResponse(
categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<String>,brands: null == brands ? _self._brands : brands // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
