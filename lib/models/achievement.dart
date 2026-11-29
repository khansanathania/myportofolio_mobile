import 'package:json_annotation/json_annotation.dart';

part 'achievement.g.dart';

/// Achievement yang disinkronkan dengan API Django REST Framework.
///
/// `fieldRename: snake` memetakan `issuedAt` (Dart) ke `issued_at` (JSON).
@JsonSerializable(fieldRename: FieldRename.snake)
class Achievement {
  const Achievement({
    required this.title,
    required this.description,
    required this.issuer,
    required this.issuedAt,
    this.credentialUrl = '',
    this.id,
    this.starCount = 0,
    this.isStarred = false,
    this.starredByNames = '',
  });

  factory Achievement.fromJson(Map<String, dynamic> json) =>
      _$AchievementFromJson(json);

  // Field yang dibuat server tidak ikut dikirim saat POST (includeToJson: false).
  @JsonKey(includeToJson: false)
  final int? id;
  final String title;
  final String description;
  final String issuer;

  /// Tanggal dalam format yyyy-MM-dd, sesuai DRF.
  final String issuedAt;

  @JsonKey(defaultValue: '')
  final String credentialUrl;

  @JsonKey(includeToJson: false, defaultValue: 0)
  final int starCount;

  @JsonKey(includeToJson: false, defaultValue: false)
  final bool isStarred;

  @JsonKey(includeToJson: false, defaultValue: '')
  final String starredByNames;

  Map<String, dynamic> toJson() => _$AchievementToJson(this);
}
