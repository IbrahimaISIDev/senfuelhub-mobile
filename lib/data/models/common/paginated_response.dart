import 'package:json_annotation/json_annotation.dart';

part 'paginated_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class PaginatedResponse<T> {
  final List<T> content;
  final int page;
  final int size;
  @JsonKey(name: 'totalElements')
  final int totalElements;
  @JsonKey(name: 'totalPages')
  final int totalPages;
  final bool first;
  final bool last;
  @JsonKey(name: 'numberOfElements')
  final int numberOfElements;
  final bool empty;

  PaginatedResponse({
    required this.content,
    required this.page,
    required this.size,
    required this.totalElements,
    required this.totalPages,
    required this.first,
    required this.last,
    required this.numberOfElements,
    required this.empty,
  });

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$PaginatedResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object Function(T value) toJsonT) =>
      _$PaginatedResponseToJson(this, toJsonT);

  bool get hasNextPage => !last;

  bool get hasPreviousPage => !first;

  int get currentPage => page + 1; // Convert to 1-based indexing

  double get progress => totalPages > 0 ? (currentPage / totalPages) : 0.0;
}
