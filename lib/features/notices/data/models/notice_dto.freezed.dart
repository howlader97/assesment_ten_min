
part of 'notice_dto.dart';


T _$identity<T>(T value) => value;


mixin _$NoticeDto {

 String get id; String get category;@JsonKey(name: 'title_en') String get titleEn;@JsonKey(name: 'title_bn') String get titleBn;@JsonKey(name: 'body_en') String get bodyEn;@JsonKey(name: 'body_bn') String get bodyBn;@JsonKey(name: 'published_at') String get publishedAt;@JsonKey(name: 'is_read') bool get isRead;@JsonKey(name: 'attachment_url') String? get attachmentUrl;@JsonKey(name: 'attachment_label_en') String? get attachmentLabelEn;@JsonKey(name: 'attachment_label_bn') String? get attachmentLabelBn;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeDtoCopyWith<NoticeDto> get copyWith => _$NoticeDtoCopyWithImpl<NoticeDto>(this as NoticeDto, _$identity);


  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeDto&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.titleEn, titleEn) || other.titleEn == titleEn)&&(identical(other.titleBn, titleBn) || other.titleBn == titleBn)&&(identical(other.bodyEn, bodyEn) || other.bodyEn == bodyEn)&&(identical(other.bodyBn, bodyBn) || other.bodyBn == bodyBn)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.attachmentUrl, attachmentUrl) || other.attachmentUrl == attachmentUrl)&&(identical(other.attachmentLabelEn, attachmentLabelEn) || other.attachmentLabelEn == attachmentLabelEn)&&(identical(other.attachmentLabelBn, attachmentLabelBn) || other.attachmentLabelBn == attachmentLabelBn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,category,titleEn,titleBn,bodyEn,bodyBn,publishedAt,isRead,attachmentUrl,attachmentLabelEn,attachmentLabelBn);

@override
String toString() {
  return 'NoticeDto(id: $id, category: $category, titleEn: $titleEn, titleBn: $titleBn, bodyEn: $bodyEn, bodyBn: $bodyBn, publishedAt: $publishedAt, isRead: $isRead, attachmentUrl: $attachmentUrl, attachmentLabelEn: $attachmentLabelEn, attachmentLabelBn: $attachmentLabelBn)';
}


}


abstract mixin class $NoticeDtoCopyWith<$Res>  {
  factory $NoticeDtoCopyWith(NoticeDto value, $Res Function(NoticeDto) then) = _$NoticeDtoCopyWithImpl;
@useResult
$Res call({
 String id, String category,String titleEn,String titleBn,String bodyEn,String bodyBn,String publishedAt,bool isRead,String? attachmentUrl,String? attachmentLabelEn,String? attachmentLabelBn
});




}

class _$NoticeDtoCopyWithImpl<$Res>
    implements $NoticeDtoCopyWith<$Res> {
  _$NoticeDtoCopyWithImpl(this._self, this._then);

  final NoticeDto _self;
  final $Res Function(NoticeDto) _then;


@pragma('vm:prefer-inline') @override $Res call({Object? id,Object? category,Object? titleEn,Object? titleBn,Object? bodyEn,Object? bodyBn,Object? publishedAt,Object? isRead,Object? attachmentUrl = freezed,Object? attachmentLabelEn = freezed,Object? attachmentLabelBn = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,titleEn: null == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String,titleBn: null == titleBn ? _self.titleBn : titleBn // ignore: cast_nullable_to_non_nullable
as String,bodyEn: null == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String,bodyBn: null == bodyBn ? _self.bodyBn : bodyBn // ignore: cast_nullable_to_non_nullable
as String,publishedAt: null == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,attachmentUrl: freezed == attachmentUrl ? _self.attachmentUrl : attachmentUrl // ignore: cast_nullable_to_non_nullable
as String?,attachmentLabelEn: freezed == attachmentLabelEn ? _self.attachmentLabelEn : attachmentLabelEn // ignore: cast_nullable_to_non_nullable
as String?,attachmentLabelBn: freezed == attachmentLabelBn ? _self.attachmentLabelBn : attachmentLabelBn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



extension NoticeDtoPatterns on NoticeDto {


@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeDto value)?  $default,{required TResult Function() orElse,}){
final that = this;
switch (that) {
case _NoticeDto() when $default != null:
return $default(that);case _:
  return orElse();

}
}


@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeDto value)  $default,){
final that = this;
switch (that) {
case _NoticeDto():
return $default(that);case _:
  throw StateError('Unexpected subclass');

}
}


@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeDto value)?  $default,){
final that = this;
switch (that) {
case _NoticeDto() when $default != null:
return $default(that);case _:
  return null;

}
}


@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String category, String titleEn, String titleBn, String bodyEn, String bodyBn, String publishedAt, bool isRead, String? attachmentUrl, String? attachmentLabelEn, String? attachmentLabelBn)?  $default,{required TResult Function() orElse,}) {final that = this;
switch (that) {
case _NoticeDto() when $default != null:
return $default(that.id,that.category,that.titleEn,that.titleBn,that.bodyEn,that.bodyBn,that.publishedAt,that.isRead,that.attachmentUrl,that.attachmentLabelEn,that.attachmentLabelBn);case _:
  return orElse();

}
}


@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String category, String titleEn, String titleBn, String bodyEn, String bodyBn, String publishedAt, bool isRead, String? attachmentUrl, String? attachmentLabelEn, String? attachmentLabelBn)  $default,) {final that = this;
switch (that) {
case _NoticeDto():
return $default(that.id,that.category,that.titleEn,that.titleBn,that.bodyEn,that.bodyBn,that.publishedAt,that.isRead,that.attachmentUrl,that.attachmentLabelEn,that.attachmentLabelBn);case _:
  throw StateError('Unexpected subclass');

}
}


@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String category, String titleEn, String titleBn, String bodyEn, String bodyBn, String publishedAt, bool isRead, String? attachmentUrl, String? attachmentLabelEn, String? attachmentLabelBn)?  $default,) {final that = this;
switch (that) {
case _NoticeDto() when $default != null:
return $default(that.id,that.category,that.titleEn,that.titleBn,that.bodyEn,that.bodyBn,that.publishedAt,that.isRead,that.attachmentUrl,that.attachmentLabelEn,that.attachmentLabelBn);case _:
  return null;

}
}

}


@JsonSerializable()

class _NoticeDto extends NoticeDto {
  const _NoticeDto({required this.id, required this.category, required this.titleEn, required this.titleBn, required this.bodyEn, required this.bodyBn, required this.publishedAt, required this.isRead, this.attachmentUrl, this.attachmentLabelEn, this.attachmentLabelBn}): super._();

@override final  String id;
@override final  String category;
@override@JsonKey(name: 'title_en') final  String titleEn;
@override@JsonKey(name: 'title_bn') final  String titleBn;
@override@JsonKey(name: 'body_en') final  String bodyEn;
@override@JsonKey(name: 'body_bn') final  String bodyBn;
@override@JsonKey(name: 'published_at') final  String publishedAt;
@override@JsonKey(name: 'is_read') final  bool isRead;
@override@JsonKey(name: 'attachment_url') final  String? attachmentUrl;
@override@JsonKey(name: 'attachment_label_en') final  String? attachmentLabelEn;
@override@JsonKey(name: 'attachment_label_bn') final  String? attachmentLabelBn;


@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeDtoCopyWith<_NoticeDto> get copyWith => __$NoticeDtoCopyWithImpl<_NoticeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoticeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeDto&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.titleEn, titleEn) || other.titleEn == titleEn)&&(identical(other.titleBn, titleBn) || other.titleBn == titleBn)&&(identical(other.bodyEn, bodyEn) || other.bodyEn == bodyEn)&&(identical(other.bodyBn, bodyBn) || other.bodyBn == bodyBn)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.attachmentUrl, attachmentUrl) || other.attachmentUrl == attachmentUrl)&&(identical(other.attachmentLabelEn, attachmentLabelEn) || other.attachmentLabelEn == attachmentLabelEn)&&(identical(other.attachmentLabelBn, attachmentLabelBn) || other.attachmentLabelBn == attachmentLabelBn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,category,titleEn,titleBn,bodyEn,bodyBn,publishedAt,isRead,attachmentUrl,attachmentLabelEn,attachmentLabelBn);

@override
String toString() {
  return 'NoticeDto(id: $id, category: $category, titleEn: $titleEn, titleBn: $titleBn, bodyEn: $bodyEn, bodyBn: $bodyBn, publishedAt: $publishedAt, isRead: $isRead, attachmentUrl: $attachmentUrl, attachmentLabelEn: $attachmentLabelEn, attachmentLabelBn: $attachmentLabelBn)';
}


}


abstract mixin class _$NoticeDtoCopyWith<$Res> implements $NoticeDtoCopyWith<$Res> {
  factory _$NoticeDtoCopyWith(_NoticeDto value, $Res Function(_NoticeDto) then) = __$NoticeDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String category,String titleEn,String titleBn,String bodyEn,String bodyBn,String publishedAt,bool isRead,String? attachmentUrl,attachmentLabelEn,String? attachmentLabelBn
});




}

class __$NoticeDtoCopyWithImpl<$Res>
    implements _$NoticeDtoCopyWith<$Res> {
  __$NoticeDtoCopyWithImpl(this._self, this._then);

  final _NoticeDto _self;
  final $Res Function(_NoticeDto) _then;


@override @pragma('vm:prefer-inline') $Res call({Object? id,Object? category,Object? titleEn,Object? titleBn,Object? bodyEn,Object? bodyBn,Object? publishedAt,Object? isRead,Object? attachmentUrl = freezed,Object? attachmentLabelEn = freezed,Object? attachmentLabelBn = freezed,}) {
  return _then(_NoticeDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,titleEn: null == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String,titleBn: null == titleBn ? _self.titleBn : titleBn // ignore: cast_nullable_to_non_nullable
as String,bodyEn: null == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String,bodyBn: null == bodyBn ? _self.bodyBn : bodyBn // ignore: cast_nullable_to_non_nullable
as String,publishedAt: null == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,attachmentUrl: freezed == attachmentUrl ? _self.attachmentUrl : attachmentUrl // ignore: cast_nullable_to_non_nullable
as String?,attachmentLabelEn: freezed == attachmentLabelEn ? _self.attachmentLabelEn : attachmentLabelEn // ignore: cast_nullable_to_non_nullable
as String?,attachmentLabelBn: freezed == attachmentLabelBn ? _self.attachmentLabelBn : attachmentLabelBn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


mixin _$NoticesResponseDto {

@JsonKey(name: 'server_time') String get serverTime; List<NoticeDto> get notices;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesResponseDtoCopyWith<NoticesResponseDto> get copyWith => _$NoticesResponseDtoCopyWithImpl<NoticesResponseDto>(this as NoticesResponseDto, _$identity);


  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesResponseDto&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&const DeepCollectionEquality().equals(other.notices, notices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,serverTime,const DeepCollectionEquality().hash(notices));

@override
String toString() {
  return 'NoticesResponseDto(serverTime: $serverTime, notices: $notices)';
}


}


abstract mixin class $NoticesResponseDtoCopyWith<$Res>  {
  factory $NoticesResponseDtoCopyWith(NoticesResponseDto value, $Res Function(NoticesResponseDto) then) = _$NoticesResponseDtoCopyWithImpl;
@useResult
$Res call({
String serverTime, List<NoticeDto> notices
});




}

class _$NoticesResponseDtoCopyWithImpl<$Res>
    implements $NoticesResponseDtoCopyWith<$Res> {
  _$NoticesResponseDtoCopyWithImpl(this._self, this._then);

  final NoticesResponseDto _self;
  final $Res Function(NoticesResponseDto) _then;


@pragma('vm:prefer-inline') @override $Res call({Object? serverTime,Object? notices,}) {
  return _then(_self.copyWith(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String,notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeDto>,
  ));
}

}



extension NoticesResponseDtoPatterns on NoticesResponseDto {


@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesResponseDto value)?  $default,{required TResult Function() orElse,}){
final that = this;
switch (that) {
case _NoticesResponseDto() when $default != null:
return $default(that);case _:
  return orElse();

}
}


@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesResponseDto value)  $default,){
final that = this;
switch (that) {
case _NoticesResponseDto():
return $default(that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesResponseDto value)?  $default,){
final that = this;
switch (that) {
case _NoticesResponseDto() when $default != null:
return $default(that);case _:
  return null;

}
}


@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(String serverTime,  List<NoticeDto> notices)?  $default,{required TResult Function() orElse,}) {final that = this;
switch (that) {
case _NoticesResponseDto() when $default != null:
return $default(that.serverTime,that.notices);case _:
  return orElse();

}
}


@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(String serverTime,  List<NoticeDto> notices)  $default,) {final that = this;
switch (that) {
case _NoticesResponseDto():
return $default(that.serverTime,that.notices);case _:
  throw StateError('Unexpected subclass');

}
}


@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(String serverTime,  List<NoticeDto> notices)?  $default,) {final that = this;
switch (that) {
case _NoticesResponseDto() when $default != null:
return $default(that.serverTime,that.notices);case _:
  return null;

}
}

}


@JsonSerializable()

class _NoticesResponseDto implements NoticesResponseDto {
  const _NoticesResponseDto({required this.serverTime, required final  List<NoticeDto> notices}): _notices = notices;

@override@JsonKey(name: 'server_time') final  String serverTime;
 final  List<NoticeDto> _notices;
@override List<NoticeDto> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;

  return EqualUnmodifiableListView(_notices);
}



@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesResponseDtoCopyWith<_NoticesResponseDto> get copyWith => __$NoticesResponseDtoCopyWithImpl<_NoticesResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoticesResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesResponseDto&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&const DeepCollectionEquality().equals(other._notices, _notices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,serverTime,const DeepCollectionEquality().hash(_notices));

@override
String toString() {
  return 'NoticesResponseDto(serverTime: $serverTime, notices: $notices)';
}


}


abstract mixin class _$NoticesResponseDtoCopyWith<$Res> implements $NoticesResponseDtoCopyWith<$Res> {
  factory _$NoticesResponseDtoCopyWith(_NoticesResponseDto value, $Res Function(_NoticesResponseDto) then) = __$NoticesResponseDtoCopyWithImpl;
@override @useResult
$Res call({
String serverTime, List<NoticeDto> notices
});




}

class __$NoticesResponseDtoCopyWithImpl<$Res>
    implements _$NoticesResponseDtoCopyWith<$Res> {
  __$NoticesResponseDtoCopyWithImpl(this._self, this._then);

  final _NoticesResponseDto _self;
  final $Res Function(_NoticesResponseDto) _then;


@override @pragma('vm:prefer-inline') $Res call({Object? serverTime,Object? notices,}) {
  return _then(_NoticesResponseDto(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String,notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeDto>,
  ));
}


}


