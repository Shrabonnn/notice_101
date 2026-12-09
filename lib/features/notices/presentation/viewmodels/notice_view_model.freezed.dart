// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeState implements DiagnosticableTreeMixin {

 bool get loading; String? get errorMessage; List<Notice> get noticeList; NoticeFilter get filter; String? get expandedId;
/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeStateCopyWith<NoticeState> get copyWith => _$NoticeStateCopyWithImpl<NoticeState>(this as NoticeState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'NoticeState'))
    ..add(DiagnosticsProperty('loading', loading))..add(DiagnosticsProperty('errorMessage', errorMessage))..add(DiagnosticsProperty('noticeList', noticeList))..add(DiagnosticsProperty('filter', filter))..add(DiagnosticsProperty('expandedId', expandedId));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other.noticeList, noticeList)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.expandedId, expandedId) || other.expandedId == expandedId));
}


@override
int get hashCode => Object.hash(runtimeType,loading,errorMessage,const DeepCollectionEquality().hash(noticeList),filter,expandedId);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'NoticeState(loading: $loading, errorMessage: $errorMessage, noticeList: $noticeList, filter: $filter, expandedId: $expandedId)';
}


}

/// @nodoc
abstract mixin class $NoticeStateCopyWith<$Res>  {
  factory $NoticeStateCopyWith(NoticeState value, $Res Function(NoticeState) _then) = _$NoticeStateCopyWithImpl;
@useResult
$Res call({
 bool loading, String? errorMessage, List<Notice> noticeList, NoticeFilter filter, String? expandedId
});




}
/// @nodoc
class _$NoticeStateCopyWithImpl<$Res>
    implements $NoticeStateCopyWith<$Res> {
  _$NoticeStateCopyWithImpl(this._self, this._then);

  final NoticeState _self;
  final $Res Function(NoticeState) _then;

/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? errorMessage = freezed,Object? noticeList = null,Object? filter = null,Object? expandedId = freezed,}) {
  return _then(NoticeState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,noticeList: null == noticeList ? _self.noticeList : noticeList // ignore: cast_nullable_to_non_nullable
as List<Notice>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedId: freezed == expandedId ? _self.expandedId : expandedId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeState].
extension NoticeStatePatterns on NoticeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeState value)  $default,){
final _that = this;
switch (_that) {
case _NoticeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  String? errorMessage,  List<Notice> noticeList,  NoticeFilter filter,  String? expandedId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeState() when $default != null:
return $default(_that.loading,_that.errorMessage,_that.noticeList,_that.filter,_that.expandedId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  String? errorMessage,  List<Notice> noticeList,  NoticeFilter filter,  String? expandedId)  $default,) {final _that = this;
switch (_that) {
case _NoticeState():
return $default(_that.loading,_that.errorMessage,_that.noticeList,_that.filter,_that.expandedId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  String? errorMessage,  List<Notice> noticeList,  NoticeFilter filter,  String? expandedId)?  $default,) {final _that = this;
switch (_that) {
case _NoticeState() when $default != null:
return $default(_that.loading,_that.errorMessage,_that.noticeList,_that.filter,_that.expandedId);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeState extends NoticeState with DiagnosticableTreeMixin {
  const _NoticeState({this.loading = true, this.errorMessage,  List<Notice> noticeList = const [], this.filter = NoticeFilter.all, this.expandedId}): _noticeList = noticeList,super._();
  

@override@JsonKey() final  bool loading;
@override final  String? errorMessage;
 final  List<Notice> _noticeList;
@override@JsonKey() List<Notice> get noticeList {
  if (_noticeList is EqualUnmodifiableListView) return _noticeList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_noticeList);
}

@override@JsonKey() final  NoticeFilter filter;
@override final  String? expandedId;

/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeStateCopyWith<_NoticeState> get copyWith => __$NoticeStateCopyWithImpl<_NoticeState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'NoticeState'))
    ..add(DiagnosticsProperty('loading', loading))..add(DiagnosticsProperty('errorMessage', errorMessage))..add(DiagnosticsProperty('noticeList', noticeList))..add(DiagnosticsProperty('filter', filter))..add(DiagnosticsProperty('expandedId', expandedId));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other._noticeList, _noticeList)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.expandedId, expandedId) || other.expandedId == expandedId));
}


@override
int get hashCode => Object.hash(runtimeType,loading,errorMessage,const DeepCollectionEquality().hash(_noticeList),filter,expandedId);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'NoticeState(loading: $loading, errorMessage: $errorMessage, noticeList: $noticeList, filter: $filter, expandedId: $expandedId)';
}


}

/// @nodoc
abstract mixin class _$NoticeStateCopyWith<$Res> implements $NoticeStateCopyWith<$Res> {
  factory _$NoticeStateCopyWith(_NoticeState value, $Res Function(_NoticeState) _then) = __$NoticeStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, String? errorMessage, List<Notice> noticeList, NoticeFilter filter, String? expandedId
});




}
/// @nodoc
class __$NoticeStateCopyWithImpl<$Res>
    implements _$NoticeStateCopyWith<$Res> {
  __$NoticeStateCopyWithImpl(this._self, this._then);

  final _NoticeState _self;
  final $Res Function(_NoticeState) _then;

/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? errorMessage = freezed,Object? noticeList = null,Object? filter = null,Object? expandedId = freezed,}) {
  return _then(_NoticeState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,noticeList: null == noticeList ? _self._noticeList : noticeList // ignore: cast_nullable_to_non_nullable
as List<Notice>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedId: freezed == expandedId ? _self.expandedId : expandedId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
