import 'package:json_annotation/json_annotation.dart';

part 'pagination_model.g.dart';

@JsonSerializable()
class Pagination {
  Pagination({
    required this.page,
    required this.limit,
    required this.currentRecords,
    required this.totalRecords,
    required this.totalPages,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) =>
      _$PaginationFromJson(json);

  @JsonKey(defaultValue: 0)
  final int page;
  @JsonKey(defaultValue: 0)
  final int limit;
  @JsonKey(defaultValue: 0)
  final int currentRecords;
  @JsonKey(defaultValue: 0)
  final int totalRecords;
  @JsonKey(defaultValue: 0)
  final int totalPages;

  Map<String, dynamic> toJson() => _$PaginationToJson(this);

  Pagination copyWith({
    int? page,
    int? limit,
    int? currentRecords,
    int? totalRecords,
    int? totalPages,
  }) {
    return Pagination(
      page: page ?? this.page,
      limit: limit ?? this.limit,
      currentRecords: currentRecords ?? this.currentRecords,
      totalRecords: totalRecords ?? this.totalRecords,
      totalPages: totalPages ?? this.totalPages,
    );
  }
}
