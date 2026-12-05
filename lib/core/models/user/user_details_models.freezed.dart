// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_details_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserDetails {

@JsonKey(fromJson: stringFromJson) String? get id; String? get name; String? get username; String? get email; String? get phone; String? get gender;@JsonKey(name: 'reward_coins', fromJson: intFromJson) int get rewardCoins;
/// Create a copy of UserDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserDetailsCopyWith<UserDetails> get copyWith => _$UserDetailsCopyWithImpl<UserDetails>(this as UserDetails, _$identity);

  /// Serializes this UserDetails to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserDetails&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.rewardCoins, rewardCoins) || other.rewardCoins == rewardCoins));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,username,email,phone,gender,rewardCoins);

@override
String toString() {
  return 'UserDetails(id: $id, name: $name, username: $username, email: $email, phone: $phone, gender: $gender, rewardCoins: $rewardCoins)';
}


}

/// @nodoc
abstract mixin class $UserDetailsCopyWith<$Res>  {
  factory $UserDetailsCopyWith(UserDetails value, $Res Function(UserDetails) _then) = _$UserDetailsCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String? id, String? name, String? username, String? email, String? phone, String? gender,@JsonKey(name: 'reward_coins', fromJson: intFromJson) int rewardCoins
});




}
/// @nodoc
class _$UserDetailsCopyWithImpl<$Res>
    implements $UserDetailsCopyWith<$Res> {
  _$UserDetailsCopyWithImpl(this._self, this._then);

  final UserDetails _self;
  final $Res Function(UserDetails) _then;

/// Create a copy of UserDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? username = freezed,Object? email = freezed,Object? phone = freezed,Object? gender = freezed,Object? rewardCoins = null,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,rewardCoins: null == rewardCoins ? _self.rewardCoins : rewardCoins // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UserDetails].
extension UserDetailsPatterns on UserDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserDetails value)  $default,){
final _that = this;
switch (_that) {
case _UserDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserDetails value)?  $default,){
final _that = this;
switch (_that) {
case _UserDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String? id,  String? name,  String? username,  String? email,  String? phone,  String? gender, @JsonKey(name: 'reward_coins', fromJson: intFromJson)  int rewardCoins)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserDetails() when $default != null:
return $default(_that.id,_that.name,_that.username,_that.email,_that.phone,_that.gender,_that.rewardCoins);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String? id,  String? name,  String? username,  String? email,  String? phone,  String? gender, @JsonKey(name: 'reward_coins', fromJson: intFromJson)  int rewardCoins)  $default,) {final _that = this;
switch (_that) {
case _UserDetails():
return $default(_that.id,_that.name,_that.username,_that.email,_that.phone,_that.gender,_that.rewardCoins);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: stringFromJson)  String? id,  String? name,  String? username,  String? email,  String? phone,  String? gender, @JsonKey(name: 'reward_coins', fromJson: intFromJson)  int rewardCoins)?  $default,) {final _that = this;
switch (_that) {
case _UserDetails() when $default != null:
return $default(_that.id,_that.name,_that.username,_that.email,_that.phone,_that.gender,_that.rewardCoins);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _UserDetails implements UserDetails {
  const _UserDetails({@JsonKey(fromJson: stringFromJson) this.id, this.name, this.username, this.email, this.phone, this.gender, @JsonKey(name: 'reward_coins', fromJson: intFromJson) this.rewardCoins = 0});
  factory _UserDetails.fromJson(Map<String, dynamic> json) => _$UserDetailsFromJson(json);

@override@JsonKey(fromJson: stringFromJson) final  String? id;
@override final  String? name;
@override final  String? username;
@override final  String? email;
@override final  String? phone;
@override final  String? gender;
@override@JsonKey(name: 'reward_coins', fromJson: intFromJson) final  int rewardCoins;

/// Create a copy of UserDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserDetailsCopyWith<_UserDetails> get copyWith => __$UserDetailsCopyWithImpl<_UserDetails>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserDetailsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserDetails&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.rewardCoins, rewardCoins) || other.rewardCoins == rewardCoins));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,username,email,phone,gender,rewardCoins);

@override
String toString() {
  return 'UserDetails(id: $id, name: $name, username: $username, email: $email, phone: $phone, gender: $gender, rewardCoins: $rewardCoins)';
}


}

/// @nodoc
abstract mixin class _$UserDetailsCopyWith<$Res> implements $UserDetailsCopyWith<$Res> {
  factory _$UserDetailsCopyWith(_UserDetails value, $Res Function(_UserDetails) _then) = __$UserDetailsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String? id, String? name, String? username, String? email, String? phone, String? gender,@JsonKey(name: 'reward_coins', fromJson: intFromJson) int rewardCoins
});




}
/// @nodoc
class __$UserDetailsCopyWithImpl<$Res>
    implements _$UserDetailsCopyWith<$Res> {
  __$UserDetailsCopyWithImpl(this._self, this._then);

  final _UserDetails _self;
  final $Res Function(_UserDetails) _then;

/// Create a copy of UserDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? username = freezed,Object? email = freezed,Object? phone = freezed,Object? gender = freezed,Object? rewardCoins = null,}) {
  return _then(_UserDetails(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,rewardCoins: null == rewardCoins ? _self.rewardCoins : rewardCoins // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$UpdateUserDetailsResponse {

 String get message; UserDetails get user;
/// Create a copy of UpdateUserDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateUserDetailsResponseCopyWith<UpdateUserDetailsResponse> get copyWith => _$UpdateUserDetailsResponseCopyWithImpl<UpdateUserDetailsResponse>(this as UpdateUserDetailsResponse, _$identity);

  /// Serializes this UpdateUserDetailsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateUserDetailsResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,user);

@override
String toString() {
  return 'UpdateUserDetailsResponse(message: $message, user: $user)';
}


}

/// @nodoc
abstract mixin class $UpdateUserDetailsResponseCopyWith<$Res>  {
  factory $UpdateUserDetailsResponseCopyWith(UpdateUserDetailsResponse value, $Res Function(UpdateUserDetailsResponse) _then) = _$UpdateUserDetailsResponseCopyWithImpl;
@useResult
$Res call({
 String message, UserDetails user
});


$UserDetailsCopyWith<$Res> get user;

}
/// @nodoc
class _$UpdateUserDetailsResponseCopyWithImpl<$Res>
    implements $UpdateUserDetailsResponseCopyWith<$Res> {
  _$UpdateUserDetailsResponseCopyWithImpl(this._self, this._then);

  final UpdateUserDetailsResponse _self;
  final $Res Function(UpdateUserDetailsResponse) _then;

/// Create a copy of UpdateUserDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? user = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserDetails,
  ));
}
/// Create a copy of UpdateUserDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserDetailsCopyWith<$Res> get user {
  
  return $UserDetailsCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [UpdateUserDetailsResponse].
extension UpdateUserDetailsResponsePatterns on UpdateUserDetailsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateUserDetailsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateUserDetailsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateUserDetailsResponse value)  $default,){
final _that = this;
switch (_that) {
case _UpdateUserDetailsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateUserDetailsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateUserDetailsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message,  UserDetails user)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateUserDetailsResponse() when $default != null:
return $default(_that.message,_that.user);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message,  UserDetails user)  $default,) {final _that = this;
switch (_that) {
case _UpdateUserDetailsResponse():
return $default(_that.message,_that.user);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message,  UserDetails user)?  $default,) {final _that = this;
switch (_that) {
case _UpdateUserDetailsResponse() when $default != null:
return $default(_that.message,_that.user);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _UpdateUserDetailsResponse implements UpdateUserDetailsResponse {
  const _UpdateUserDetailsResponse({required this.message, required this.user});
  factory _UpdateUserDetailsResponse.fromJson(Map<String, dynamic> json) => _$UpdateUserDetailsResponseFromJson(json);

@override final  String message;
@override final  UserDetails user;

/// Create a copy of UpdateUserDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateUserDetailsResponseCopyWith<_UpdateUserDetailsResponse> get copyWith => __$UpdateUserDetailsResponseCopyWithImpl<_UpdateUserDetailsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateUserDetailsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateUserDetailsResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,user);

@override
String toString() {
  return 'UpdateUserDetailsResponse(message: $message, user: $user)';
}


}

/// @nodoc
abstract mixin class _$UpdateUserDetailsResponseCopyWith<$Res> implements $UpdateUserDetailsResponseCopyWith<$Res> {
  factory _$UpdateUserDetailsResponseCopyWith(_UpdateUserDetailsResponse value, $Res Function(_UpdateUserDetailsResponse) _then) = __$UpdateUserDetailsResponseCopyWithImpl;
@override @useResult
$Res call({
 String message, UserDetails user
});


@override $UserDetailsCopyWith<$Res> get user;

}
/// @nodoc
class __$UpdateUserDetailsResponseCopyWithImpl<$Res>
    implements _$UpdateUserDetailsResponseCopyWith<$Res> {
  __$UpdateUserDetailsResponseCopyWithImpl(this._self, this._then);

  final _UpdateUserDetailsResponse _self;
  final $Res Function(_UpdateUserDetailsResponse) _then;

/// Create a copy of UpdateUserDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? user = null,}) {
  return _then(_UpdateUserDetailsResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserDetails,
  ));
}

/// Create a copy of UpdateUserDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserDetailsCopyWith<$Res> get user {
  
  return $UserDetailsCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
