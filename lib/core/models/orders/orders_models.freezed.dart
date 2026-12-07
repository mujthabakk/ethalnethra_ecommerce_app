// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'orders_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderListItem {

@JsonKey(fromJson: stringFromJson) String get id;@JsonKey(name: 'order_number') String get orderNumber; String get status;@JsonKey(name: 'order_type') String get orderType;@JsonKey(name: 'created_at') String get date;@JsonKey(name: 'dispatch_date') String get dispatchDate;@JsonKey() String get notes;@JsonKey(fromJson: doubleFromJson) double get subtotal;@JsonKey(fromJson: doubleFromJson) double get discount;@JsonKey(fromJson: doubleFromJson) double get total;
/// Create a copy of OrderListItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderListItemCopyWith<OrderListItem> get copyWith => _$OrderListItemCopyWithImpl<OrderListItem>(this as OrderListItem, _$identity);

  /// Serializes this OrderListItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderListItem&&(identical(other.id, id) || other.id == id)&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&(identical(other.status, status) || other.status == status)&&(identical(other.orderType, orderType) || other.orderType == orderType)&&(identical(other.date, date) || other.date == date)&&(identical(other.dispatchDate, dispatchDate) || other.dispatchDate == dispatchDate)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,orderNumber,status,orderType,date,dispatchDate,notes,subtotal,discount,total);

@override
String toString() {
  return 'OrderListItem(id: $id, orderNumber: $orderNumber, status: $status, orderType: $orderType, date: $date, dispatchDate: $dispatchDate, notes: $notes, subtotal: $subtotal, discount: $discount, total: $total)';
}


}

/// @nodoc
abstract mixin class $OrderListItemCopyWith<$Res>  {
  factory $OrderListItemCopyWith(OrderListItem value, $Res Function(OrderListItem) _then) = _$OrderListItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id,@JsonKey(name: 'order_number') String orderNumber, String status,@JsonKey(name: 'order_type') String orderType,@JsonKey(name: 'created_at') String date,@JsonKey(name: 'dispatch_date') String dispatchDate,@JsonKey() String notes,@JsonKey(fromJson: doubleFromJson) double subtotal,@JsonKey(fromJson: doubleFromJson) double discount,@JsonKey(fromJson: doubleFromJson) double total
});




}
/// @nodoc
class _$OrderListItemCopyWithImpl<$Res>
    implements $OrderListItemCopyWith<$Res> {
  _$OrderListItemCopyWithImpl(this._self, this._then);

  final OrderListItem _self;
  final $Res Function(OrderListItem) _then;

/// Create a copy of OrderListItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? orderNumber = null,Object? status = null,Object? orderType = null,Object? date = null,Object? dispatchDate = null,Object? notes = null,Object? subtotal = null,Object? discount = null,Object? total = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,orderNumber: null == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,orderType: null == orderType ? _self.orderType : orderType // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,dispatchDate: null == dispatchDate ? _self.dispatchDate : dispatchDate // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderListItem].
extension OrderListItemPatterns on OrderListItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderListItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderListItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderListItem value)  $default,){
final _that = this;
switch (_that) {
case _OrderListItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderListItem value)?  $default,){
final _that = this;
switch (_that) {
case _OrderListItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(name: 'order_number')  String orderNumber,  String status, @JsonKey(name: 'order_type')  String orderType, @JsonKey(name: 'created_at')  String date, @JsonKey(name: 'dispatch_date')  String dispatchDate, @JsonKey()  String notes, @JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(fromJson: doubleFromJson)  double discount, @JsonKey(fromJson: doubleFromJson)  double total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderListItem() when $default != null:
return $default(_that.id,_that.orderNumber,_that.status,_that.orderType,_that.date,_that.dispatchDate,_that.notes,_that.subtotal,_that.discount,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(name: 'order_number')  String orderNumber,  String status, @JsonKey(name: 'order_type')  String orderType, @JsonKey(name: 'created_at')  String date, @JsonKey(name: 'dispatch_date')  String dispatchDate, @JsonKey()  String notes, @JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(fromJson: doubleFromJson)  double discount, @JsonKey(fromJson: doubleFromJson)  double total)  $default,) {final _that = this;
switch (_that) {
case _OrderListItem():
return $default(_that.id,_that.orderNumber,_that.status,_that.orderType,_that.date,_that.dispatchDate,_that.notes,_that.subtotal,_that.discount,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(name: 'order_number')  String orderNumber,  String status, @JsonKey(name: 'order_type')  String orderType, @JsonKey(name: 'created_at')  String date, @JsonKey(name: 'dispatch_date')  String dispatchDate, @JsonKey()  String notes, @JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(fromJson: doubleFromJson)  double discount, @JsonKey(fromJson: doubleFromJson)  double total)?  $default,) {final _that = this;
switch (_that) {
case _OrderListItem() when $default != null:
return $default(_that.id,_that.orderNumber,_that.status,_that.orderType,_that.date,_that.dispatchDate,_that.notes,_that.subtotal,_that.discount,_that.total);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _OrderListItem implements OrderListItem {
  const _OrderListItem({@JsonKey(fromJson: stringFromJson) required this.id, @JsonKey(name: 'order_number') required this.orderNumber, required this.status, @JsonKey(name: 'order_type') this.orderType = '', @JsonKey(name: 'created_at') this.date = '', @JsonKey(name: 'dispatch_date') this.dispatchDate = '', @JsonKey() this.notes = '', @JsonKey(fromJson: doubleFromJson) this.subtotal = 0, @JsonKey(fromJson: doubleFromJson) this.discount = 0, @JsonKey(fromJson: doubleFromJson) required this.total});
  factory _OrderListItem.fromJson(Map<String, dynamic> json) => _$OrderListItemFromJson(json);

@override@JsonKey(fromJson: stringFromJson) final  String id;
@override@JsonKey(name: 'order_number') final  String orderNumber;
@override final  String status;
@override@JsonKey(name: 'order_type') final  String orderType;
@override@JsonKey(name: 'created_at') final  String date;
@override@JsonKey(name: 'dispatch_date') final  String dispatchDate;
@override@JsonKey() final  String notes;
@override@JsonKey(fromJson: doubleFromJson) final  double subtotal;
@override@JsonKey(fromJson: doubleFromJson) final  double discount;
@override@JsonKey(fromJson: doubleFromJson) final  double total;

/// Create a copy of OrderListItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderListItemCopyWith<_OrderListItem> get copyWith => __$OrderListItemCopyWithImpl<_OrderListItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderListItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderListItem&&(identical(other.id, id) || other.id == id)&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&(identical(other.status, status) || other.status == status)&&(identical(other.orderType, orderType) || other.orderType == orderType)&&(identical(other.date, date) || other.date == date)&&(identical(other.dispatchDate, dispatchDate) || other.dispatchDate == dispatchDate)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,orderNumber,status,orderType,date,dispatchDate,notes,subtotal,discount,total);

@override
String toString() {
  return 'OrderListItem(id: $id, orderNumber: $orderNumber, status: $status, orderType: $orderType, date: $date, dispatchDate: $dispatchDate, notes: $notes, subtotal: $subtotal, discount: $discount, total: $total)';
}


}

/// @nodoc
abstract mixin class _$OrderListItemCopyWith<$Res> implements $OrderListItemCopyWith<$Res> {
  factory _$OrderListItemCopyWith(_OrderListItem value, $Res Function(_OrderListItem) _then) = __$OrderListItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id,@JsonKey(name: 'order_number') String orderNumber, String status,@JsonKey(name: 'order_type') String orderType,@JsonKey(name: 'created_at') String date,@JsonKey(name: 'dispatch_date') String dispatchDate,@JsonKey() String notes,@JsonKey(fromJson: doubleFromJson) double subtotal,@JsonKey(fromJson: doubleFromJson) double discount,@JsonKey(fromJson: doubleFromJson) double total
});




}
/// @nodoc
class __$OrderListItemCopyWithImpl<$Res>
    implements _$OrderListItemCopyWith<$Res> {
  __$OrderListItemCopyWithImpl(this._self, this._then);

  final _OrderListItem _self;
  final $Res Function(_OrderListItem) _then;

/// Create a copy of OrderListItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? orderNumber = null,Object? status = null,Object? orderType = null,Object? date = null,Object? dispatchDate = null,Object? notes = null,Object? subtotal = null,Object? discount = null,Object? total = null,}) {
  return _then(_OrderListItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,orderNumber: null == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,orderType: null == orderType ? _self.orderType : orderType // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,dispatchDate: null == dispatchDate ? _self.dispatchDate : dispatchDate // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$OrdersListResponse {

 List<OrderListItem> get orders;@JsonKey(fromJson: intFromJson) int get totalCount;@JsonKey(name: 'current_page', fromJson: intFromJson) int get currentPage;@JsonKey(name: 'last_page', fromJson: intFromJson) int get lastPage;
/// Create a copy of OrdersListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrdersListResponseCopyWith<OrdersListResponse> get copyWith => _$OrdersListResponseCopyWithImpl<OrdersListResponse>(this as OrdersListResponse, _$identity);

  /// Serializes this OrdersListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrdersListResponse&&const DeepCollectionEquality().equals(other.orders, orders)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(orders),totalCount,currentPage,lastPage);

@override
String toString() {
  return 'OrdersListResponse(orders: $orders, totalCount: $totalCount, currentPage: $currentPage, lastPage: $lastPage)';
}


}

/// @nodoc
abstract mixin class $OrdersListResponseCopyWith<$Res>  {
  factory $OrdersListResponseCopyWith(OrdersListResponse value, $Res Function(OrdersListResponse) _then) = _$OrdersListResponseCopyWithImpl;
@useResult
$Res call({
 List<OrderListItem> orders,@JsonKey(fromJson: intFromJson) int totalCount,@JsonKey(name: 'current_page', fromJson: intFromJson) int currentPage,@JsonKey(name: 'last_page', fromJson: intFromJson) int lastPage
});




}
/// @nodoc
class _$OrdersListResponseCopyWithImpl<$Res>
    implements $OrdersListResponseCopyWith<$Res> {
  _$OrdersListResponseCopyWithImpl(this._self, this._then);

  final OrdersListResponse _self;
  final $Res Function(OrdersListResponse) _then;

/// Create a copy of OrdersListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orders = null,Object? totalCount = null,Object? currentPage = null,Object? lastPage = null,}) {
  return _then(_self.copyWith(
orders: null == orders ? _self.orders : orders // ignore: cast_nullable_to_non_nullable
as List<OrderListItem>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OrdersListResponse].
extension OrdersListResponsePatterns on OrdersListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrdersListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrdersListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrdersListResponse value)  $default,){
final _that = this;
switch (_that) {
case _OrdersListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrdersListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _OrdersListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<OrderListItem> orders, @JsonKey(fromJson: intFromJson)  int totalCount, @JsonKey(name: 'current_page', fromJson: intFromJson)  int currentPage, @JsonKey(name: 'last_page', fromJson: intFromJson)  int lastPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrdersListResponse() when $default != null:
return $default(_that.orders,_that.totalCount,_that.currentPage,_that.lastPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<OrderListItem> orders, @JsonKey(fromJson: intFromJson)  int totalCount, @JsonKey(name: 'current_page', fromJson: intFromJson)  int currentPage, @JsonKey(name: 'last_page', fromJson: intFromJson)  int lastPage)  $default,) {final _that = this;
switch (_that) {
case _OrdersListResponse():
return $default(_that.orders,_that.totalCount,_that.currentPage,_that.lastPage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<OrderListItem> orders, @JsonKey(fromJson: intFromJson)  int totalCount, @JsonKey(name: 'current_page', fromJson: intFromJson)  int currentPage, @JsonKey(name: 'last_page', fromJson: intFromJson)  int lastPage)?  $default,) {final _that = this;
switch (_that) {
case _OrdersListResponse() when $default != null:
return $default(_that.orders,_that.totalCount,_that.currentPage,_that.lastPage);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _OrdersListResponse implements OrdersListResponse {
  const _OrdersListResponse({required final  List<OrderListItem> orders, @JsonKey(fromJson: intFromJson) this.totalCount = 0, @JsonKey(name: 'current_page', fromJson: intFromJson) this.currentPage = 1, @JsonKey(name: 'last_page', fromJson: intFromJson) this.lastPage = 1}): _orders = orders;
  factory _OrdersListResponse.fromJson(Map<String, dynamic> json) => _$OrdersListResponseFromJson(json);

 final  List<OrderListItem> _orders;
@override List<OrderListItem> get orders {
  if (_orders is EqualUnmodifiableListView) return _orders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orders);
}

@override@JsonKey(fromJson: intFromJson) final  int totalCount;
@override@JsonKey(name: 'current_page', fromJson: intFromJson) final  int currentPage;
@override@JsonKey(name: 'last_page', fromJson: intFromJson) final  int lastPage;

/// Create a copy of OrdersListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrdersListResponseCopyWith<_OrdersListResponse> get copyWith => __$OrdersListResponseCopyWithImpl<_OrdersListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrdersListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrdersListResponse&&const DeepCollectionEquality().equals(other._orders, _orders)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_orders),totalCount,currentPage,lastPage);

@override
String toString() {
  return 'OrdersListResponse(orders: $orders, totalCount: $totalCount, currentPage: $currentPage, lastPage: $lastPage)';
}


}

/// @nodoc
abstract mixin class _$OrdersListResponseCopyWith<$Res> implements $OrdersListResponseCopyWith<$Res> {
  factory _$OrdersListResponseCopyWith(_OrdersListResponse value, $Res Function(_OrdersListResponse) _then) = __$OrdersListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<OrderListItem> orders,@JsonKey(fromJson: intFromJson) int totalCount,@JsonKey(name: 'current_page', fromJson: intFromJson) int currentPage,@JsonKey(name: 'last_page', fromJson: intFromJson) int lastPage
});




}
/// @nodoc
class __$OrdersListResponseCopyWithImpl<$Res>
    implements _$OrdersListResponseCopyWith<$Res> {
  __$OrdersListResponseCopyWithImpl(this._self, this._then);

  final _OrdersListResponse _self;
  final $Res Function(_OrdersListResponse) _then;

/// Create a copy of OrdersListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orders = null,Object? totalCount = null,Object? currentPage = null,Object? lastPage = null,}) {
  return _then(_OrdersListResponse(
orders: null == orders ? _self._orders : orders // ignore: cast_nullable_to_non_nullable
as List<OrderListItem>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$RewardWallet {

@JsonKey(name: 'available_coins', fromJson: intFromJson) int get availableCoins;@JsonKey(name: 'minimum_required', fromJson: intFromJson) int get minimumRequired;@JsonKey(name: 'can_redeem', fromJson: boolFromJson) bool get canRedeem;@JsonKey(name: 'maximum_discount', fromJson: doubleFromJson) double get maximumDiscount;@JsonKey(name: 'coin_value', fromJson: doubleFromJson) double get coinValue;@JsonKey(name: 'coins_to_be_earned', fromJson: intFromJson) int get coinsToBeEarned;@JsonKey(name: 'payable_after_redeeming', fromJson: doubleFromJson) double get payableAfterRedeeming;
/// Create a copy of RewardWallet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RewardWalletCopyWith<RewardWallet> get copyWith => _$RewardWalletCopyWithImpl<RewardWallet>(this as RewardWallet, _$identity);

  /// Serializes this RewardWallet to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardWallet&&(identical(other.availableCoins, availableCoins) || other.availableCoins == availableCoins)&&(identical(other.minimumRequired, minimumRequired) || other.minimumRequired == minimumRequired)&&(identical(other.canRedeem, canRedeem) || other.canRedeem == canRedeem)&&(identical(other.maximumDiscount, maximumDiscount) || other.maximumDiscount == maximumDiscount)&&(identical(other.coinValue, coinValue) || other.coinValue == coinValue)&&(identical(other.coinsToBeEarned, coinsToBeEarned) || other.coinsToBeEarned == coinsToBeEarned)&&(identical(other.payableAfterRedeeming, payableAfterRedeeming) || other.payableAfterRedeeming == payableAfterRedeeming));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,availableCoins,minimumRequired,canRedeem,maximumDiscount,coinValue,coinsToBeEarned,payableAfterRedeeming);

@override
String toString() {
  return 'RewardWallet(availableCoins: $availableCoins, minimumRequired: $minimumRequired, canRedeem: $canRedeem, maximumDiscount: $maximumDiscount, coinValue: $coinValue, coinsToBeEarned: $coinsToBeEarned, payableAfterRedeeming: $payableAfterRedeeming)';
}


}

/// @nodoc
abstract mixin class $RewardWalletCopyWith<$Res>  {
  factory $RewardWalletCopyWith(RewardWallet value, $Res Function(RewardWallet) _then) = _$RewardWalletCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'available_coins', fromJson: intFromJson) int availableCoins,@JsonKey(name: 'minimum_required', fromJson: intFromJson) int minimumRequired,@JsonKey(name: 'can_redeem', fromJson: boolFromJson) bool canRedeem,@JsonKey(name: 'maximum_discount', fromJson: doubleFromJson) double maximumDiscount,@JsonKey(name: 'coin_value', fromJson: doubleFromJson) double coinValue,@JsonKey(name: 'coins_to_be_earned', fromJson: intFromJson) int coinsToBeEarned,@JsonKey(name: 'payable_after_redeeming', fromJson: doubleFromJson) double payableAfterRedeeming
});




}
/// @nodoc
class _$RewardWalletCopyWithImpl<$Res>
    implements $RewardWalletCopyWith<$Res> {
  _$RewardWalletCopyWithImpl(this._self, this._then);

  final RewardWallet _self;
  final $Res Function(RewardWallet) _then;

/// Create a copy of RewardWallet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? availableCoins = null,Object? minimumRequired = null,Object? canRedeem = null,Object? maximumDiscount = null,Object? coinValue = null,Object? coinsToBeEarned = null,Object? payableAfterRedeeming = null,}) {
  return _then(_self.copyWith(
availableCoins: null == availableCoins ? _self.availableCoins : availableCoins // ignore: cast_nullable_to_non_nullable
as int,minimumRequired: null == minimumRequired ? _self.minimumRequired : minimumRequired // ignore: cast_nullable_to_non_nullable
as int,canRedeem: null == canRedeem ? _self.canRedeem : canRedeem // ignore: cast_nullable_to_non_nullable
as bool,maximumDiscount: null == maximumDiscount ? _self.maximumDiscount : maximumDiscount // ignore: cast_nullable_to_non_nullable
as double,coinValue: null == coinValue ? _self.coinValue : coinValue // ignore: cast_nullable_to_non_nullable
as double,coinsToBeEarned: null == coinsToBeEarned ? _self.coinsToBeEarned : coinsToBeEarned // ignore: cast_nullable_to_non_nullable
as int,payableAfterRedeeming: null == payableAfterRedeeming ? _self.payableAfterRedeeming : payableAfterRedeeming // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [RewardWallet].
extension RewardWalletPatterns on RewardWallet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RewardWallet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RewardWallet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RewardWallet value)  $default,){
final _that = this;
switch (_that) {
case _RewardWallet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RewardWallet value)?  $default,){
final _that = this;
switch (_that) {
case _RewardWallet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'available_coins', fromJson: intFromJson)  int availableCoins, @JsonKey(name: 'minimum_required', fromJson: intFromJson)  int minimumRequired, @JsonKey(name: 'can_redeem', fromJson: boolFromJson)  bool canRedeem, @JsonKey(name: 'maximum_discount', fromJson: doubleFromJson)  double maximumDiscount, @JsonKey(name: 'coin_value', fromJson: doubleFromJson)  double coinValue, @JsonKey(name: 'coins_to_be_earned', fromJson: intFromJson)  int coinsToBeEarned, @JsonKey(name: 'payable_after_redeeming', fromJson: doubleFromJson)  double payableAfterRedeeming)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RewardWallet() when $default != null:
return $default(_that.availableCoins,_that.minimumRequired,_that.canRedeem,_that.maximumDiscount,_that.coinValue,_that.coinsToBeEarned,_that.payableAfterRedeeming);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'available_coins', fromJson: intFromJson)  int availableCoins, @JsonKey(name: 'minimum_required', fromJson: intFromJson)  int minimumRequired, @JsonKey(name: 'can_redeem', fromJson: boolFromJson)  bool canRedeem, @JsonKey(name: 'maximum_discount', fromJson: doubleFromJson)  double maximumDiscount, @JsonKey(name: 'coin_value', fromJson: doubleFromJson)  double coinValue, @JsonKey(name: 'coins_to_be_earned', fromJson: intFromJson)  int coinsToBeEarned, @JsonKey(name: 'payable_after_redeeming', fromJson: doubleFromJson)  double payableAfterRedeeming)  $default,) {final _that = this;
switch (_that) {
case _RewardWallet():
return $default(_that.availableCoins,_that.minimumRequired,_that.canRedeem,_that.maximumDiscount,_that.coinValue,_that.coinsToBeEarned,_that.payableAfterRedeeming);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'available_coins', fromJson: intFromJson)  int availableCoins, @JsonKey(name: 'minimum_required', fromJson: intFromJson)  int minimumRequired, @JsonKey(name: 'can_redeem', fromJson: boolFromJson)  bool canRedeem, @JsonKey(name: 'maximum_discount', fromJson: doubleFromJson)  double maximumDiscount, @JsonKey(name: 'coin_value', fromJson: doubleFromJson)  double coinValue, @JsonKey(name: 'coins_to_be_earned', fromJson: intFromJson)  int coinsToBeEarned, @JsonKey(name: 'payable_after_redeeming', fromJson: doubleFromJson)  double payableAfterRedeeming)?  $default,) {final _that = this;
switch (_that) {
case _RewardWallet() when $default != null:
return $default(_that.availableCoins,_that.minimumRequired,_that.canRedeem,_that.maximumDiscount,_that.coinValue,_that.coinsToBeEarned,_that.payableAfterRedeeming);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _RewardWallet implements RewardWallet {
  const _RewardWallet({@JsonKey(name: 'available_coins', fromJson: intFromJson) this.availableCoins = 0, @JsonKey(name: 'minimum_required', fromJson: intFromJson) this.minimumRequired = 0, @JsonKey(name: 'can_redeem', fromJson: boolFromJson) this.canRedeem = false, @JsonKey(name: 'maximum_discount', fromJson: doubleFromJson) this.maximumDiscount = 0, @JsonKey(name: 'coin_value', fromJson: doubleFromJson) this.coinValue = 1, @JsonKey(name: 'coins_to_be_earned', fromJson: intFromJson) this.coinsToBeEarned = 0, @JsonKey(name: 'payable_after_redeeming', fromJson: doubleFromJson) this.payableAfterRedeeming = 0});
  factory _RewardWallet.fromJson(Map<String, dynamic> json) => _$RewardWalletFromJson(json);

@override@JsonKey(name: 'available_coins', fromJson: intFromJson) final  int availableCoins;
@override@JsonKey(name: 'minimum_required', fromJson: intFromJson) final  int minimumRequired;
@override@JsonKey(name: 'can_redeem', fromJson: boolFromJson) final  bool canRedeem;
@override@JsonKey(name: 'maximum_discount', fromJson: doubleFromJson) final  double maximumDiscount;
@override@JsonKey(name: 'coin_value', fromJson: doubleFromJson) final  double coinValue;
@override@JsonKey(name: 'coins_to_be_earned', fromJson: intFromJson) final  int coinsToBeEarned;
@override@JsonKey(name: 'payable_after_redeeming', fromJson: doubleFromJson) final  double payableAfterRedeeming;

/// Create a copy of RewardWallet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RewardWalletCopyWith<_RewardWallet> get copyWith => __$RewardWalletCopyWithImpl<_RewardWallet>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RewardWalletToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RewardWallet&&(identical(other.availableCoins, availableCoins) || other.availableCoins == availableCoins)&&(identical(other.minimumRequired, minimumRequired) || other.minimumRequired == minimumRequired)&&(identical(other.canRedeem, canRedeem) || other.canRedeem == canRedeem)&&(identical(other.maximumDiscount, maximumDiscount) || other.maximumDiscount == maximumDiscount)&&(identical(other.coinValue, coinValue) || other.coinValue == coinValue)&&(identical(other.coinsToBeEarned, coinsToBeEarned) || other.coinsToBeEarned == coinsToBeEarned)&&(identical(other.payableAfterRedeeming, payableAfterRedeeming) || other.payableAfterRedeeming == payableAfterRedeeming));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,availableCoins,minimumRequired,canRedeem,maximumDiscount,coinValue,coinsToBeEarned,payableAfterRedeeming);

@override
String toString() {
  return 'RewardWallet(availableCoins: $availableCoins, minimumRequired: $minimumRequired, canRedeem: $canRedeem, maximumDiscount: $maximumDiscount, coinValue: $coinValue, coinsToBeEarned: $coinsToBeEarned, payableAfterRedeeming: $payableAfterRedeeming)';
}


}

/// @nodoc
abstract mixin class _$RewardWalletCopyWith<$Res> implements $RewardWalletCopyWith<$Res> {
  factory _$RewardWalletCopyWith(_RewardWallet value, $Res Function(_RewardWallet) _then) = __$RewardWalletCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'available_coins', fromJson: intFromJson) int availableCoins,@JsonKey(name: 'minimum_required', fromJson: intFromJson) int minimumRequired,@JsonKey(name: 'can_redeem', fromJson: boolFromJson) bool canRedeem,@JsonKey(name: 'maximum_discount', fromJson: doubleFromJson) double maximumDiscount,@JsonKey(name: 'coin_value', fromJson: doubleFromJson) double coinValue,@JsonKey(name: 'coins_to_be_earned', fromJson: intFromJson) int coinsToBeEarned,@JsonKey(name: 'payable_after_redeeming', fromJson: doubleFromJson) double payableAfterRedeeming
});




}
/// @nodoc
class __$RewardWalletCopyWithImpl<$Res>
    implements _$RewardWalletCopyWith<$Res> {
  __$RewardWalletCopyWithImpl(this._self, this._then);

  final _RewardWallet _self;
  final $Res Function(_RewardWallet) _then;

/// Create a copy of RewardWallet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? availableCoins = null,Object? minimumRequired = null,Object? canRedeem = null,Object? maximumDiscount = null,Object? coinValue = null,Object? coinsToBeEarned = null,Object? payableAfterRedeeming = null,}) {
  return _then(_RewardWallet(
availableCoins: null == availableCoins ? _self.availableCoins : availableCoins // ignore: cast_nullable_to_non_nullable
as int,minimumRequired: null == minimumRequired ? _self.minimumRequired : minimumRequired // ignore: cast_nullable_to_non_nullable
as int,canRedeem: null == canRedeem ? _self.canRedeem : canRedeem // ignore: cast_nullable_to_non_nullable
as bool,maximumDiscount: null == maximumDiscount ? _self.maximumDiscount : maximumDiscount // ignore: cast_nullable_to_non_nullable
as double,coinValue: null == coinValue ? _self.coinValue : coinValue // ignore: cast_nullable_to_non_nullable
as double,coinsToBeEarned: null == coinsToBeEarned ? _self.coinsToBeEarned : coinsToBeEarned // ignore: cast_nullable_to_non_nullable
as int,payableAfterRedeeming: null == payableAfterRedeeming ? _self.payableAfterRedeeming : payableAfterRedeeming // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$CheckoutAddress {

@JsonKey(fromJson: intFromJson) int get id;@JsonKey(name: 'address_line') String get addressLine; String get pincode;
/// Create a copy of CheckoutAddress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutAddressCopyWith<CheckoutAddress> get copyWith => _$CheckoutAddressCopyWithImpl<CheckoutAddress>(this as CheckoutAddress, _$identity);

  /// Serializes this CheckoutAddress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutAddress&&(identical(other.id, id) || other.id == id)&&(identical(other.addressLine, addressLine) || other.addressLine == addressLine)&&(identical(other.pincode, pincode) || other.pincode == pincode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,addressLine,pincode);

@override
String toString() {
  return 'CheckoutAddress(id: $id, addressLine: $addressLine, pincode: $pincode)';
}


}

/// @nodoc
abstract mixin class $CheckoutAddressCopyWith<$Res>  {
  factory $CheckoutAddressCopyWith(CheckoutAddress value, $Res Function(CheckoutAddress) _then) = _$CheckoutAddressCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: intFromJson) int id,@JsonKey(name: 'address_line') String addressLine, String pincode
});




}
/// @nodoc
class _$CheckoutAddressCopyWithImpl<$Res>
    implements $CheckoutAddressCopyWith<$Res> {
  _$CheckoutAddressCopyWithImpl(this._self, this._then);

  final CheckoutAddress _self;
  final $Res Function(CheckoutAddress) _then;

/// Create a copy of CheckoutAddress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? addressLine = null,Object? pincode = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,addressLine: null == addressLine ? _self.addressLine : addressLine // ignore: cast_nullable_to_non_nullable
as String,pincode: null == pincode ? _self.pincode : pincode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckoutAddress].
extension CheckoutAddressPatterns on CheckoutAddress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckoutAddress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckoutAddress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckoutAddress value)  $default,){
final _that = this;
switch (_that) {
case _CheckoutAddress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckoutAddress value)?  $default,){
final _that = this;
switch (_that) {
case _CheckoutAddress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: intFromJson)  int id, @JsonKey(name: 'address_line')  String addressLine,  String pincode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckoutAddress() when $default != null:
return $default(_that.id,_that.addressLine,_that.pincode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: intFromJson)  int id, @JsonKey(name: 'address_line')  String addressLine,  String pincode)  $default,) {final _that = this;
switch (_that) {
case _CheckoutAddress():
return $default(_that.id,_that.addressLine,_that.pincode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: intFromJson)  int id, @JsonKey(name: 'address_line')  String addressLine,  String pincode)?  $default,) {final _that = this;
switch (_that) {
case _CheckoutAddress() when $default != null:
return $default(_that.id,_that.addressLine,_that.pincode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _CheckoutAddress implements CheckoutAddress {
  const _CheckoutAddress({@JsonKey(fromJson: intFromJson) this.id = 0, @JsonKey(name: 'address_line') this.addressLine = '', this.pincode = ''});
  factory _CheckoutAddress.fromJson(Map<String, dynamic> json) => _$CheckoutAddressFromJson(json);

@override@JsonKey(fromJson: intFromJson) final  int id;
@override@JsonKey(name: 'address_line') final  String addressLine;
@override@JsonKey() final  String pincode;

/// Create a copy of CheckoutAddress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckoutAddressCopyWith<_CheckoutAddress> get copyWith => __$CheckoutAddressCopyWithImpl<_CheckoutAddress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CheckoutAddressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckoutAddress&&(identical(other.id, id) || other.id == id)&&(identical(other.addressLine, addressLine) || other.addressLine == addressLine)&&(identical(other.pincode, pincode) || other.pincode == pincode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,addressLine,pincode);

@override
String toString() {
  return 'CheckoutAddress(id: $id, addressLine: $addressLine, pincode: $pincode)';
}


}

/// @nodoc
abstract mixin class _$CheckoutAddressCopyWith<$Res> implements $CheckoutAddressCopyWith<$Res> {
  factory _$CheckoutAddressCopyWith(_CheckoutAddress value, $Res Function(_CheckoutAddress) _then) = __$CheckoutAddressCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: intFromJson) int id,@JsonKey(name: 'address_line') String addressLine, String pincode
});




}
/// @nodoc
class __$CheckoutAddressCopyWithImpl<$Res>
    implements _$CheckoutAddressCopyWith<$Res> {
  __$CheckoutAddressCopyWithImpl(this._self, this._then);

  final _CheckoutAddress _self;
  final $Res Function(_CheckoutAddress) _then;

/// Create a copy of CheckoutAddress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? addressLine = null,Object? pincode = null,}) {
  return _then(_CheckoutAddress(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,addressLine: null == addressLine ? _self.addressLine : addressLine // ignore: cast_nullable_to_non_nullable
as String,pincode: null == pincode ? _self.pincode : pincode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CheckoutItem {

@JsonKey(name: 'product_id', fromJson: intFromJson) int get productId; String get name;@JsonKey(fromJson: doubleFromJson) double get price;@JsonKey(fromJson: doubleFromJson) double get quantity;@JsonKey(fromJson: doubleFromJson) double get subtotal;
/// Create a copy of CheckoutItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutItemCopyWith<CheckoutItem> get copyWith => _$CheckoutItemCopyWithImpl<CheckoutItem>(this as CheckoutItem, _$identity);

  /// Serializes this CheckoutItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutItem&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,name,price,quantity,subtotal);

@override
String toString() {
  return 'CheckoutItem(productId: $productId, name: $name, price: $price, quantity: $quantity, subtotal: $subtotal)';
}


}

/// @nodoc
abstract mixin class $CheckoutItemCopyWith<$Res>  {
  factory $CheckoutItemCopyWith(CheckoutItem value, $Res Function(CheckoutItem) _then) = _$CheckoutItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'product_id', fromJson: intFromJson) int productId, String name,@JsonKey(fromJson: doubleFromJson) double price,@JsonKey(fromJson: doubleFromJson) double quantity,@JsonKey(fromJson: doubleFromJson) double subtotal
});




}
/// @nodoc
class _$CheckoutItemCopyWithImpl<$Res>
    implements $CheckoutItemCopyWith<$Res> {
  _$CheckoutItemCopyWithImpl(this._self, this._then);

  final CheckoutItem _self;
  final $Res Function(CheckoutItem) _then;

/// Create a copy of CheckoutItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? name = null,Object? price = null,Object? quantity = null,Object? subtotal = null,}) {
  return _then(_self.copyWith(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckoutItem].
extension CheckoutItemPatterns on CheckoutItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckoutItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckoutItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckoutItem value)  $default,){
final _that = this;
switch (_that) {
case _CheckoutItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckoutItem value)?  $default,){
final _that = this;
switch (_that) {
case _CheckoutItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'product_id', fromJson: intFromJson)  int productId,  String name, @JsonKey(fromJson: doubleFromJson)  double price, @JsonKey(fromJson: doubleFromJson)  double quantity, @JsonKey(fromJson: doubleFromJson)  double subtotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckoutItem() when $default != null:
return $default(_that.productId,_that.name,_that.price,_that.quantity,_that.subtotal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'product_id', fromJson: intFromJson)  int productId,  String name, @JsonKey(fromJson: doubleFromJson)  double price, @JsonKey(fromJson: doubleFromJson)  double quantity, @JsonKey(fromJson: doubleFromJson)  double subtotal)  $default,) {final _that = this;
switch (_that) {
case _CheckoutItem():
return $default(_that.productId,_that.name,_that.price,_that.quantity,_that.subtotal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'product_id', fromJson: intFromJson)  int productId,  String name, @JsonKey(fromJson: doubleFromJson)  double price, @JsonKey(fromJson: doubleFromJson)  double quantity, @JsonKey(fromJson: doubleFromJson)  double subtotal)?  $default,) {final _that = this;
switch (_that) {
case _CheckoutItem() when $default != null:
return $default(_that.productId,_that.name,_that.price,_that.quantity,_that.subtotal);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _CheckoutItem implements CheckoutItem {
  const _CheckoutItem({@JsonKey(name: 'product_id', fromJson: intFromJson) this.productId = 0, this.name = '', @JsonKey(fromJson: doubleFromJson) this.price = 0, @JsonKey(fromJson: doubleFromJson) this.quantity = 0, @JsonKey(fromJson: doubleFromJson) this.subtotal = 0});
  factory _CheckoutItem.fromJson(Map<String, dynamic> json) => _$CheckoutItemFromJson(json);

@override@JsonKey(name: 'product_id', fromJson: intFromJson) final  int productId;
@override@JsonKey() final  String name;
@override@JsonKey(fromJson: doubleFromJson) final  double price;
@override@JsonKey(fromJson: doubleFromJson) final  double quantity;
@override@JsonKey(fromJson: doubleFromJson) final  double subtotal;

/// Create a copy of CheckoutItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckoutItemCopyWith<_CheckoutItem> get copyWith => __$CheckoutItemCopyWithImpl<_CheckoutItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CheckoutItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckoutItem&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,name,price,quantity,subtotal);

@override
String toString() {
  return 'CheckoutItem(productId: $productId, name: $name, price: $price, quantity: $quantity, subtotal: $subtotal)';
}


}

/// @nodoc
abstract mixin class _$CheckoutItemCopyWith<$Res> implements $CheckoutItemCopyWith<$Res> {
  factory _$CheckoutItemCopyWith(_CheckoutItem value, $Res Function(_CheckoutItem) _then) = __$CheckoutItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'product_id', fromJson: intFromJson) int productId, String name,@JsonKey(fromJson: doubleFromJson) double price,@JsonKey(fromJson: doubleFromJson) double quantity,@JsonKey(fromJson: doubleFromJson) double subtotal
});




}
/// @nodoc
class __$CheckoutItemCopyWithImpl<$Res>
    implements _$CheckoutItemCopyWith<$Res> {
  __$CheckoutItemCopyWithImpl(this._self, this._then);

  final _CheckoutItem _self;
  final $Res Function(_CheckoutItem) _then;

/// Create a copy of CheckoutItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? name = null,Object? price = null,Object? quantity = null,Object? subtotal = null,}) {
  return _then(_CheckoutItem(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$CheckoutResponse {

 List<CheckoutItem> get items;@JsonKey(fromJson: doubleFromJson) double get subtotal;@JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) double get deliveryCharge;@JsonKey(fromJson: doubleFromJson) double get discount;@JsonKey(fromJson: doubleFromJson) double get total; RewardWallet? get rewardWallet; CheckoutAddress? get address; String get type; String get eta;/// Charges other than items, delivery and discount (packaging, handling,
/// platform fee, tax, tip, other) from the v3 pricing breakdown.
@JsonKey(includeToJson: false, includeFromJson: false) List<BillCharge> get extraCharges;
/// Create a copy of CheckoutResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutResponseCopyWith<CheckoutResponse> get copyWith => _$CheckoutResponseCopyWithImpl<CheckoutResponse>(this as CheckoutResponse, _$identity);

  /// Serializes this CheckoutResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutResponse&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.deliveryCharge, deliveryCharge) || other.deliveryCharge == deliveryCharge)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.total, total) || other.total == total)&&(identical(other.rewardWallet, rewardWallet) || other.rewardWallet == rewardWallet)&&(identical(other.address, address) || other.address == address)&&(identical(other.type, type) || other.type == type)&&(identical(other.eta, eta) || other.eta == eta)&&const DeepCollectionEquality().equals(other.extraCharges, extraCharges));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),subtotal,deliveryCharge,discount,total,rewardWallet,address,type,eta,const DeepCollectionEquality().hash(extraCharges));

@override
String toString() {
  return 'CheckoutResponse(items: $items, subtotal: $subtotal, deliveryCharge: $deliveryCharge, discount: $discount, total: $total, rewardWallet: $rewardWallet, address: $address, type: $type, eta: $eta, extraCharges: $extraCharges)';
}


}

/// @nodoc
abstract mixin class $CheckoutResponseCopyWith<$Res>  {
  factory $CheckoutResponseCopyWith(CheckoutResponse value, $Res Function(CheckoutResponse) _then) = _$CheckoutResponseCopyWithImpl;
@useResult
$Res call({
 List<CheckoutItem> items,@JsonKey(fromJson: doubleFromJson) double subtotal,@JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) double deliveryCharge,@JsonKey(fromJson: doubleFromJson) double discount,@JsonKey(fromJson: doubleFromJson) double total, RewardWallet? rewardWallet, CheckoutAddress? address, String type, String eta,@JsonKey(includeToJson: false, includeFromJson: false) List<BillCharge> extraCharges
});


$RewardWalletCopyWith<$Res>? get rewardWallet;$CheckoutAddressCopyWith<$Res>? get address;

}
/// @nodoc
class _$CheckoutResponseCopyWithImpl<$Res>
    implements $CheckoutResponseCopyWith<$Res> {
  _$CheckoutResponseCopyWithImpl(this._self, this._then);

  final CheckoutResponse _self;
  final $Res Function(CheckoutResponse) _then;

/// Create a copy of CheckoutResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? subtotal = null,Object? deliveryCharge = null,Object? discount = null,Object? total = null,Object? rewardWallet = freezed,Object? address = freezed,Object? type = null,Object? eta = null,Object? extraCharges = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CheckoutItem>,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,deliveryCharge: null == deliveryCharge ? _self.deliveryCharge : deliveryCharge // ignore: cast_nullable_to_non_nullable
as double,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,rewardWallet: freezed == rewardWallet ? _self.rewardWallet : rewardWallet // ignore: cast_nullable_to_non_nullable
as RewardWallet?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as CheckoutAddress?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,eta: null == eta ? _self.eta : eta // ignore: cast_nullable_to_non_nullable
as String,extraCharges: null == extraCharges ? _self.extraCharges : extraCharges // ignore: cast_nullable_to_non_nullable
as List<BillCharge>,
  ));
}
/// Create a copy of CheckoutResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RewardWalletCopyWith<$Res>? get rewardWallet {
    if (_self.rewardWallet == null) {
    return null;
  }

  return $RewardWalletCopyWith<$Res>(_self.rewardWallet!, (value) {
    return _then(_self.copyWith(rewardWallet: value));
  });
}/// Create a copy of CheckoutResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutAddressCopyWith<$Res>? get address {
    if (_self.address == null) {
    return null;
  }

  return $CheckoutAddressCopyWith<$Res>(_self.address!, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}


/// Adds pattern-matching-related methods to [CheckoutResponse].
extension CheckoutResponsePatterns on CheckoutResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckoutResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckoutResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckoutResponse value)  $default,){
final _that = this;
switch (_that) {
case _CheckoutResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckoutResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CheckoutResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CheckoutItem> items, @JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(name: 'delivery_charge', fromJson: doubleFromJson)  double deliveryCharge, @JsonKey(fromJson: doubleFromJson)  double discount, @JsonKey(fromJson: doubleFromJson)  double total,  RewardWallet? rewardWallet,  CheckoutAddress? address,  String type,  String eta, @JsonKey(includeToJson: false, includeFromJson: false)  List<BillCharge> extraCharges)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckoutResponse() when $default != null:
return $default(_that.items,_that.subtotal,_that.deliveryCharge,_that.discount,_that.total,_that.rewardWallet,_that.address,_that.type,_that.eta,_that.extraCharges);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CheckoutItem> items, @JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(name: 'delivery_charge', fromJson: doubleFromJson)  double deliveryCharge, @JsonKey(fromJson: doubleFromJson)  double discount, @JsonKey(fromJson: doubleFromJson)  double total,  RewardWallet? rewardWallet,  CheckoutAddress? address,  String type,  String eta, @JsonKey(includeToJson: false, includeFromJson: false)  List<BillCharge> extraCharges)  $default,) {final _that = this;
switch (_that) {
case _CheckoutResponse():
return $default(_that.items,_that.subtotal,_that.deliveryCharge,_that.discount,_that.total,_that.rewardWallet,_that.address,_that.type,_that.eta,_that.extraCharges);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CheckoutItem> items, @JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(name: 'delivery_charge', fromJson: doubleFromJson)  double deliveryCharge, @JsonKey(fromJson: doubleFromJson)  double discount, @JsonKey(fromJson: doubleFromJson)  double total,  RewardWallet? rewardWallet,  CheckoutAddress? address,  String type,  String eta, @JsonKey(includeToJson: false, includeFromJson: false)  List<BillCharge> extraCharges)?  $default,) {final _that = this;
switch (_that) {
case _CheckoutResponse() when $default != null:
return $default(_that.items,_that.subtotal,_that.deliveryCharge,_that.discount,_that.total,_that.rewardWallet,_that.address,_that.type,_that.eta,_that.extraCharges);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _CheckoutResponse implements CheckoutResponse {
  const _CheckoutResponse({final  List<CheckoutItem> items = const [], @JsonKey(fromJson: doubleFromJson) this.subtotal = 0, @JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) this.deliveryCharge = 0, @JsonKey(fromJson: doubleFromJson) this.discount = 0, @JsonKey(fromJson: doubleFromJson) this.total = 0, this.rewardWallet, this.address, this.type = '', this.eta = '', @JsonKey(includeToJson: false, includeFromJson: false) final  List<BillCharge> extraCharges = const <BillCharge>[]}): _items = items,_extraCharges = extraCharges;
  factory _CheckoutResponse.fromJson(Map<String, dynamic> json) => _$CheckoutResponseFromJson(json);

 final  List<CheckoutItem> _items;
@override@JsonKey() List<CheckoutItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey(fromJson: doubleFromJson) final  double subtotal;
@override@JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) final  double deliveryCharge;
@override@JsonKey(fromJson: doubleFromJson) final  double discount;
@override@JsonKey(fromJson: doubleFromJson) final  double total;
@override final  RewardWallet? rewardWallet;
@override final  CheckoutAddress? address;
@override@JsonKey() final  String type;
@override@JsonKey() final  String eta;
/// Charges other than items, delivery and discount (packaging, handling,
/// platform fee, tax, tip, other) from the v3 pricing breakdown.
 final  List<BillCharge> _extraCharges;
/// Charges other than items, delivery and discount (packaging, handling,
/// platform fee, tax, tip, other) from the v3 pricing breakdown.
@override@JsonKey(includeToJson: false, includeFromJson: false) List<BillCharge> get extraCharges {
  if (_extraCharges is EqualUnmodifiableListView) return _extraCharges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_extraCharges);
}


/// Create a copy of CheckoutResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckoutResponseCopyWith<_CheckoutResponse> get copyWith => __$CheckoutResponseCopyWithImpl<_CheckoutResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CheckoutResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckoutResponse&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.deliveryCharge, deliveryCharge) || other.deliveryCharge == deliveryCharge)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.total, total) || other.total == total)&&(identical(other.rewardWallet, rewardWallet) || other.rewardWallet == rewardWallet)&&(identical(other.address, address) || other.address == address)&&(identical(other.type, type) || other.type == type)&&(identical(other.eta, eta) || other.eta == eta)&&const DeepCollectionEquality().equals(other._extraCharges, _extraCharges));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),subtotal,deliveryCharge,discount,total,rewardWallet,address,type,eta,const DeepCollectionEquality().hash(_extraCharges));

@override
String toString() {
  return 'CheckoutResponse(items: $items, subtotal: $subtotal, deliveryCharge: $deliveryCharge, discount: $discount, total: $total, rewardWallet: $rewardWallet, address: $address, type: $type, eta: $eta, extraCharges: $extraCharges)';
}


}

/// @nodoc
abstract mixin class _$CheckoutResponseCopyWith<$Res> implements $CheckoutResponseCopyWith<$Res> {
  factory _$CheckoutResponseCopyWith(_CheckoutResponse value, $Res Function(_CheckoutResponse) _then) = __$CheckoutResponseCopyWithImpl;
@override @useResult
$Res call({
 List<CheckoutItem> items,@JsonKey(fromJson: doubleFromJson) double subtotal,@JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) double deliveryCharge,@JsonKey(fromJson: doubleFromJson) double discount,@JsonKey(fromJson: doubleFromJson) double total, RewardWallet? rewardWallet, CheckoutAddress? address, String type, String eta,@JsonKey(includeToJson: false, includeFromJson: false) List<BillCharge> extraCharges
});


@override $RewardWalletCopyWith<$Res>? get rewardWallet;@override $CheckoutAddressCopyWith<$Res>? get address;

}
/// @nodoc
class __$CheckoutResponseCopyWithImpl<$Res>
    implements _$CheckoutResponseCopyWith<$Res> {
  __$CheckoutResponseCopyWithImpl(this._self, this._then);

  final _CheckoutResponse _self;
  final $Res Function(_CheckoutResponse) _then;

/// Create a copy of CheckoutResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? subtotal = null,Object? deliveryCharge = null,Object? discount = null,Object? total = null,Object? rewardWallet = freezed,Object? address = freezed,Object? type = null,Object? eta = null,Object? extraCharges = null,}) {
  return _then(_CheckoutResponse(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CheckoutItem>,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,deliveryCharge: null == deliveryCharge ? _self.deliveryCharge : deliveryCharge // ignore: cast_nullable_to_non_nullable
as double,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,rewardWallet: freezed == rewardWallet ? _self.rewardWallet : rewardWallet // ignore: cast_nullable_to_non_nullable
as RewardWallet?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as CheckoutAddress?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,eta: null == eta ? _self.eta : eta // ignore: cast_nullable_to_non_nullable
as String,extraCharges: null == extraCharges ? _self._extraCharges : extraCharges // ignore: cast_nullable_to_non_nullable
as List<BillCharge>,
  ));
}

/// Create a copy of CheckoutResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RewardWalletCopyWith<$Res>? get rewardWallet {
    if (_self.rewardWallet == null) {
    return null;
  }

  return $RewardWalletCopyWith<$Res>(_self.rewardWallet!, (value) {
    return _then(_self.copyWith(rewardWallet: value));
  });
}/// Create a copy of CheckoutResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutAddressCopyWith<$Res>? get address {
    if (_self.address == null) {
    return null;
  }

  return $CheckoutAddressCopyWith<$Res>(_self.address!, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}


/// @nodoc
mixin _$PaymentRewardInfo {

@JsonKey(fromJson: boolFromJson) bool get used;@JsonKey(name: 'available_coins', fromJson: intFromJson) int get availableCoins;@JsonKey(name: 'can_redeem', fromJson: boolFromJson) bool get canRedeem;@JsonKey(name: 'reward_discount', fromJson: doubleFromJson) double get rewardDiscount;@JsonKey(name: 'reward_coins_redeemed', fromJson: intFromJson) int get rewardCoinsRedeemed;@JsonKey(name: 'reward_coins_earned', fromJson: intFromJson) int get rewardCoinsEarned;@JsonKey(name: 'payable_amount', fromJson: doubleFromJson) double get payableAmount;
/// Create a copy of PaymentRewardInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentRewardInfoCopyWith<PaymentRewardInfo> get copyWith => _$PaymentRewardInfoCopyWithImpl<PaymentRewardInfo>(this as PaymentRewardInfo, _$identity);

  /// Serializes this PaymentRewardInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentRewardInfo&&(identical(other.used, used) || other.used == used)&&(identical(other.availableCoins, availableCoins) || other.availableCoins == availableCoins)&&(identical(other.canRedeem, canRedeem) || other.canRedeem == canRedeem)&&(identical(other.rewardDiscount, rewardDiscount) || other.rewardDiscount == rewardDiscount)&&(identical(other.rewardCoinsRedeemed, rewardCoinsRedeemed) || other.rewardCoinsRedeemed == rewardCoinsRedeemed)&&(identical(other.rewardCoinsEarned, rewardCoinsEarned) || other.rewardCoinsEarned == rewardCoinsEarned)&&(identical(other.payableAmount, payableAmount) || other.payableAmount == payableAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,used,availableCoins,canRedeem,rewardDiscount,rewardCoinsRedeemed,rewardCoinsEarned,payableAmount);

@override
String toString() {
  return 'PaymentRewardInfo(used: $used, availableCoins: $availableCoins, canRedeem: $canRedeem, rewardDiscount: $rewardDiscount, rewardCoinsRedeemed: $rewardCoinsRedeemed, rewardCoinsEarned: $rewardCoinsEarned, payableAmount: $payableAmount)';
}


}

/// @nodoc
abstract mixin class $PaymentRewardInfoCopyWith<$Res>  {
  factory $PaymentRewardInfoCopyWith(PaymentRewardInfo value, $Res Function(PaymentRewardInfo) _then) = _$PaymentRewardInfoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: boolFromJson) bool used,@JsonKey(name: 'available_coins', fromJson: intFromJson) int availableCoins,@JsonKey(name: 'can_redeem', fromJson: boolFromJson) bool canRedeem,@JsonKey(name: 'reward_discount', fromJson: doubleFromJson) double rewardDiscount,@JsonKey(name: 'reward_coins_redeemed', fromJson: intFromJson) int rewardCoinsRedeemed,@JsonKey(name: 'reward_coins_earned', fromJson: intFromJson) int rewardCoinsEarned,@JsonKey(name: 'payable_amount', fromJson: doubleFromJson) double payableAmount
});




}
/// @nodoc
class _$PaymentRewardInfoCopyWithImpl<$Res>
    implements $PaymentRewardInfoCopyWith<$Res> {
  _$PaymentRewardInfoCopyWithImpl(this._self, this._then);

  final PaymentRewardInfo _self;
  final $Res Function(PaymentRewardInfo) _then;

/// Create a copy of PaymentRewardInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? used = null,Object? availableCoins = null,Object? canRedeem = null,Object? rewardDiscount = null,Object? rewardCoinsRedeemed = null,Object? rewardCoinsEarned = null,Object? payableAmount = null,}) {
  return _then(_self.copyWith(
used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as bool,availableCoins: null == availableCoins ? _self.availableCoins : availableCoins // ignore: cast_nullable_to_non_nullable
as int,canRedeem: null == canRedeem ? _self.canRedeem : canRedeem // ignore: cast_nullable_to_non_nullable
as bool,rewardDiscount: null == rewardDiscount ? _self.rewardDiscount : rewardDiscount // ignore: cast_nullable_to_non_nullable
as double,rewardCoinsRedeemed: null == rewardCoinsRedeemed ? _self.rewardCoinsRedeemed : rewardCoinsRedeemed // ignore: cast_nullable_to_non_nullable
as int,rewardCoinsEarned: null == rewardCoinsEarned ? _self.rewardCoinsEarned : rewardCoinsEarned // ignore: cast_nullable_to_non_nullable
as int,payableAmount: null == payableAmount ? _self.payableAmount : payableAmount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentRewardInfo].
extension PaymentRewardInfoPatterns on PaymentRewardInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentRewardInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentRewardInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentRewardInfo value)  $default,){
final _that = this;
switch (_that) {
case _PaymentRewardInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentRewardInfo value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentRewardInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: boolFromJson)  bool used, @JsonKey(name: 'available_coins', fromJson: intFromJson)  int availableCoins, @JsonKey(name: 'can_redeem', fromJson: boolFromJson)  bool canRedeem, @JsonKey(name: 'reward_discount', fromJson: doubleFromJson)  double rewardDiscount, @JsonKey(name: 'reward_coins_redeemed', fromJson: intFromJson)  int rewardCoinsRedeemed, @JsonKey(name: 'reward_coins_earned', fromJson: intFromJson)  int rewardCoinsEarned, @JsonKey(name: 'payable_amount', fromJson: doubleFromJson)  double payableAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentRewardInfo() when $default != null:
return $default(_that.used,_that.availableCoins,_that.canRedeem,_that.rewardDiscount,_that.rewardCoinsRedeemed,_that.rewardCoinsEarned,_that.payableAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: boolFromJson)  bool used, @JsonKey(name: 'available_coins', fromJson: intFromJson)  int availableCoins, @JsonKey(name: 'can_redeem', fromJson: boolFromJson)  bool canRedeem, @JsonKey(name: 'reward_discount', fromJson: doubleFromJson)  double rewardDiscount, @JsonKey(name: 'reward_coins_redeemed', fromJson: intFromJson)  int rewardCoinsRedeemed, @JsonKey(name: 'reward_coins_earned', fromJson: intFromJson)  int rewardCoinsEarned, @JsonKey(name: 'payable_amount', fromJson: doubleFromJson)  double payableAmount)  $default,) {final _that = this;
switch (_that) {
case _PaymentRewardInfo():
return $default(_that.used,_that.availableCoins,_that.canRedeem,_that.rewardDiscount,_that.rewardCoinsRedeemed,_that.rewardCoinsEarned,_that.payableAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: boolFromJson)  bool used, @JsonKey(name: 'available_coins', fromJson: intFromJson)  int availableCoins, @JsonKey(name: 'can_redeem', fromJson: boolFromJson)  bool canRedeem, @JsonKey(name: 'reward_discount', fromJson: doubleFromJson)  double rewardDiscount, @JsonKey(name: 'reward_coins_redeemed', fromJson: intFromJson)  int rewardCoinsRedeemed, @JsonKey(name: 'reward_coins_earned', fromJson: intFromJson)  int rewardCoinsEarned, @JsonKey(name: 'payable_amount', fromJson: doubleFromJson)  double payableAmount)?  $default,) {final _that = this;
switch (_that) {
case _PaymentRewardInfo() when $default != null:
return $default(_that.used,_that.availableCoins,_that.canRedeem,_that.rewardDiscount,_that.rewardCoinsRedeemed,_that.rewardCoinsEarned,_that.payableAmount);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _PaymentRewardInfo implements PaymentRewardInfo {
  const _PaymentRewardInfo({@JsonKey(fromJson: boolFromJson) this.used = false, @JsonKey(name: 'available_coins', fromJson: intFromJson) this.availableCoins = 0, @JsonKey(name: 'can_redeem', fromJson: boolFromJson) this.canRedeem = false, @JsonKey(name: 'reward_discount', fromJson: doubleFromJson) this.rewardDiscount = 0, @JsonKey(name: 'reward_coins_redeemed', fromJson: intFromJson) this.rewardCoinsRedeemed = 0, @JsonKey(name: 'reward_coins_earned', fromJson: intFromJson) this.rewardCoinsEarned = 0, @JsonKey(name: 'payable_amount', fromJson: doubleFromJson) this.payableAmount = 0});
  factory _PaymentRewardInfo.fromJson(Map<String, dynamic> json) => _$PaymentRewardInfoFromJson(json);

@override@JsonKey(fromJson: boolFromJson) final  bool used;
@override@JsonKey(name: 'available_coins', fromJson: intFromJson) final  int availableCoins;
@override@JsonKey(name: 'can_redeem', fromJson: boolFromJson) final  bool canRedeem;
@override@JsonKey(name: 'reward_discount', fromJson: doubleFromJson) final  double rewardDiscount;
@override@JsonKey(name: 'reward_coins_redeemed', fromJson: intFromJson) final  int rewardCoinsRedeemed;
@override@JsonKey(name: 'reward_coins_earned', fromJson: intFromJson) final  int rewardCoinsEarned;
@override@JsonKey(name: 'payable_amount', fromJson: doubleFromJson) final  double payableAmount;

/// Create a copy of PaymentRewardInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentRewardInfoCopyWith<_PaymentRewardInfo> get copyWith => __$PaymentRewardInfoCopyWithImpl<_PaymentRewardInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentRewardInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentRewardInfo&&(identical(other.used, used) || other.used == used)&&(identical(other.availableCoins, availableCoins) || other.availableCoins == availableCoins)&&(identical(other.canRedeem, canRedeem) || other.canRedeem == canRedeem)&&(identical(other.rewardDiscount, rewardDiscount) || other.rewardDiscount == rewardDiscount)&&(identical(other.rewardCoinsRedeemed, rewardCoinsRedeemed) || other.rewardCoinsRedeemed == rewardCoinsRedeemed)&&(identical(other.rewardCoinsEarned, rewardCoinsEarned) || other.rewardCoinsEarned == rewardCoinsEarned)&&(identical(other.payableAmount, payableAmount) || other.payableAmount == payableAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,used,availableCoins,canRedeem,rewardDiscount,rewardCoinsRedeemed,rewardCoinsEarned,payableAmount);

@override
String toString() {
  return 'PaymentRewardInfo(used: $used, availableCoins: $availableCoins, canRedeem: $canRedeem, rewardDiscount: $rewardDiscount, rewardCoinsRedeemed: $rewardCoinsRedeemed, rewardCoinsEarned: $rewardCoinsEarned, payableAmount: $payableAmount)';
}


}

/// @nodoc
abstract mixin class _$PaymentRewardInfoCopyWith<$Res> implements $PaymentRewardInfoCopyWith<$Res> {
  factory _$PaymentRewardInfoCopyWith(_PaymentRewardInfo value, $Res Function(_PaymentRewardInfo) _then) = __$PaymentRewardInfoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: boolFromJson) bool used,@JsonKey(name: 'available_coins', fromJson: intFromJson) int availableCoins,@JsonKey(name: 'can_redeem', fromJson: boolFromJson) bool canRedeem,@JsonKey(name: 'reward_discount', fromJson: doubleFromJson) double rewardDiscount,@JsonKey(name: 'reward_coins_redeemed', fromJson: intFromJson) int rewardCoinsRedeemed,@JsonKey(name: 'reward_coins_earned', fromJson: intFromJson) int rewardCoinsEarned,@JsonKey(name: 'payable_amount', fromJson: doubleFromJson) double payableAmount
});




}
/// @nodoc
class __$PaymentRewardInfoCopyWithImpl<$Res>
    implements _$PaymentRewardInfoCopyWith<$Res> {
  __$PaymentRewardInfoCopyWithImpl(this._self, this._then);

  final _PaymentRewardInfo _self;
  final $Res Function(_PaymentRewardInfo) _then;

/// Create a copy of PaymentRewardInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? used = null,Object? availableCoins = null,Object? canRedeem = null,Object? rewardDiscount = null,Object? rewardCoinsRedeemed = null,Object? rewardCoinsEarned = null,Object? payableAmount = null,}) {
  return _then(_PaymentRewardInfo(
used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as bool,availableCoins: null == availableCoins ? _self.availableCoins : availableCoins // ignore: cast_nullable_to_non_nullable
as int,canRedeem: null == canRedeem ? _self.canRedeem : canRedeem // ignore: cast_nullable_to_non_nullable
as bool,rewardDiscount: null == rewardDiscount ? _self.rewardDiscount : rewardDiscount // ignore: cast_nullable_to_non_nullable
as double,rewardCoinsRedeemed: null == rewardCoinsRedeemed ? _self.rewardCoinsRedeemed : rewardCoinsRedeemed // ignore: cast_nullable_to_non_nullable
as int,rewardCoinsEarned: null == rewardCoinsEarned ? _self.rewardCoinsEarned : rewardCoinsEarned // ignore: cast_nullable_to_non_nullable
as int,payableAmount: null == payableAmount ? _self.payableAmount : payableAmount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$PaymentCustomer {

 String get name; String get email; String get contact;
/// Create a copy of PaymentCustomer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentCustomerCopyWith<PaymentCustomer> get copyWith => _$PaymentCustomerCopyWithImpl<PaymentCustomer>(this as PaymentCustomer, _$identity);

  /// Serializes this PaymentCustomer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentCustomer&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.contact, contact) || other.contact == contact));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email,contact);

@override
String toString() {
  return 'PaymentCustomer(name: $name, email: $email, contact: $contact)';
}


}

/// @nodoc
abstract mixin class $PaymentCustomerCopyWith<$Res>  {
  factory $PaymentCustomerCopyWith(PaymentCustomer value, $Res Function(PaymentCustomer) _then) = _$PaymentCustomerCopyWithImpl;
@useResult
$Res call({
 String name, String email, String contact
});




}
/// @nodoc
class _$PaymentCustomerCopyWithImpl<$Res>
    implements $PaymentCustomerCopyWith<$Res> {
  _$PaymentCustomerCopyWithImpl(this._self, this._then);

  final PaymentCustomer _self;
  final $Res Function(PaymentCustomer) _then;

/// Create a copy of PaymentCustomer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? email = null,Object? contact = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,contact: null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentCustomer].
extension PaymentCustomerPatterns on PaymentCustomer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentCustomer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentCustomer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentCustomer value)  $default,){
final _that = this;
switch (_that) {
case _PaymentCustomer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentCustomer value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentCustomer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String email,  String contact)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentCustomer() when $default != null:
return $default(_that.name,_that.email,_that.contact);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String email,  String contact)  $default,) {final _that = this;
switch (_that) {
case _PaymentCustomer():
return $default(_that.name,_that.email,_that.contact);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String email,  String contact)?  $default,) {final _that = this;
switch (_that) {
case _PaymentCustomer() when $default != null:
return $default(_that.name,_that.email,_that.contact);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _PaymentCustomer implements PaymentCustomer {
  const _PaymentCustomer({this.name = '', this.email = '', this.contact = ''});
  factory _PaymentCustomer.fromJson(Map<String, dynamic> json) => _$PaymentCustomerFromJson(json);

@override@JsonKey() final  String name;
@override@JsonKey() final  String email;
@override@JsonKey() final  String contact;

/// Create a copy of PaymentCustomer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentCustomerCopyWith<_PaymentCustomer> get copyWith => __$PaymentCustomerCopyWithImpl<_PaymentCustomer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentCustomerToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentCustomer&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.contact, contact) || other.contact == contact));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email,contact);

@override
String toString() {
  return 'PaymentCustomer(name: $name, email: $email, contact: $contact)';
}


}

/// @nodoc
abstract mixin class _$PaymentCustomerCopyWith<$Res> implements $PaymentCustomerCopyWith<$Res> {
  factory _$PaymentCustomerCopyWith(_PaymentCustomer value, $Res Function(_PaymentCustomer) _then) = __$PaymentCustomerCopyWithImpl;
@override @useResult
$Res call({
 String name, String email, String contact
});




}
/// @nodoc
class __$PaymentCustomerCopyWithImpl<$Res>
    implements _$PaymentCustomerCopyWith<$Res> {
  __$PaymentCustomerCopyWithImpl(this._self, this._then);

  final _PaymentCustomer _self;
  final $Res Function(_PaymentCustomer) _then;

/// Create a copy of PaymentCustomer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,Object? contact = null,}) {
  return _then(_PaymentCustomer(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,contact: null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PaymentSummary {

@JsonKey(fromJson: doubleFromJson) double get subtotal;@JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) double get deliveryCharge;@JsonKey(name: 'reward_discount', fromJson: doubleFromJson) double get rewardDiscount;@JsonKey(fromJson: doubleFromJson) double get total;
/// Create a copy of PaymentSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentSummaryCopyWith<PaymentSummary> get copyWith => _$PaymentSummaryCopyWithImpl<PaymentSummary>(this as PaymentSummary, _$identity);

  /// Serializes this PaymentSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentSummary&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.deliveryCharge, deliveryCharge) || other.deliveryCharge == deliveryCharge)&&(identical(other.rewardDiscount, rewardDiscount) || other.rewardDiscount == rewardDiscount)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subtotal,deliveryCharge,rewardDiscount,total);

@override
String toString() {
  return 'PaymentSummary(subtotal: $subtotal, deliveryCharge: $deliveryCharge, rewardDiscount: $rewardDiscount, total: $total)';
}


}

/// @nodoc
abstract mixin class $PaymentSummaryCopyWith<$Res>  {
  factory $PaymentSummaryCopyWith(PaymentSummary value, $Res Function(PaymentSummary) _then) = _$PaymentSummaryCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: doubleFromJson) double subtotal,@JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) double deliveryCharge,@JsonKey(name: 'reward_discount', fromJson: doubleFromJson) double rewardDiscount,@JsonKey(fromJson: doubleFromJson) double total
});




}
/// @nodoc
class _$PaymentSummaryCopyWithImpl<$Res>
    implements $PaymentSummaryCopyWith<$Res> {
  _$PaymentSummaryCopyWithImpl(this._self, this._then);

  final PaymentSummary _self;
  final $Res Function(PaymentSummary) _then;

/// Create a copy of PaymentSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subtotal = null,Object? deliveryCharge = null,Object? rewardDiscount = null,Object? total = null,}) {
  return _then(_self.copyWith(
subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,deliveryCharge: null == deliveryCharge ? _self.deliveryCharge : deliveryCharge // ignore: cast_nullable_to_non_nullable
as double,rewardDiscount: null == rewardDiscount ? _self.rewardDiscount : rewardDiscount // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentSummary].
extension PaymentSummaryPatterns on PaymentSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentSummary value)  $default,){
final _that = this;
switch (_that) {
case _PaymentSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentSummary value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(name: 'delivery_charge', fromJson: doubleFromJson)  double deliveryCharge, @JsonKey(name: 'reward_discount', fromJson: doubleFromJson)  double rewardDiscount, @JsonKey(fromJson: doubleFromJson)  double total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentSummary() when $default != null:
return $default(_that.subtotal,_that.deliveryCharge,_that.rewardDiscount,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(name: 'delivery_charge', fromJson: doubleFromJson)  double deliveryCharge, @JsonKey(name: 'reward_discount', fromJson: doubleFromJson)  double rewardDiscount, @JsonKey(fromJson: doubleFromJson)  double total)  $default,) {final _that = this;
switch (_that) {
case _PaymentSummary():
return $default(_that.subtotal,_that.deliveryCharge,_that.rewardDiscount,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(name: 'delivery_charge', fromJson: doubleFromJson)  double deliveryCharge, @JsonKey(name: 'reward_discount', fromJson: doubleFromJson)  double rewardDiscount, @JsonKey(fromJson: doubleFromJson)  double total)?  $default,) {final _that = this;
switch (_that) {
case _PaymentSummary() when $default != null:
return $default(_that.subtotal,_that.deliveryCharge,_that.rewardDiscount,_that.total);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _PaymentSummary implements PaymentSummary {
  const _PaymentSummary({@JsonKey(fromJson: doubleFromJson) this.subtotal = 0, @JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) this.deliveryCharge = 0, @JsonKey(name: 'reward_discount', fromJson: doubleFromJson) this.rewardDiscount = 0, @JsonKey(fromJson: doubleFromJson) this.total = 0});
  factory _PaymentSummary.fromJson(Map<String, dynamic> json) => _$PaymentSummaryFromJson(json);

@override@JsonKey(fromJson: doubleFromJson) final  double subtotal;
@override@JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) final  double deliveryCharge;
@override@JsonKey(name: 'reward_discount', fromJson: doubleFromJson) final  double rewardDiscount;
@override@JsonKey(fromJson: doubleFromJson) final  double total;

/// Create a copy of PaymentSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentSummaryCopyWith<_PaymentSummary> get copyWith => __$PaymentSummaryCopyWithImpl<_PaymentSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentSummary&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.deliveryCharge, deliveryCharge) || other.deliveryCharge == deliveryCharge)&&(identical(other.rewardDiscount, rewardDiscount) || other.rewardDiscount == rewardDiscount)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subtotal,deliveryCharge,rewardDiscount,total);

@override
String toString() {
  return 'PaymentSummary(subtotal: $subtotal, deliveryCharge: $deliveryCharge, rewardDiscount: $rewardDiscount, total: $total)';
}


}

/// @nodoc
abstract mixin class _$PaymentSummaryCopyWith<$Res> implements $PaymentSummaryCopyWith<$Res> {
  factory _$PaymentSummaryCopyWith(_PaymentSummary value, $Res Function(_PaymentSummary) _then) = __$PaymentSummaryCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: doubleFromJson) double subtotal,@JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) double deliveryCharge,@JsonKey(name: 'reward_discount', fromJson: doubleFromJson) double rewardDiscount,@JsonKey(fromJson: doubleFromJson) double total
});




}
/// @nodoc
class __$PaymentSummaryCopyWithImpl<$Res>
    implements _$PaymentSummaryCopyWith<$Res> {
  __$PaymentSummaryCopyWithImpl(this._self, this._then);

  final _PaymentSummary _self;
  final $Res Function(_PaymentSummary) _then;

/// Create a copy of PaymentSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subtotal = null,Object? deliveryCharge = null,Object? rewardDiscount = null,Object? total = null,}) {
  return _then(_PaymentSummary(
subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,deliveryCharge: null == deliveryCharge ? _self.deliveryCharge : deliveryCharge // ignore: cast_nullable_to_non_nullable
as double,rewardDiscount: null == rewardDiscount ? _self.rewardDiscount : rewardDiscount // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$CreatePaymentResponse {

@JsonKey(fromJson: boolFromJson) bool get success; String get key;@JsonKey(name: 'razorpay_order_id') String get razorpayOrderId;@JsonKey(name: 'payment_link') String get paymentLink;@JsonKey(name: 'payment_link_id') String get paymentLinkId;/// Server payment intent; sent back with the Razorpay payment id when
/// placing the order (6 Dec handover).
@JsonKey(name: 'payment_intent_id', fromJson: stringFromJson) String get paymentIntentId;/// Amount in paise.
@JsonKey(fromJson: intFromJson) int get amount; String get currency; String get type; PaymentRewardInfo? get reward; PaymentCustomer? get customer; PaymentSummary? get summary;
/// Create a copy of CreatePaymentResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatePaymentResponseCopyWith<CreatePaymentResponse> get copyWith => _$CreatePaymentResponseCopyWithImpl<CreatePaymentResponse>(this as CreatePaymentResponse, _$identity);

  /// Serializes this CreatePaymentResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatePaymentResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.key, key) || other.key == key)&&(identical(other.razorpayOrderId, razorpayOrderId) || other.razorpayOrderId == razorpayOrderId)&&(identical(other.paymentLink, paymentLink) || other.paymentLink == paymentLink)&&(identical(other.paymentLinkId, paymentLinkId) || other.paymentLinkId == paymentLinkId)&&(identical(other.paymentIntentId, paymentIntentId) || other.paymentIntentId == paymentIntentId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.type, type) || other.type == type)&&(identical(other.reward, reward) || other.reward == reward)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.summary, summary) || other.summary == summary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success,key,razorpayOrderId,paymentLink,paymentLinkId,paymentIntentId,amount,currency,type,reward,customer,summary);

@override
String toString() {
  return 'CreatePaymentResponse(success: $success, key: $key, razorpayOrderId: $razorpayOrderId, paymentLink: $paymentLink, paymentLinkId: $paymentLinkId, paymentIntentId: $paymentIntentId, amount: $amount, currency: $currency, type: $type, reward: $reward, customer: $customer, summary: $summary)';
}


}

/// @nodoc
abstract mixin class $CreatePaymentResponseCopyWith<$Res>  {
  factory $CreatePaymentResponseCopyWith(CreatePaymentResponse value, $Res Function(CreatePaymentResponse) _then) = _$CreatePaymentResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: boolFromJson) bool success, String key,@JsonKey(name: 'razorpay_order_id') String razorpayOrderId,@JsonKey(name: 'payment_link') String paymentLink,@JsonKey(name: 'payment_link_id') String paymentLinkId,@JsonKey(name: 'payment_intent_id', fromJson: stringFromJson) String paymentIntentId,@JsonKey(fromJson: intFromJson) int amount, String currency, String type, PaymentRewardInfo? reward, PaymentCustomer? customer, PaymentSummary? summary
});


$PaymentRewardInfoCopyWith<$Res>? get reward;$PaymentCustomerCopyWith<$Res>? get customer;$PaymentSummaryCopyWith<$Res>? get summary;

}
/// @nodoc
class _$CreatePaymentResponseCopyWithImpl<$Res>
    implements $CreatePaymentResponseCopyWith<$Res> {
  _$CreatePaymentResponseCopyWithImpl(this._self, this._then);

  final CreatePaymentResponse _self;
  final $Res Function(CreatePaymentResponse) _then;

/// Create a copy of CreatePaymentResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? key = null,Object? razorpayOrderId = null,Object? paymentLink = null,Object? paymentLinkId = null,Object? paymentIntentId = null,Object? amount = null,Object? currency = null,Object? type = null,Object? reward = freezed,Object? customer = freezed,Object? summary = freezed,}) {
  return _then(_self.copyWith(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,razorpayOrderId: null == razorpayOrderId ? _self.razorpayOrderId : razorpayOrderId // ignore: cast_nullable_to_non_nullable
as String,paymentLink: null == paymentLink ? _self.paymentLink : paymentLink // ignore: cast_nullable_to_non_nullable
as String,paymentLinkId: null == paymentLinkId ? _self.paymentLinkId : paymentLinkId // ignore: cast_nullable_to_non_nullable
as String,paymentIntentId: null == paymentIntentId ? _self.paymentIntentId : paymentIntentId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,reward: freezed == reward ? _self.reward : reward // ignore: cast_nullable_to_non_nullable
as PaymentRewardInfo?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as PaymentCustomer?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as PaymentSummary?,
  ));
}
/// Create a copy of CreatePaymentResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentRewardInfoCopyWith<$Res>? get reward {
    if (_self.reward == null) {
    return null;
  }

  return $PaymentRewardInfoCopyWith<$Res>(_self.reward!, (value) {
    return _then(_self.copyWith(reward: value));
  });
}/// Create a copy of CreatePaymentResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentCustomerCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $PaymentCustomerCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}/// Create a copy of CreatePaymentResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentSummaryCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $PaymentSummaryCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreatePaymentResponse].
extension CreatePaymentResponsePatterns on CreatePaymentResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatePaymentResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatePaymentResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatePaymentResponse value)  $default,){
final _that = this;
switch (_that) {
case _CreatePaymentResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatePaymentResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CreatePaymentResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: boolFromJson)  bool success,  String key, @JsonKey(name: 'razorpay_order_id')  String razorpayOrderId, @JsonKey(name: 'payment_link')  String paymentLink, @JsonKey(name: 'payment_link_id')  String paymentLinkId, @JsonKey(name: 'payment_intent_id', fromJson: stringFromJson)  String paymentIntentId, @JsonKey(fromJson: intFromJson)  int amount,  String currency,  String type,  PaymentRewardInfo? reward,  PaymentCustomer? customer,  PaymentSummary? summary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatePaymentResponse() when $default != null:
return $default(_that.success,_that.key,_that.razorpayOrderId,_that.paymentLink,_that.paymentLinkId,_that.paymentIntentId,_that.amount,_that.currency,_that.type,_that.reward,_that.customer,_that.summary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: boolFromJson)  bool success,  String key, @JsonKey(name: 'razorpay_order_id')  String razorpayOrderId, @JsonKey(name: 'payment_link')  String paymentLink, @JsonKey(name: 'payment_link_id')  String paymentLinkId, @JsonKey(name: 'payment_intent_id', fromJson: stringFromJson)  String paymentIntentId, @JsonKey(fromJson: intFromJson)  int amount,  String currency,  String type,  PaymentRewardInfo? reward,  PaymentCustomer? customer,  PaymentSummary? summary)  $default,) {final _that = this;
switch (_that) {
case _CreatePaymentResponse():
return $default(_that.success,_that.key,_that.razorpayOrderId,_that.paymentLink,_that.paymentLinkId,_that.paymentIntentId,_that.amount,_that.currency,_that.type,_that.reward,_that.customer,_that.summary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: boolFromJson)  bool success,  String key, @JsonKey(name: 'razorpay_order_id')  String razorpayOrderId, @JsonKey(name: 'payment_link')  String paymentLink, @JsonKey(name: 'payment_link_id')  String paymentLinkId, @JsonKey(name: 'payment_intent_id', fromJson: stringFromJson)  String paymentIntentId, @JsonKey(fromJson: intFromJson)  int amount,  String currency,  String type,  PaymentRewardInfo? reward,  PaymentCustomer? customer,  PaymentSummary? summary)?  $default,) {final _that = this;
switch (_that) {
case _CreatePaymentResponse() when $default != null:
return $default(_that.success,_that.key,_that.razorpayOrderId,_that.paymentLink,_that.paymentLinkId,_that.paymentIntentId,_that.amount,_that.currency,_that.type,_that.reward,_that.customer,_that.summary);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _CreatePaymentResponse implements CreatePaymentResponse {
  const _CreatePaymentResponse({@JsonKey(fromJson: boolFromJson) this.success = false, this.key = '', @JsonKey(name: 'razorpay_order_id') this.razorpayOrderId = '', @JsonKey(name: 'payment_link') this.paymentLink = '', @JsonKey(name: 'payment_link_id') this.paymentLinkId = '', @JsonKey(name: 'payment_intent_id', fromJson: stringFromJson) this.paymentIntentId = '', @JsonKey(fromJson: intFromJson) this.amount = 0, this.currency = 'INR', this.type = '', this.reward, this.customer, this.summary});
  factory _CreatePaymentResponse.fromJson(Map<String, dynamic> json) => _$CreatePaymentResponseFromJson(json);

@override@JsonKey(fromJson: boolFromJson) final  bool success;
@override@JsonKey() final  String key;
@override@JsonKey(name: 'razorpay_order_id') final  String razorpayOrderId;
@override@JsonKey(name: 'payment_link') final  String paymentLink;
@override@JsonKey(name: 'payment_link_id') final  String paymentLinkId;
/// Server payment intent; sent back with the Razorpay payment id when
/// placing the order (6 Dec handover).
@override@JsonKey(name: 'payment_intent_id', fromJson: stringFromJson) final  String paymentIntentId;
/// Amount in paise.
@override@JsonKey(fromJson: intFromJson) final  int amount;
@override@JsonKey() final  String currency;
@override@JsonKey() final  String type;
@override final  PaymentRewardInfo? reward;
@override final  PaymentCustomer? customer;
@override final  PaymentSummary? summary;

/// Create a copy of CreatePaymentResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatePaymentResponseCopyWith<_CreatePaymentResponse> get copyWith => __$CreatePaymentResponseCopyWithImpl<_CreatePaymentResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreatePaymentResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatePaymentResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.key, key) || other.key == key)&&(identical(other.razorpayOrderId, razorpayOrderId) || other.razorpayOrderId == razorpayOrderId)&&(identical(other.paymentLink, paymentLink) || other.paymentLink == paymentLink)&&(identical(other.paymentLinkId, paymentLinkId) || other.paymentLinkId == paymentLinkId)&&(identical(other.paymentIntentId, paymentIntentId) || other.paymentIntentId == paymentIntentId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.type, type) || other.type == type)&&(identical(other.reward, reward) || other.reward == reward)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.summary, summary) || other.summary == summary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success,key,razorpayOrderId,paymentLink,paymentLinkId,paymentIntentId,amount,currency,type,reward,customer,summary);

@override
String toString() {
  return 'CreatePaymentResponse(success: $success, key: $key, razorpayOrderId: $razorpayOrderId, paymentLink: $paymentLink, paymentLinkId: $paymentLinkId, paymentIntentId: $paymentIntentId, amount: $amount, currency: $currency, type: $type, reward: $reward, customer: $customer, summary: $summary)';
}


}

/// @nodoc
abstract mixin class _$CreatePaymentResponseCopyWith<$Res> implements $CreatePaymentResponseCopyWith<$Res> {
  factory _$CreatePaymentResponseCopyWith(_CreatePaymentResponse value, $Res Function(_CreatePaymentResponse) _then) = __$CreatePaymentResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: boolFromJson) bool success, String key,@JsonKey(name: 'razorpay_order_id') String razorpayOrderId,@JsonKey(name: 'payment_link') String paymentLink,@JsonKey(name: 'payment_link_id') String paymentLinkId,@JsonKey(name: 'payment_intent_id', fromJson: stringFromJson) String paymentIntentId,@JsonKey(fromJson: intFromJson) int amount, String currency, String type, PaymentRewardInfo? reward, PaymentCustomer? customer, PaymentSummary? summary
});


@override $PaymentRewardInfoCopyWith<$Res>? get reward;@override $PaymentCustomerCopyWith<$Res>? get customer;@override $PaymentSummaryCopyWith<$Res>? get summary;

}
/// @nodoc
class __$CreatePaymentResponseCopyWithImpl<$Res>
    implements _$CreatePaymentResponseCopyWith<$Res> {
  __$CreatePaymentResponseCopyWithImpl(this._self, this._then);

  final _CreatePaymentResponse _self;
  final $Res Function(_CreatePaymentResponse) _then;

/// Create a copy of CreatePaymentResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? key = null,Object? razorpayOrderId = null,Object? paymentLink = null,Object? paymentLinkId = null,Object? paymentIntentId = null,Object? amount = null,Object? currency = null,Object? type = null,Object? reward = freezed,Object? customer = freezed,Object? summary = freezed,}) {
  return _then(_CreatePaymentResponse(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,razorpayOrderId: null == razorpayOrderId ? _self.razorpayOrderId : razorpayOrderId // ignore: cast_nullable_to_non_nullable
as String,paymentLink: null == paymentLink ? _self.paymentLink : paymentLink // ignore: cast_nullable_to_non_nullable
as String,paymentLinkId: null == paymentLinkId ? _self.paymentLinkId : paymentLinkId // ignore: cast_nullable_to_non_nullable
as String,paymentIntentId: null == paymentIntentId ? _self.paymentIntentId : paymentIntentId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,reward: freezed == reward ? _self.reward : reward // ignore: cast_nullable_to_non_nullable
as PaymentRewardInfo?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as PaymentCustomer?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as PaymentSummary?,
  ));
}

/// Create a copy of CreatePaymentResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentRewardInfoCopyWith<$Res>? get reward {
    if (_self.reward == null) {
    return null;
  }

  return $PaymentRewardInfoCopyWith<$Res>(_self.reward!, (value) {
    return _then(_self.copyWith(reward: value));
  });
}/// Create a copy of CreatePaymentResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentCustomerCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $PaymentCustomerCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}/// Create a copy of CreatePaymentResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentSummaryCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $PaymentSummaryCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// @nodoc
mixin _$PlaceOrderResponse {

@JsonKey(name: 'order_id', fromJson: stringFromJson) String get orderId;@JsonKey(name: 'order_number') String get orderNumber; String get status;@JsonKey(name: 'tracking_url') String get trackingUrl;@JsonKey(name: 'dispatch_date') String get dispatchDate;@JsonKey() String get notes;@JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) double get deliveryCharge;@JsonKey(fromJson: doubleFromJson) double get total;@JsonKey(fromJson: doubleFromJson) double get discount;@JsonKey(fromJson: dynamicListFromJson) List<dynamic> get discounts;@JsonKey(name: 'loyalty_applied') bool get loyaltyApplied; String get eta;@JsonKey(name: 'payment_method') String get paymentMethod; String get message;
/// Create a copy of PlaceOrderResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceOrderResponseCopyWith<PlaceOrderResponse> get copyWith => _$PlaceOrderResponseCopyWithImpl<PlaceOrderResponse>(this as PlaceOrderResponse, _$identity);

  /// Serializes this PlaceOrderResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceOrderResponse&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&(identical(other.status, status) || other.status == status)&&(identical(other.trackingUrl, trackingUrl) || other.trackingUrl == trackingUrl)&&(identical(other.dispatchDate, dispatchDate) || other.dispatchDate == dispatchDate)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.deliveryCharge, deliveryCharge) || other.deliveryCharge == deliveryCharge)&&(identical(other.total, total) || other.total == total)&&(identical(other.discount, discount) || other.discount == discount)&&const DeepCollectionEquality().equals(other.discounts, discounts)&&(identical(other.loyaltyApplied, loyaltyApplied) || other.loyaltyApplied == loyaltyApplied)&&(identical(other.eta, eta) || other.eta == eta)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,orderId,orderNumber,status,trackingUrl,dispatchDate,notes,deliveryCharge,total,discount,const DeepCollectionEquality().hash(discounts),loyaltyApplied,eta,paymentMethod,message);

@override
String toString() {
  return 'PlaceOrderResponse(orderId: $orderId, orderNumber: $orderNumber, status: $status, trackingUrl: $trackingUrl, dispatchDate: $dispatchDate, notes: $notes, deliveryCharge: $deliveryCharge, total: $total, discount: $discount, discounts: $discounts, loyaltyApplied: $loyaltyApplied, eta: $eta, paymentMethod: $paymentMethod, message: $message)';
}


}

/// @nodoc
abstract mixin class $PlaceOrderResponseCopyWith<$Res>  {
  factory $PlaceOrderResponseCopyWith(PlaceOrderResponse value, $Res Function(PlaceOrderResponse) _then) = _$PlaceOrderResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'order_id', fromJson: stringFromJson) String orderId,@JsonKey(name: 'order_number') String orderNumber, String status,@JsonKey(name: 'tracking_url') String trackingUrl,@JsonKey(name: 'dispatch_date') String dispatchDate,@JsonKey() String notes,@JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) double deliveryCharge,@JsonKey(fromJson: doubleFromJson) double total,@JsonKey(fromJson: doubleFromJson) double discount,@JsonKey(fromJson: dynamicListFromJson) List<dynamic> discounts,@JsonKey(name: 'loyalty_applied') bool loyaltyApplied, String eta,@JsonKey(name: 'payment_method') String paymentMethod, String message
});




}
/// @nodoc
class _$PlaceOrderResponseCopyWithImpl<$Res>
    implements $PlaceOrderResponseCopyWith<$Res> {
  _$PlaceOrderResponseCopyWithImpl(this._self, this._then);

  final PlaceOrderResponse _self;
  final $Res Function(PlaceOrderResponse) _then;

/// Create a copy of PlaceOrderResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderId = null,Object? orderNumber = null,Object? status = null,Object? trackingUrl = null,Object? dispatchDate = null,Object? notes = null,Object? deliveryCharge = null,Object? total = null,Object? discount = null,Object? discounts = null,Object? loyaltyApplied = null,Object? eta = null,Object? paymentMethod = null,Object? message = null,}) {
  return _then(_self.copyWith(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,orderNumber: null == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,trackingUrl: null == trackingUrl ? _self.trackingUrl : trackingUrl // ignore: cast_nullable_to_non_nullable
as String,dispatchDate: null == dispatchDate ? _self.dispatchDate : dispatchDate // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,deliveryCharge: null == deliveryCharge ? _self.deliveryCharge : deliveryCharge // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as double,discounts: null == discounts ? _self.discounts : discounts // ignore: cast_nullable_to_non_nullable
as List<dynamic>,loyaltyApplied: null == loyaltyApplied ? _self.loyaltyApplied : loyaltyApplied // ignore: cast_nullable_to_non_nullable
as bool,eta: null == eta ? _self.eta : eta // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaceOrderResponse].
extension PlaceOrderResponsePatterns on PlaceOrderResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaceOrderResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaceOrderResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaceOrderResponse value)  $default,){
final _that = this;
switch (_that) {
case _PlaceOrderResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaceOrderResponse value)?  $default,){
final _that = this;
switch (_that) {
case _PlaceOrderResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'order_id', fromJson: stringFromJson)  String orderId, @JsonKey(name: 'order_number')  String orderNumber,  String status, @JsonKey(name: 'tracking_url')  String trackingUrl, @JsonKey(name: 'dispatch_date')  String dispatchDate, @JsonKey()  String notes, @JsonKey(name: 'delivery_charge', fromJson: doubleFromJson)  double deliveryCharge, @JsonKey(fromJson: doubleFromJson)  double total, @JsonKey(fromJson: doubleFromJson)  double discount, @JsonKey(fromJson: dynamicListFromJson)  List<dynamic> discounts, @JsonKey(name: 'loyalty_applied')  bool loyaltyApplied,  String eta, @JsonKey(name: 'payment_method')  String paymentMethod,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaceOrderResponse() when $default != null:
return $default(_that.orderId,_that.orderNumber,_that.status,_that.trackingUrl,_that.dispatchDate,_that.notes,_that.deliveryCharge,_that.total,_that.discount,_that.discounts,_that.loyaltyApplied,_that.eta,_that.paymentMethod,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'order_id', fromJson: stringFromJson)  String orderId, @JsonKey(name: 'order_number')  String orderNumber,  String status, @JsonKey(name: 'tracking_url')  String trackingUrl, @JsonKey(name: 'dispatch_date')  String dispatchDate, @JsonKey()  String notes, @JsonKey(name: 'delivery_charge', fromJson: doubleFromJson)  double deliveryCharge, @JsonKey(fromJson: doubleFromJson)  double total, @JsonKey(fromJson: doubleFromJson)  double discount, @JsonKey(fromJson: dynamicListFromJson)  List<dynamic> discounts, @JsonKey(name: 'loyalty_applied')  bool loyaltyApplied,  String eta, @JsonKey(name: 'payment_method')  String paymentMethod,  String message)  $default,) {final _that = this;
switch (_that) {
case _PlaceOrderResponse():
return $default(_that.orderId,_that.orderNumber,_that.status,_that.trackingUrl,_that.dispatchDate,_that.notes,_that.deliveryCharge,_that.total,_that.discount,_that.discounts,_that.loyaltyApplied,_that.eta,_that.paymentMethod,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'order_id', fromJson: stringFromJson)  String orderId, @JsonKey(name: 'order_number')  String orderNumber,  String status, @JsonKey(name: 'tracking_url')  String trackingUrl, @JsonKey(name: 'dispatch_date')  String dispatchDate, @JsonKey()  String notes, @JsonKey(name: 'delivery_charge', fromJson: doubleFromJson)  double deliveryCharge, @JsonKey(fromJson: doubleFromJson)  double total, @JsonKey(fromJson: doubleFromJson)  double discount, @JsonKey(fromJson: dynamicListFromJson)  List<dynamic> discounts, @JsonKey(name: 'loyalty_applied')  bool loyaltyApplied,  String eta, @JsonKey(name: 'payment_method')  String paymentMethod,  String message)?  $default,) {final _that = this;
switch (_that) {
case _PlaceOrderResponse() when $default != null:
return $default(_that.orderId,_that.orderNumber,_that.status,_that.trackingUrl,_that.dispatchDate,_that.notes,_that.deliveryCharge,_that.total,_that.discount,_that.discounts,_that.loyaltyApplied,_that.eta,_that.paymentMethod,_that.message);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _PlaceOrderResponse implements PlaceOrderResponse {
  const _PlaceOrderResponse({@JsonKey(name: 'order_id', fromJson: stringFromJson) this.orderId = '', @JsonKey(name: 'order_number') this.orderNumber = '', this.status = '', @JsonKey(name: 'tracking_url') this.trackingUrl = '', @JsonKey(name: 'dispatch_date') this.dispatchDate = '', @JsonKey() this.notes = '', @JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) this.deliveryCharge = 0, @JsonKey(fromJson: doubleFromJson) this.total = 0, @JsonKey(fromJson: doubleFromJson) this.discount = 0, @JsonKey(fromJson: dynamicListFromJson) final  List<dynamic> discounts = const [], @JsonKey(name: 'loyalty_applied') this.loyaltyApplied = false, this.eta = '', @JsonKey(name: 'payment_method') this.paymentMethod = '', this.message = ''}): _discounts = discounts;
  factory _PlaceOrderResponse.fromJson(Map<String, dynamic> json) => _$PlaceOrderResponseFromJson(json);

@override@JsonKey(name: 'order_id', fromJson: stringFromJson) final  String orderId;
@override@JsonKey(name: 'order_number') final  String orderNumber;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'tracking_url') final  String trackingUrl;
@override@JsonKey(name: 'dispatch_date') final  String dispatchDate;
@override@JsonKey() final  String notes;
@override@JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) final  double deliveryCharge;
@override@JsonKey(fromJson: doubleFromJson) final  double total;
@override@JsonKey(fromJson: doubleFromJson) final  double discount;
 final  List<dynamic> _discounts;
@override@JsonKey(fromJson: dynamicListFromJson) List<dynamic> get discounts {
  if (_discounts is EqualUnmodifiableListView) return _discounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_discounts);
}

@override@JsonKey(name: 'loyalty_applied') final  bool loyaltyApplied;
@override@JsonKey() final  String eta;
@override@JsonKey(name: 'payment_method') final  String paymentMethod;
@override@JsonKey() final  String message;

/// Create a copy of PlaceOrderResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaceOrderResponseCopyWith<_PlaceOrderResponse> get copyWith => __$PlaceOrderResponseCopyWithImpl<_PlaceOrderResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaceOrderResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaceOrderResponse&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&(identical(other.status, status) || other.status == status)&&(identical(other.trackingUrl, trackingUrl) || other.trackingUrl == trackingUrl)&&(identical(other.dispatchDate, dispatchDate) || other.dispatchDate == dispatchDate)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.deliveryCharge, deliveryCharge) || other.deliveryCharge == deliveryCharge)&&(identical(other.total, total) || other.total == total)&&(identical(other.discount, discount) || other.discount == discount)&&const DeepCollectionEquality().equals(other._discounts, _discounts)&&(identical(other.loyaltyApplied, loyaltyApplied) || other.loyaltyApplied == loyaltyApplied)&&(identical(other.eta, eta) || other.eta == eta)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,orderId,orderNumber,status,trackingUrl,dispatchDate,notes,deliveryCharge,total,discount,const DeepCollectionEquality().hash(_discounts),loyaltyApplied,eta,paymentMethod,message);

@override
String toString() {
  return 'PlaceOrderResponse(orderId: $orderId, orderNumber: $orderNumber, status: $status, trackingUrl: $trackingUrl, dispatchDate: $dispatchDate, notes: $notes, deliveryCharge: $deliveryCharge, total: $total, discount: $discount, discounts: $discounts, loyaltyApplied: $loyaltyApplied, eta: $eta, paymentMethod: $paymentMethod, message: $message)';
}


}

/// @nodoc
abstract mixin class _$PlaceOrderResponseCopyWith<$Res> implements $PlaceOrderResponseCopyWith<$Res> {
  factory _$PlaceOrderResponseCopyWith(_PlaceOrderResponse value, $Res Function(_PlaceOrderResponse) _then) = __$PlaceOrderResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'order_id', fromJson: stringFromJson) String orderId,@JsonKey(name: 'order_number') String orderNumber, String status,@JsonKey(name: 'tracking_url') String trackingUrl,@JsonKey(name: 'dispatch_date') String dispatchDate,@JsonKey() String notes,@JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) double deliveryCharge,@JsonKey(fromJson: doubleFromJson) double total,@JsonKey(fromJson: doubleFromJson) double discount,@JsonKey(fromJson: dynamicListFromJson) List<dynamic> discounts,@JsonKey(name: 'loyalty_applied') bool loyaltyApplied, String eta,@JsonKey(name: 'payment_method') String paymentMethod, String message
});




}
/// @nodoc
class __$PlaceOrderResponseCopyWithImpl<$Res>
    implements _$PlaceOrderResponseCopyWith<$Res> {
  __$PlaceOrderResponseCopyWithImpl(this._self, this._then);

  final _PlaceOrderResponse _self;
  final $Res Function(_PlaceOrderResponse) _then;

/// Create a copy of PlaceOrderResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderId = null,Object? orderNumber = null,Object? status = null,Object? trackingUrl = null,Object? dispatchDate = null,Object? notes = null,Object? deliveryCharge = null,Object? total = null,Object? discount = null,Object? discounts = null,Object? loyaltyApplied = null,Object? eta = null,Object? paymentMethod = null,Object? message = null,}) {
  return _then(_PlaceOrderResponse(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,orderNumber: null == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,trackingUrl: null == trackingUrl ? _self.trackingUrl : trackingUrl // ignore: cast_nullable_to_non_nullable
as String,dispatchDate: null == dispatchDate ? _self.dispatchDate : dispatchDate // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,deliveryCharge: null == deliveryCharge ? _self.deliveryCharge : deliveryCharge // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as double,discounts: null == discounts ? _self._discounts : discounts // ignore: cast_nullable_to_non_nullable
as List<dynamic>,loyaltyApplied: null == loyaltyApplied ? _self.loyaltyApplied : loyaltyApplied // ignore: cast_nullable_to_non_nullable
as bool,eta: null == eta ? _self.eta : eta // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$OrderTrackResponse {

@JsonKey(name: 'order_number') String get orderNumber; String get status; String get eta;
/// Create a copy of OrderTrackResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderTrackResponseCopyWith<OrderTrackResponse> get copyWith => _$OrderTrackResponseCopyWithImpl<OrderTrackResponse>(this as OrderTrackResponse, _$identity);

  /// Serializes this OrderTrackResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderTrackResponse&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&(identical(other.status, status) || other.status == status)&&(identical(other.eta, eta) || other.eta == eta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,orderNumber,status,eta);

@override
String toString() {
  return 'OrderTrackResponse(orderNumber: $orderNumber, status: $status, eta: $eta)';
}


}

/// @nodoc
abstract mixin class $OrderTrackResponseCopyWith<$Res>  {
  factory $OrderTrackResponseCopyWith(OrderTrackResponse value, $Res Function(OrderTrackResponse) _then) = _$OrderTrackResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'order_number') String orderNumber, String status, String eta
});




}
/// @nodoc
class _$OrderTrackResponseCopyWithImpl<$Res>
    implements $OrderTrackResponseCopyWith<$Res> {
  _$OrderTrackResponseCopyWithImpl(this._self, this._then);

  final OrderTrackResponse _self;
  final $Res Function(OrderTrackResponse) _then;

/// Create a copy of OrderTrackResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderNumber = null,Object? status = null,Object? eta = null,}) {
  return _then(_self.copyWith(
orderNumber: null == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,eta: null == eta ? _self.eta : eta // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderTrackResponse].
extension OrderTrackResponsePatterns on OrderTrackResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderTrackResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderTrackResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderTrackResponse value)  $default,){
final _that = this;
switch (_that) {
case _OrderTrackResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderTrackResponse value)?  $default,){
final _that = this;
switch (_that) {
case _OrderTrackResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'order_number')  String orderNumber,  String status,  String eta)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderTrackResponse() when $default != null:
return $default(_that.orderNumber,_that.status,_that.eta);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'order_number')  String orderNumber,  String status,  String eta)  $default,) {final _that = this;
switch (_that) {
case _OrderTrackResponse():
return $default(_that.orderNumber,_that.status,_that.eta);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'order_number')  String orderNumber,  String status,  String eta)?  $default,) {final _that = this;
switch (_that) {
case _OrderTrackResponse() when $default != null:
return $default(_that.orderNumber,_that.status,_that.eta);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _OrderTrackResponse implements OrderTrackResponse {
  const _OrderTrackResponse({@JsonKey(name: 'order_number') required this.orderNumber, required this.status, this.eta = ''});
  factory _OrderTrackResponse.fromJson(Map<String, dynamic> json) => _$OrderTrackResponseFromJson(json);

@override@JsonKey(name: 'order_number') final  String orderNumber;
@override final  String status;
@override@JsonKey() final  String eta;

/// Create a copy of OrderTrackResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderTrackResponseCopyWith<_OrderTrackResponse> get copyWith => __$OrderTrackResponseCopyWithImpl<_OrderTrackResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderTrackResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderTrackResponse&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&(identical(other.status, status) || other.status == status)&&(identical(other.eta, eta) || other.eta == eta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,orderNumber,status,eta);

@override
String toString() {
  return 'OrderTrackResponse(orderNumber: $orderNumber, status: $status, eta: $eta)';
}


}

/// @nodoc
abstract mixin class _$OrderTrackResponseCopyWith<$Res> implements $OrderTrackResponseCopyWith<$Res> {
  factory _$OrderTrackResponseCopyWith(_OrderTrackResponse value, $Res Function(_OrderTrackResponse) _then) = __$OrderTrackResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'order_number') String orderNumber, String status, String eta
});




}
/// @nodoc
class __$OrderTrackResponseCopyWithImpl<$Res>
    implements _$OrderTrackResponseCopyWith<$Res> {
  __$OrderTrackResponseCopyWithImpl(this._self, this._then);

  final _OrderTrackResponse _self;
  final $Res Function(_OrderTrackResponse) _then;

/// Create a copy of OrderTrackResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderNumber = null,Object? status = null,Object? eta = null,}) {
  return _then(_OrderTrackResponse(
orderNumber: null == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,eta: null == eta ? _self.eta : eta // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CancelOrderResponse {

 String get message;
/// Create a copy of CancelOrderResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CancelOrderResponseCopyWith<CancelOrderResponse> get copyWith => _$CancelOrderResponseCopyWithImpl<CancelOrderResponse>(this as CancelOrderResponse, _$identity);

  /// Serializes this CancelOrderResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CancelOrderResponse&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CancelOrderResponse(message: $message)';
}


}

/// @nodoc
abstract mixin class $CancelOrderResponseCopyWith<$Res>  {
  factory $CancelOrderResponseCopyWith(CancelOrderResponse value, $Res Function(CancelOrderResponse) _then) = _$CancelOrderResponseCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$CancelOrderResponseCopyWithImpl<$Res>
    implements $CancelOrderResponseCopyWith<$Res> {
  _$CancelOrderResponseCopyWithImpl(this._self, this._then);

  final CancelOrderResponse _self;
  final $Res Function(CancelOrderResponse) _then;

/// Create a copy of CancelOrderResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CancelOrderResponse].
extension CancelOrderResponsePatterns on CancelOrderResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CancelOrderResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CancelOrderResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CancelOrderResponse value)  $default,){
final _that = this;
switch (_that) {
case _CancelOrderResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CancelOrderResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CancelOrderResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CancelOrderResponse() when $default != null:
return $default(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message)  $default,) {final _that = this;
switch (_that) {
case _CancelOrderResponse():
return $default(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message)?  $default,) {final _that = this;
switch (_that) {
case _CancelOrderResponse() when $default != null:
return $default(_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CancelOrderResponse implements CancelOrderResponse {
  const _CancelOrderResponse({required this.message});
  factory _CancelOrderResponse.fromJson(Map<String, dynamic> json) => _$CancelOrderResponseFromJson(json);

@override final  String message;

/// Create a copy of CancelOrderResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CancelOrderResponseCopyWith<_CancelOrderResponse> get copyWith => __$CancelOrderResponseCopyWithImpl<_CancelOrderResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CancelOrderResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancelOrderResponse&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CancelOrderResponse(message: $message)';
}


}

/// @nodoc
abstract mixin class _$CancelOrderResponseCopyWith<$Res> implements $CancelOrderResponseCopyWith<$Res> {
  factory _$CancelOrderResponseCopyWith(_CancelOrderResponse value, $Res Function(_CancelOrderResponse) _then) = __$CancelOrderResponseCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$CancelOrderResponseCopyWithImpl<$Res>
    implements _$CancelOrderResponseCopyWith<$Res> {
  __$CancelOrderResponseCopyWithImpl(this._self, this._then);

  final _CancelOrderResponse _self;
  final $Res Function(_CancelOrderResponse) _then;

/// Create a copy of CancelOrderResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_CancelOrderResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$OrderDetailItem {

@JsonKey(fromJson: stringFromJson) String get productId;@JsonKey(name: 'name_ml') String get nameMl;@JsonKey() String get name;@JsonKey(fromJson: doubleFromJson) double get quantity;@JsonKey() String get unit;@JsonKey(fromJson: doubleFromJson) double get price;@JsonKey(fromJson: doubleFromJson) double get subtotal;@JsonKey(fromJson: stringFromJson) String get imageUrl;@JsonKey(fromJson: boolFromJson) bool get isPreorder;
/// Create a copy of OrderDetailItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderDetailItemCopyWith<OrderDetailItem> get copyWith => _$OrderDetailItemCopyWithImpl<OrderDetailItem>(this as OrderDetailItem, _$identity);

  /// Serializes this OrderDetailItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDetailItem&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.nameMl, nameMl) || other.nameMl == nameMl)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.price, price) || other.price == price)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.isPreorder, isPreorder) || other.isPreorder == isPreorder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,nameMl,name,quantity,unit,price,subtotal,imageUrl,isPreorder);

@override
String toString() {
  return 'OrderDetailItem(productId: $productId, nameMl: $nameMl, name: $name, quantity: $quantity, unit: $unit, price: $price, subtotal: $subtotal, imageUrl: $imageUrl, isPreorder: $isPreorder)';
}


}

/// @nodoc
abstract mixin class $OrderDetailItemCopyWith<$Res>  {
  factory $OrderDetailItemCopyWith(OrderDetailItem value, $Res Function(OrderDetailItem) _then) = _$OrderDetailItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String productId,@JsonKey(name: 'name_ml') String nameMl,@JsonKey() String name,@JsonKey(fromJson: doubleFromJson) double quantity,@JsonKey() String unit,@JsonKey(fromJson: doubleFromJson) double price,@JsonKey(fromJson: doubleFromJson) double subtotal,@JsonKey(fromJson: stringFromJson) String imageUrl,@JsonKey(fromJson: boolFromJson) bool isPreorder
});




}
/// @nodoc
class _$OrderDetailItemCopyWithImpl<$Res>
    implements $OrderDetailItemCopyWith<$Res> {
  _$OrderDetailItemCopyWithImpl(this._self, this._then);

  final OrderDetailItem _self;
  final $Res Function(OrderDetailItem) _then;

/// Create a copy of OrderDetailItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? nameMl = null,Object? name = null,Object? quantity = null,Object? unit = null,Object? price = null,Object? subtotal = null,Object? imageUrl = null,Object? isPreorder = null,}) {
  return _then(_self.copyWith(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,nameMl: null == nameMl ? _self.nameMl : nameMl // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,isPreorder: null == isPreorder ? _self.isPreorder : isPreorder // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderDetailItem].
extension OrderDetailItemPatterns on OrderDetailItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderDetailItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderDetailItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderDetailItem value)  $default,){
final _that = this;
switch (_that) {
case _OrderDetailItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderDetailItem value)?  $default,){
final _that = this;
switch (_that) {
case _OrderDetailItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String productId, @JsonKey(name: 'name_ml')  String nameMl, @JsonKey()  String name, @JsonKey(fromJson: doubleFromJson)  double quantity, @JsonKey()  String unit, @JsonKey(fromJson: doubleFromJson)  double price, @JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(fromJson: stringFromJson)  String imageUrl, @JsonKey(fromJson: boolFromJson)  bool isPreorder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderDetailItem() when $default != null:
return $default(_that.productId,_that.nameMl,_that.name,_that.quantity,_that.unit,_that.price,_that.subtotal,_that.imageUrl,_that.isPreorder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String productId, @JsonKey(name: 'name_ml')  String nameMl, @JsonKey()  String name, @JsonKey(fromJson: doubleFromJson)  double quantity, @JsonKey()  String unit, @JsonKey(fromJson: doubleFromJson)  double price, @JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(fromJson: stringFromJson)  String imageUrl, @JsonKey(fromJson: boolFromJson)  bool isPreorder)  $default,) {final _that = this;
switch (_that) {
case _OrderDetailItem():
return $default(_that.productId,_that.nameMl,_that.name,_that.quantity,_that.unit,_that.price,_that.subtotal,_that.imageUrl,_that.isPreorder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: stringFromJson)  String productId, @JsonKey(name: 'name_ml')  String nameMl, @JsonKey()  String name, @JsonKey(fromJson: doubleFromJson)  double quantity, @JsonKey()  String unit, @JsonKey(fromJson: doubleFromJson)  double price, @JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(fromJson: stringFromJson)  String imageUrl, @JsonKey(fromJson: boolFromJson)  bool isPreorder)?  $default,) {final _that = this;
switch (_that) {
case _OrderDetailItem() when $default != null:
return $default(_that.productId,_that.nameMl,_that.name,_that.quantity,_that.unit,_that.price,_that.subtotal,_that.imageUrl,_that.isPreorder);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _OrderDetailItem implements OrderDetailItem {
  const _OrderDetailItem({@JsonKey(fromJson: stringFromJson) this.productId = '', @JsonKey(name: 'name_ml') this.nameMl = '', @JsonKey() this.name = '', @JsonKey(fromJson: doubleFromJson) this.quantity = 1, @JsonKey() this.unit = '', @JsonKey(fromJson: doubleFromJson) this.price = 0, @JsonKey(fromJson: doubleFromJson) this.subtotal = 0, @JsonKey(fromJson: stringFromJson) this.imageUrl = '', @JsonKey(fromJson: boolFromJson) this.isPreorder = false});
  factory _OrderDetailItem.fromJson(Map<String, dynamic> json) => _$OrderDetailItemFromJson(json);

@override@JsonKey(fromJson: stringFromJson) final  String productId;
@override@JsonKey(name: 'name_ml') final  String nameMl;
@override@JsonKey() final  String name;
@override@JsonKey(fromJson: doubleFromJson) final  double quantity;
@override@JsonKey() final  String unit;
@override@JsonKey(fromJson: doubleFromJson) final  double price;
@override@JsonKey(fromJson: doubleFromJson) final  double subtotal;
@override@JsonKey(fromJson: stringFromJson) final  String imageUrl;
@override@JsonKey(fromJson: boolFromJson) final  bool isPreorder;

/// Create a copy of OrderDetailItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderDetailItemCopyWith<_OrderDetailItem> get copyWith => __$OrderDetailItemCopyWithImpl<_OrderDetailItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderDetailItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderDetailItem&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.nameMl, nameMl) || other.nameMl == nameMl)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.price, price) || other.price == price)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.isPreorder, isPreorder) || other.isPreorder == isPreorder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,nameMl,name,quantity,unit,price,subtotal,imageUrl,isPreorder);

@override
String toString() {
  return 'OrderDetailItem(productId: $productId, nameMl: $nameMl, name: $name, quantity: $quantity, unit: $unit, price: $price, subtotal: $subtotal, imageUrl: $imageUrl, isPreorder: $isPreorder)';
}


}

/// @nodoc
abstract mixin class _$OrderDetailItemCopyWith<$Res> implements $OrderDetailItemCopyWith<$Res> {
  factory _$OrderDetailItemCopyWith(_OrderDetailItem value, $Res Function(_OrderDetailItem) _then) = __$OrderDetailItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String productId,@JsonKey(name: 'name_ml') String nameMl,@JsonKey() String name,@JsonKey(fromJson: doubleFromJson) double quantity,@JsonKey() String unit,@JsonKey(fromJson: doubleFromJson) double price,@JsonKey(fromJson: doubleFromJson) double subtotal,@JsonKey(fromJson: stringFromJson) String imageUrl,@JsonKey(fromJson: boolFromJson) bool isPreorder
});




}
/// @nodoc
class __$OrderDetailItemCopyWithImpl<$Res>
    implements _$OrderDetailItemCopyWith<$Res> {
  __$OrderDetailItemCopyWithImpl(this._self, this._then);

  final _OrderDetailItem _self;
  final $Res Function(_OrderDetailItem) _then;

/// Create a copy of OrderDetailItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? nameMl = null,Object? name = null,Object? quantity = null,Object? unit = null,Object? price = null,Object? subtotal = null,Object? imageUrl = null,Object? isPreorder = null,}) {
  return _then(_OrderDetailItem(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,nameMl: null == nameMl ? _self.nameMl : nameMl // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,isPreorder: null == isPreorder ? _self.isPreorder : isPreorder // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$OrderDetailResponse {

@JsonKey(fromJson: stringFromJson) String get id;@JsonKey(name: 'order_number') String get orderNumber; String get status;@JsonKey(name: 'order_type') String get orderType;@JsonKey(name: 'created_at') String get date;@JsonKey(fromJson: doubleFromJson) double get subtotal;@JsonKey(fromJson: doubleFromJson) double get discount;@JsonKey(fromJson: doubleFromJson) double get total;@JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) double get deliveryCharge;@JsonKey() String get notes; List<OrderDetailItem> get items;@JsonKey(name: 'order_history') List<OrderDetailItem> get historyItems;
/// Create a copy of OrderDetailResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderDetailResponseCopyWith<OrderDetailResponse> get copyWith => _$OrderDetailResponseCopyWithImpl<OrderDetailResponse>(this as OrderDetailResponse, _$identity);

  /// Serializes this OrderDetailResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDetailResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&(identical(other.status, status) || other.status == status)&&(identical(other.orderType, orderType) || other.orderType == orderType)&&(identical(other.date, date) || other.date == date)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.total, total) || other.total == total)&&(identical(other.deliveryCharge, deliveryCharge) || other.deliveryCharge == deliveryCharge)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.items, items)&&const DeepCollectionEquality().equals(other.historyItems, historyItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,orderNumber,status,orderType,date,subtotal,discount,total,deliveryCharge,notes,const DeepCollectionEquality().hash(items),const DeepCollectionEquality().hash(historyItems));

@override
String toString() {
  return 'OrderDetailResponse(id: $id, orderNumber: $orderNumber, status: $status, orderType: $orderType, date: $date, subtotal: $subtotal, discount: $discount, total: $total, deliveryCharge: $deliveryCharge, notes: $notes, items: $items, historyItems: $historyItems)';
}


}

/// @nodoc
abstract mixin class $OrderDetailResponseCopyWith<$Res>  {
  factory $OrderDetailResponseCopyWith(OrderDetailResponse value, $Res Function(OrderDetailResponse) _then) = _$OrderDetailResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id,@JsonKey(name: 'order_number') String orderNumber, String status,@JsonKey(name: 'order_type') String orderType,@JsonKey(name: 'created_at') String date,@JsonKey(fromJson: doubleFromJson) double subtotal,@JsonKey(fromJson: doubleFromJson) double discount,@JsonKey(fromJson: doubleFromJson) double total,@JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) double deliveryCharge,@JsonKey() String notes, List<OrderDetailItem> items,@JsonKey(name: 'order_history') List<OrderDetailItem> historyItems
});




}
/// @nodoc
class _$OrderDetailResponseCopyWithImpl<$Res>
    implements $OrderDetailResponseCopyWith<$Res> {
  _$OrderDetailResponseCopyWithImpl(this._self, this._then);

  final OrderDetailResponse _self;
  final $Res Function(OrderDetailResponse) _then;

/// Create a copy of OrderDetailResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? orderNumber = null,Object? status = null,Object? orderType = null,Object? date = null,Object? subtotal = null,Object? discount = null,Object? total = null,Object? deliveryCharge = null,Object? notes = null,Object? items = null,Object? historyItems = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,orderNumber: null == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,orderType: null == orderType ? _self.orderType : orderType // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,deliveryCharge: null == deliveryCharge ? _self.deliveryCharge : deliveryCharge // ignore: cast_nullable_to_non_nullable
as double,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<OrderDetailItem>,historyItems: null == historyItems ? _self.historyItems : historyItems // ignore: cast_nullable_to_non_nullable
as List<OrderDetailItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderDetailResponse].
extension OrderDetailResponsePatterns on OrderDetailResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderDetailResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderDetailResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderDetailResponse value)  $default,){
final _that = this;
switch (_that) {
case _OrderDetailResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderDetailResponse value)?  $default,){
final _that = this;
switch (_that) {
case _OrderDetailResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(name: 'order_number')  String orderNumber,  String status, @JsonKey(name: 'order_type')  String orderType, @JsonKey(name: 'created_at')  String date, @JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(fromJson: doubleFromJson)  double discount, @JsonKey(fromJson: doubleFromJson)  double total, @JsonKey(name: 'delivery_charge', fromJson: doubleFromJson)  double deliveryCharge, @JsonKey()  String notes,  List<OrderDetailItem> items, @JsonKey(name: 'order_history')  List<OrderDetailItem> historyItems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderDetailResponse() when $default != null:
return $default(_that.id,_that.orderNumber,_that.status,_that.orderType,_that.date,_that.subtotal,_that.discount,_that.total,_that.deliveryCharge,_that.notes,_that.items,_that.historyItems);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(name: 'order_number')  String orderNumber,  String status, @JsonKey(name: 'order_type')  String orderType, @JsonKey(name: 'created_at')  String date, @JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(fromJson: doubleFromJson)  double discount, @JsonKey(fromJson: doubleFromJson)  double total, @JsonKey(name: 'delivery_charge', fromJson: doubleFromJson)  double deliveryCharge, @JsonKey()  String notes,  List<OrderDetailItem> items, @JsonKey(name: 'order_history')  List<OrderDetailItem> historyItems)  $default,) {final _that = this;
switch (_that) {
case _OrderDetailResponse():
return $default(_that.id,_that.orderNumber,_that.status,_that.orderType,_that.date,_that.subtotal,_that.discount,_that.total,_that.deliveryCharge,_that.notes,_that.items,_that.historyItems);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(name: 'order_number')  String orderNumber,  String status, @JsonKey(name: 'order_type')  String orderType, @JsonKey(name: 'created_at')  String date, @JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(fromJson: doubleFromJson)  double discount, @JsonKey(fromJson: doubleFromJson)  double total, @JsonKey(name: 'delivery_charge', fromJson: doubleFromJson)  double deliveryCharge, @JsonKey()  String notes,  List<OrderDetailItem> items, @JsonKey(name: 'order_history')  List<OrderDetailItem> historyItems)?  $default,) {final _that = this;
switch (_that) {
case _OrderDetailResponse() when $default != null:
return $default(_that.id,_that.orderNumber,_that.status,_that.orderType,_that.date,_that.subtotal,_that.discount,_that.total,_that.deliveryCharge,_that.notes,_that.items,_that.historyItems);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _OrderDetailResponse implements OrderDetailResponse {
  const _OrderDetailResponse({@JsonKey(fromJson: stringFromJson) required this.id, @JsonKey(name: 'order_number') required this.orderNumber, required this.status, @JsonKey(name: 'order_type') this.orderType = '', @JsonKey(name: 'created_at') this.date = '', @JsonKey(fromJson: doubleFromJson) this.subtotal = 0, @JsonKey(fromJson: doubleFromJson) this.discount = 0, @JsonKey(fromJson: doubleFromJson) required this.total, @JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) this.deliveryCharge = 0, @JsonKey() this.notes = '', final  List<OrderDetailItem> items = const [], @JsonKey(name: 'order_history') final  List<OrderDetailItem> historyItems = const []}): _items = items,_historyItems = historyItems;
  factory _OrderDetailResponse.fromJson(Map<String, dynamic> json) => _$OrderDetailResponseFromJson(json);

@override@JsonKey(fromJson: stringFromJson) final  String id;
@override@JsonKey(name: 'order_number') final  String orderNumber;
@override final  String status;
@override@JsonKey(name: 'order_type') final  String orderType;
@override@JsonKey(name: 'created_at') final  String date;
@override@JsonKey(fromJson: doubleFromJson) final  double subtotal;
@override@JsonKey(fromJson: doubleFromJson) final  double discount;
@override@JsonKey(fromJson: doubleFromJson) final  double total;
@override@JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) final  double deliveryCharge;
@override@JsonKey() final  String notes;
 final  List<OrderDetailItem> _items;
@override@JsonKey() List<OrderDetailItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<OrderDetailItem> _historyItems;
@override@JsonKey(name: 'order_history') List<OrderDetailItem> get historyItems {
  if (_historyItems is EqualUnmodifiableListView) return _historyItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_historyItems);
}


/// Create a copy of OrderDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderDetailResponseCopyWith<_OrderDetailResponse> get copyWith => __$OrderDetailResponseCopyWithImpl<_OrderDetailResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderDetailResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderDetailResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&(identical(other.status, status) || other.status == status)&&(identical(other.orderType, orderType) || other.orderType == orderType)&&(identical(other.date, date) || other.date == date)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.total, total) || other.total == total)&&(identical(other.deliveryCharge, deliveryCharge) || other.deliveryCharge == deliveryCharge)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other._items, _items)&&const DeepCollectionEquality().equals(other._historyItems, _historyItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,orderNumber,status,orderType,date,subtotal,discount,total,deliveryCharge,notes,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_historyItems));

@override
String toString() {
  return 'OrderDetailResponse(id: $id, orderNumber: $orderNumber, status: $status, orderType: $orderType, date: $date, subtotal: $subtotal, discount: $discount, total: $total, deliveryCharge: $deliveryCharge, notes: $notes, items: $items, historyItems: $historyItems)';
}


}

/// @nodoc
abstract mixin class _$OrderDetailResponseCopyWith<$Res> implements $OrderDetailResponseCopyWith<$Res> {
  factory _$OrderDetailResponseCopyWith(_OrderDetailResponse value, $Res Function(_OrderDetailResponse) _then) = __$OrderDetailResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id,@JsonKey(name: 'order_number') String orderNumber, String status,@JsonKey(name: 'order_type') String orderType,@JsonKey(name: 'created_at') String date,@JsonKey(fromJson: doubleFromJson) double subtotal,@JsonKey(fromJson: doubleFromJson) double discount,@JsonKey(fromJson: doubleFromJson) double total,@JsonKey(name: 'delivery_charge', fromJson: doubleFromJson) double deliveryCharge,@JsonKey() String notes, List<OrderDetailItem> items,@JsonKey(name: 'order_history') List<OrderDetailItem> historyItems
});




}
/// @nodoc
class __$OrderDetailResponseCopyWithImpl<$Res>
    implements _$OrderDetailResponseCopyWith<$Res> {
  __$OrderDetailResponseCopyWithImpl(this._self, this._then);

  final _OrderDetailResponse _self;
  final $Res Function(_OrderDetailResponse) _then;

/// Create a copy of OrderDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? orderNumber = null,Object? status = null,Object? orderType = null,Object? date = null,Object? subtotal = null,Object? discount = null,Object? total = null,Object? deliveryCharge = null,Object? notes = null,Object? items = null,Object? historyItems = null,}) {
  return _then(_OrderDetailResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,orderNumber: null == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,orderType: null == orderType ? _self.orderType : orderType // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,deliveryCharge: null == deliveryCharge ? _self.deliveryCharge : deliveryCharge // ignore: cast_nullable_to_non_nullable
as double,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<OrderDetailItem>,historyItems: null == historyItems ? _self._historyItems : historyItems // ignore: cast_nullable_to_non_nullable
as List<OrderDetailItem>,
  ));
}


}

// dart format on
