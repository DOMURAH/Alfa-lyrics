class GlobalSearchMatcher {
  static bool matchesQuery({
    required String query,
    String? title,
    String? description,
    String? theme,
    String? type,
    List<String>? tags,
    String? content,
    DateTime? createdAt,
    DateTime? modifiedAt,
  }) {
    final normalizedQuery = query.trim().toLowerCase();
    if (normalizedQuery.isEmpty) {
      return true;
    }

    final values = <String?>[
      title,
      description,
      theme,
      type,
      content,
      createdAt?.toIso8601String(),
      modifiedAt?.toIso8601String(),
      createdAt?.toString(),
      modifiedAt?.toString(),
    ];

    if (tags != null) {
      values.addAll(tags);
    }

    return values.any((value) {
      final text = value?.toLowerCase() ?? '';
      return text.contains(normalizedQuery);
    });
  }
}
