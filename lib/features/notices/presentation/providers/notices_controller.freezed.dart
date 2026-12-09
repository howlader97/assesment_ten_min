// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeFeedback {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFeedback);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoticeFeedback()';
}


}

/// @nodoc
class $NoticeFeedbackCopyWith<$Res>  {
$NoticeFeedbackCopyWith(NoticeFeedback _, $Res Function(NoticeFeedback) __);
}


/// Adds pattern-matching-related methods to [NoticeFeedback].
extension NoticeFeedbackPatterns on NoticeFeedback {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _MarkReadFailed value)?  markReadFailed,TResult Function( _MarkUnreadFailed value)?  markUnreadFailed,TResult Function( _MarkAllFailed value)?  markAllFailed,TResult Function( _MarkedAllSuccess value)?  markedAllSuccess,TResult Function( _SwipeToggled value)?  swipeToggled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkReadFailed() when markReadFailed != null:
return markReadFailed(_that);case _MarkUnreadFailed() when markUnreadFailed != null:
return markUnreadFailed(_that);case _MarkAllFailed() when markAllFailed != null:
return markAllFailed(_that);case _MarkedAllSuccess() when markedAllSuccess != null:
return markedAllSuccess(_that);case _SwipeToggled() when swipeToggled != null:
return swipeToggled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _MarkReadFailed value)  markReadFailed,required TResult Function( _MarkUnreadFailed value)  markUnreadFailed,required TResult Function( _MarkAllFailed value)  markAllFailed,required TResult Function( _MarkedAllSuccess value)  markedAllSuccess,required TResult Function( _SwipeToggled value)  swipeToggled,}){
final _that = this;
switch (_that) {
case _MarkReadFailed():
return markReadFailed(_that);case _MarkUnreadFailed():
return markUnreadFailed(_that);case _MarkAllFailed():
return markAllFailed(_that);case _MarkedAllSuccess():
return markedAllSuccess(_that);case _SwipeToggled():
return swipeToggled(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _MarkReadFailed value)?  markReadFailed,TResult? Function( _MarkUnreadFailed value)?  markUnreadFailed,TResult? Function( _MarkAllFailed value)?  markAllFailed,TResult? Function( _MarkedAllSuccess value)?  markedAllSuccess,TResult? Function( _SwipeToggled value)?  swipeToggled,}){
final _that = this;
switch (_that) {
case _MarkReadFailed() when markReadFailed != null:
return markReadFailed(_that);case _MarkUnreadFailed() when markUnreadFailed != null:
return markUnreadFailed(_that);case _MarkAllFailed() when markAllFailed != null:
return markAllFailed(_that);case _MarkedAllSuccess() when markedAllSuccess != null:
return markedAllSuccess(_that);case _SwipeToggled() when swipeToggled != null:
return swipeToggled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String noticeId)?  markReadFailed,TResult Function( String noticeId)?  markUnreadFailed,TResult Function()?  markAllFailed,TResult Function()?  markedAllSuccess,TResult Function( String noticeId,  bool newIsRead)?  swipeToggled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkReadFailed() when markReadFailed != null:
return markReadFailed(_that.noticeId);case _MarkUnreadFailed() when markUnreadFailed != null:
return markUnreadFailed(_that.noticeId);case _MarkAllFailed() when markAllFailed != null:
return markAllFailed();case _MarkedAllSuccess() when markedAllSuccess != null:
return markedAllSuccess();case _SwipeToggled() when swipeToggled != null:
return swipeToggled(_that.noticeId,_that.newIsRead);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String noticeId)  markReadFailed,required TResult Function( String noticeId)  markUnreadFailed,required TResult Function()  markAllFailed,required TResult Function()  markedAllSuccess,required TResult Function( String noticeId,  bool newIsRead)  swipeToggled,}) {final _that = this;
switch (_that) {
case _MarkReadFailed():
return markReadFailed(_that.noticeId);case _MarkUnreadFailed():
return markUnreadFailed(_that.noticeId);case _MarkAllFailed():
return markAllFailed();case _MarkedAllSuccess():
return markedAllSuccess();case _SwipeToggled():
return swipeToggled(_that.noticeId,_that.newIsRead);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String noticeId)?  markReadFailed,TResult? Function( String noticeId)?  markUnreadFailed,TResult? Function()?  markAllFailed,TResult? Function()?  markedAllSuccess,TResult? Function( String noticeId,  bool newIsRead)?  swipeToggled,}) {final _that = this;
switch (_that) {
case _MarkReadFailed() when markReadFailed != null:
return markReadFailed(_that.noticeId);case _MarkUnreadFailed() when markUnreadFailed != null:
return markUnreadFailed(_that.noticeId);case _MarkAllFailed() when markAllFailed != null:
return markAllFailed();case _MarkedAllSuccess() when markedAllSuccess != null:
return markedAllSuccess();case _SwipeToggled() when swipeToggled != null:
return swipeToggled(_that.noticeId,_that.newIsRead);case _:
  return null;

}
}

}

/// @nodoc


class _MarkReadFailed implements NoticeFeedback {
  const _MarkReadFailed({required this.noticeId});
  

 final  String noticeId;

/// Create a copy of NoticeFeedback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkReadFailedCopyWith<_MarkReadFailed> get copyWith => __$MarkReadFailedCopyWithImpl<_MarkReadFailed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkReadFailed&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode => Object.hash(runtimeType,noticeId);

@override
String toString() {
  return 'NoticeFeedback.markReadFailed(noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class _$MarkReadFailedCopyWith<$Res> implements $NoticeFeedbackCopyWith<$Res> {
  factory _$MarkReadFailedCopyWith(_MarkReadFailed value, $Res Function(_MarkReadFailed) _then) = __$MarkReadFailedCopyWithImpl;
@useResult
$Res call({
 String noticeId
});




}
/// @nodoc
class __$MarkReadFailedCopyWithImpl<$Res>
    implements _$MarkReadFailedCopyWith<$Res> {
  __$MarkReadFailedCopyWithImpl(this._self, this._then);

  final _MarkReadFailed _self;
  final $Res Function(_MarkReadFailed) _then;

/// Create a copy of NoticeFeedback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noticeId = null,}) {
  return _then(_MarkReadFailed(
noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _MarkUnreadFailed implements NoticeFeedback {
  const _MarkUnreadFailed({required this.noticeId});
  

 final  String noticeId;

/// Create a copy of NoticeFeedback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkUnreadFailedCopyWith<_MarkUnreadFailed> get copyWith => __$MarkUnreadFailedCopyWithImpl<_MarkUnreadFailed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkUnreadFailed&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode => Object.hash(runtimeType,noticeId);

@override
String toString() {
  return 'NoticeFeedback.markUnreadFailed(noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class _$MarkUnreadFailedCopyWith<$Res> implements $NoticeFeedbackCopyWith<$Res> {
  factory _$MarkUnreadFailedCopyWith(_MarkUnreadFailed value, $Res Function(_MarkUnreadFailed) _then) = __$MarkUnreadFailedCopyWithImpl;
@useResult
$Res call({
 String noticeId
});




}
/// @nodoc
class __$MarkUnreadFailedCopyWithImpl<$Res>
    implements _$MarkUnreadFailedCopyWith<$Res> {
  __$MarkUnreadFailedCopyWithImpl(this._self, this._then);

  final _MarkUnreadFailed _self;
  final $Res Function(_MarkUnreadFailed) _then;

/// Create a copy of NoticeFeedback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noticeId = null,}) {
  return _then(_MarkUnreadFailed(
noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _MarkAllFailed implements NoticeFeedback {
  const _MarkAllFailed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkAllFailed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoticeFeedback.markAllFailed()';
}


}




/// @nodoc


class _MarkedAllSuccess implements NoticeFeedback {
  const _MarkedAllSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkedAllSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoticeFeedback.markedAllSuccess()';
}


}




/// @nodoc


class _SwipeToggled implements NoticeFeedback {
  const _SwipeToggled({required this.noticeId, required this.newIsRead});
  

 final  String noticeId;
 final  bool newIsRead;

/// Create a copy of NoticeFeedback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SwipeToggledCopyWith<_SwipeToggled> get copyWith => __$SwipeToggledCopyWithImpl<_SwipeToggled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SwipeToggled&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.newIsRead, newIsRead) || other.newIsRead == newIsRead));
}


@override
int get hashCode => Object.hash(runtimeType,noticeId,newIsRead);

@override
String toString() {
  return 'NoticeFeedback.swipeToggled(noticeId: $noticeId, newIsRead: $newIsRead)';
}


}

/// @nodoc
abstract mixin class _$SwipeToggledCopyWith<$Res> implements $NoticeFeedbackCopyWith<$Res> {
  factory _$SwipeToggledCopyWith(_SwipeToggled value, $Res Function(_SwipeToggled) _then) = __$SwipeToggledCopyWithImpl;
@useResult
$Res call({
 String noticeId, bool newIsRead
});




}
/// @nodoc
class __$SwipeToggledCopyWithImpl<$Res>
    implements _$SwipeToggledCopyWith<$Res> {
  __$SwipeToggledCopyWithImpl(this._self, this._then);

  final _SwipeToggled _self;
  final $Res Function(_SwipeToggled) _then;

/// Create a copy of NoticeFeedback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noticeId = null,Object? newIsRead = null,}) {
  return _then(_SwipeToggled(
noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,newIsRead: null == newIsRead ? _self.newIsRead : newIsRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$NoticesState {

 List<Notice> get notices; NoticeFilter get selectedFilter; Set<String> get expandedIds; Set<String> get pendingIds; bool get isMarkingAll; NoticeFeedback? get feedback;
/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesStateCopyWith<NoticesState> get copyWith => _$NoticesStateCopyWithImpl<NoticesState>(this as NoticesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesState&&const DeepCollectionEquality().equals(other.notices, notices)&&(identical(other.selectedFilter, selectedFilter) || other.selectedFilter == selectedFilter)&&const DeepCollectionEquality().equals(other.expandedIds, expandedIds)&&const DeepCollectionEquality().equals(other.pendingIds, pendingIds)&&(identical(other.isMarkingAll, isMarkingAll) || other.isMarkingAll == isMarkingAll)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(notices),selectedFilter,const DeepCollectionEquality().hash(expandedIds),const DeepCollectionEquality().hash(pendingIds),isMarkingAll,feedback);

@override
String toString() {
  return 'NoticesState(notices: $notices, selectedFilter: $selectedFilter, expandedIds: $expandedIds, pendingIds: $pendingIds, isMarkingAll: $isMarkingAll, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class $NoticesStateCopyWith<$Res>  {
  factory $NoticesStateCopyWith(NoticesState value, $Res Function(NoticesState) _then) = _$NoticesStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, NoticeFilter selectedFilter, Set<String> expandedIds, Set<String> pendingIds, bool isMarkingAll, NoticeFeedback? feedback
});


$NoticeFeedbackCopyWith<$Res>? get feedback;

}
/// @nodoc
class _$NoticesStateCopyWithImpl<$Res>
    implements $NoticesStateCopyWith<$Res> {
  _$NoticesStateCopyWithImpl(this._self, this._then);

  final NoticesState _self;
  final $Res Function(NoticesState) _then;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? selectedFilter = null,Object? expandedIds = null,Object? pendingIds = null,Object? isMarkingAll = null,Object? feedback = freezed,}) {
  return _then(_self.copyWith(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,selectedFilter: null == selectedFilter ? _self.selectedFilter : selectedFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedIds: null == expandedIds ? _self.expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,pendingIds: null == pendingIds ? _self.pendingIds : pendingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAll: null == isMarkingAll ? _self.isMarkingAll : isMarkingAll // ignore: cast_nullable_to_non_nullable
as bool,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as NoticeFeedback?,
  ));
}
/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $NoticeFeedbackCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticesState].
extension NoticesStatePatterns on NoticesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter selectedFilter,  Set<String> expandedIds,  Set<String> pendingIds,  bool isMarkingAll,  NoticeFeedback? feedback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.notices,_that.selectedFilter,_that.expandedIds,_that.pendingIds,_that.isMarkingAll,_that.feedback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter selectedFilter,  Set<String> expandedIds,  Set<String> pendingIds,  bool isMarkingAll,  NoticeFeedback? feedback)  $default,) {final _that = this;
switch (_that) {
case _NoticesState():
return $default(_that.notices,_that.selectedFilter,_that.expandedIds,_that.pendingIds,_that.isMarkingAll,_that.feedback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  NoticeFilter selectedFilter,  Set<String> expandedIds,  Set<String> pendingIds,  bool isMarkingAll,  NoticeFeedback? feedback)?  $default,) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.notices,_that.selectedFilter,_that.expandedIds,_that.pendingIds,_that.isMarkingAll,_that.feedback);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesState extends NoticesState {
  const _NoticesState({required final  List<Notice> notices, this.selectedFilter = NoticeFilter.all, final  Set<String> expandedIds = const <String>{}, final  Set<String> pendingIds = const <String>{}, this.isMarkingAll = false, this.feedback}): _notices = notices,_expandedIds = expandedIds,_pendingIds = pendingIds,super._();
  

 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  NoticeFilter selectedFilter;
 final  Set<String> _expandedIds;
@override@JsonKey() Set<String> get expandedIds {
  if (_expandedIds is EqualUnmodifiableSetView) return _expandedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_expandedIds);
}

 final  Set<String> _pendingIds;
@override@JsonKey() Set<String> get pendingIds {
  if (_pendingIds is EqualUnmodifiableSetView) return _pendingIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingIds);
}

@override@JsonKey() final  bool isMarkingAll;
@override final  NoticeFeedback? feedback;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesStateCopyWith<_NoticesState> get copyWith => __$NoticesStateCopyWithImpl<_NoticesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesState&&const DeepCollectionEquality().equals(other._notices, _notices)&&(identical(other.selectedFilter, selectedFilter) || other.selectedFilter == selectedFilter)&&const DeepCollectionEquality().equals(other._expandedIds, _expandedIds)&&const DeepCollectionEquality().equals(other._pendingIds, _pendingIds)&&(identical(other.isMarkingAll, isMarkingAll) || other.isMarkingAll == isMarkingAll)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),selectedFilter,const DeepCollectionEquality().hash(_expandedIds),const DeepCollectionEquality().hash(_pendingIds),isMarkingAll,feedback);

@override
String toString() {
  return 'NoticesState(notices: $notices, selectedFilter: $selectedFilter, expandedIds: $expandedIds, pendingIds: $pendingIds, isMarkingAll: $isMarkingAll, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class _$NoticesStateCopyWith<$Res> implements $NoticesStateCopyWith<$Res> {
  factory _$NoticesStateCopyWith(_NoticesState value, $Res Function(_NoticesState) _then) = __$NoticesStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, NoticeFilter selectedFilter, Set<String> expandedIds, Set<String> pendingIds, bool isMarkingAll, NoticeFeedback? feedback
});


@override $NoticeFeedbackCopyWith<$Res>? get feedback;

}
/// @nodoc
class __$NoticesStateCopyWithImpl<$Res>
    implements _$NoticesStateCopyWith<$Res> {
  __$NoticesStateCopyWithImpl(this._self, this._then);

  final _NoticesState _self;
  final $Res Function(_NoticesState) _then;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? selectedFilter = null,Object? expandedIds = null,Object? pendingIds = null,Object? isMarkingAll = null,Object? feedback = freezed,}) {
  return _then(_NoticesState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,selectedFilter: null == selectedFilter ? _self.selectedFilter : selectedFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedIds: null == expandedIds ? _self._expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,pendingIds: null == pendingIds ? _self._pendingIds : pendingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAll: null == isMarkingAll ? _self.isMarkingAll : isMarkingAll // ignore: cast_nullable_to_non_nullable
as bool,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as NoticeFeedback?,
  ));
}

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $NoticeFeedbackCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}

// dart format on
