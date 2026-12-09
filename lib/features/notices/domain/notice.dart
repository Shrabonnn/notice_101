import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';
part 'notice.g.dart';

enum NoticeCategory {
  @JsonValue('exams')
  exams,
  @JsonValue('classes')
  classes,
  @JsonValue('general')
  general,
}

// freezed gives copyWith / == / toString, json_serializable gives fromJson.
@freezed
abstract class Notice with _$Notice {
  const factory Notice({
    required String id,
    required NoticeCategory category,
    @JsonKey(name: 'title_en') required String titleEn,
    @JsonKey(name: 'title_bn') required String titleBn,
    @JsonKey(name: 'body_en') required String bodyEn,
    @JsonKey(name: 'body_bn') required String bodyBn,
    @JsonKey(name: 'published_at') required String publishedAt, // "HH:mm:ss"
    @JsonKey(name: 'is_read') required bool isRead,
  }) = _Notice;

  const Notice._(); // needed for the helper methods below

  factory Notice.fromJson(Map<String, dynamic> json) => _$NoticeFromJson(json);

  String title(String languageCode) => languageCode == 'bn' ? titleBn : titleEn;

  String body(String languageCode) => languageCode == 'bn' ? bodyBn : bodyEn;
}
