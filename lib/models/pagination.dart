class Pagination {
  final int lastVisiblePage;
  final bool hasNextPage;
  final int currentPage;
  final int count;
  final int total;
  final int perPage;

  Pagination({
    required this.lastVisiblePage,
    required this.hasNextPage,
    required this.currentPage,
    required this.count,
    required this.total,
    required this.perPage,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    final items = json['items'] as Map<String, dynamic>? ?? {};
    return Pagination(
      lastVisiblePage: json['last_visible_page'] ?? 1,
      hasNextPage: json['has_next_page'] ?? false,
      currentPage: json['current_page'] ?? 1,
      count: items['count'] ?? 0,
      total: items['total'] ?? 0,
      perPage: items['per_page'] ?? 25,
    );
  }

  Map<String, dynamic> toJson() => {
        'last_visible_page': lastVisiblePage,
        'has_next_page': hasNextPage,
        'current_page': currentPage,
        'items': {
          'count': count,
          'total': total,
          'per_page': perPage,
        },
      };
}
