enum SubjectPriority { low, normal, high }

enum SubjectStatus { ongoing, completed, archived }

class Subject {
  final int? id;
  final String title;
  final String? description;
  final SubjectPriority priority;
  final SubjectStatus status;
  final String theme;
  final String type;
  final List<String> tags;
  final DateTime createdAt;
  final DateTime modifiedAt;
  final bool isFavorite;
  final String? coverImage;
  final String? icon;
  final String dominantColor;
  final int chapterCount;
  final String? folder;
  final bool isLocked;

  Subject({
    this.id,
    required this.title,
    this.description,
    this.priority = SubjectPriority.normal,
    this.status = SubjectStatus.ongoing,
    this.theme = 'Premium',
    this.type = 'Global',
    this.tags = const [],
    DateTime? createdAt,
    DateTime? modifiedAt,
    this.isFavorite = false,
    this.coverImage,
    this.icon,
    this.dominantColor = '0xFF00F2FF',
    this.chapterCount = 0,
    this.folder,
    this.isLocked = false,
  })  : createdAt = createdAt ?? DateTime.now(),
        modifiedAt = modifiedAt ?? DateTime.now();

  Subject copyWith({
    int? id,
    String? title,
    String? description,
    SubjectPriority? priority,
    SubjectStatus? status,
    String? theme,
    String? type,
    List<String>? tags,
    DateTime? createdAt,
    DateTime? modifiedAt,
    bool? isFavorite,
    String? coverImage,
    String? icon,
    String? dominantColor,
    int? chapterCount,
    String? folder,
    bool? isLocked,
  }) {
    return Subject(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      theme: theme ?? this.theme,
      type: type ?? this.type,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      modifiedAt: modifiedAt ?? this.modifiedAt,
      isFavorite: isFavorite ?? this.isFavorite,
      coverImage: coverImage ?? this.coverImage,
      icon: icon ?? this.icon,
      dominantColor: dominantColor ?? this.dominantColor,
      chapterCount: chapterCount ?? this.chapterCount,
      folder: folder ?? this.folder,
      isLocked: isLocked ?? this.isLocked,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'priority': priority.name,
      'status': status.name,
      'theme': theme,
      'type': type,
      'tags': tags,
      'createdAt': createdAt.toIso8601String(),
      'modifiedAt': modifiedAt.toIso8601String(),
      'isFavorite': isFavorite,
      'coverImage': coverImage,
      'icon': icon,
      'dominantColor': dominantColor,
      'chapterCount': chapterCount,
      'folder': folder,
      'isLocked': isLocked,
    };
  }

  factory Subject.fromJson(Map<String, dynamic> json) {
    return Subject(
      id: json['id'] as int?,
      title: json['title'] as String? ?? '',
      description: json['description'] as String?,
      priority: SubjectPriority.values.firstWhere(
        (value) => value.name == json['priority'],
        orElse: () => SubjectPriority.normal,
      ),
      status: SubjectStatus.values.firstWhere(
        (value) => value.name == json['status'],
        orElse: () => SubjectStatus.ongoing,
      ),
      theme: json['theme'] as String? ?? 'Premium',
      type: json['type'] as String? ?? 'Global',
      tags: (json['tags'] as List<dynamic>?)?.cast<String>() ?? [],
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
      modifiedAt: DateTime.tryParse(json['modifiedAt'] as String? ?? '') ??
          DateTime.now(),
      isFavorite: json['isFavorite'] as bool? ?? false,
      coverImage: json['coverImage'] as String?,
      icon: json['icon'] as String?,
      dominantColor: json['dominantColor'] as String? ?? '0xFF00F2FF',
      chapterCount: json['chapterCount'] as int? ?? 0,
      folder: json['folder'] as String?,
      isLocked: json['isLocked'] as bool? ?? false,
    );
  }
}
