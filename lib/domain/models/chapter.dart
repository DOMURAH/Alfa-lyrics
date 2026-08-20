enum ChapterStatus { draft, inProgress, completed, archived }

enum DifficultyLevel { easy, medium, hard }

class Chapter {
  final int? id;
  final int subjectId;
  
  // 1. Général
  final String title;
  final String? subtitle;
  final String? description;
  final String? summary;
  final String? version;
  
  // 2. Contenu
  final String content;
  final String? markdownContent;
  final String? codeSnippets;
  final String? quotes;
  final String? conclusion;
  
  // 3. Apprentissage
  final List<String> checklist;
  final String? objectives;
  final String? exercises;
  final String? questions;
  final String? answers;
  
  // 4. Médias & Ressources
  final List<String> images;
  final List<String> gallery;
  final List<String> attachments;
  final List<String> links;
  final List<String> references;
  final List<String> videos;
  final List<String> audio;
  final List<String> pdfFiles;
  final String? resources;
  
  // 5. Paramètres & Métadonnées
  final DateTime createdAt;
  final DateTime modifiedAt;
  final int order;
  final int estimatedMinutes;
  final int minutesSpent;
  final bool isFavorite;
  final bool isLocked;
  final ChapterStatus status;
  final DifficultyLevel difficulty;
  final String? color;
  final String? icon;
  final String? emoji;
  final List<String> tags;
  final String? notes;
  final String? personalComments;

  Chapter({
    this.id,
    required this.subjectId,
    required this.title,
    this.subtitle,
    this.description,
    this.summary,
    this.version,
    this.content = '',
    this.markdownContent,
    this.codeSnippets,
    this.quotes,
    this.conclusion,
    this.checklist = const [],
    this.objectives,
    this.exercises,
    this.questions,
    this.answers,
    this.images = const [],
    this.gallery = const [],
    this.attachments = const [],
    this.links = const [],
    this.references = const [],
    this.videos = const [],
    this.audio = const [],
    this.pdfFiles = const [],
    this.resources,
    DateTime? createdAt,
    DateTime? modifiedAt,
    this.order = 0,
    this.estimatedMinutes = 10,
    this.minutesSpent = 0,
    this.isFavorite = false,
    this.isLocked = false,
    this.status = ChapterStatus.draft,
    this.difficulty = DifficultyLevel.medium,
    this.color,
    this.icon,
    this.emoji,
    this.tags = const [],
    this.notes,
    this.personalComments,
  })  : createdAt = createdAt ?? DateTime.now(),
        modifiedAt = modifiedAt ?? DateTime.now();

  Chapter copyWith({
    int? id,
    int? subjectId,
    String? title,
    String? subtitle,
    String? description,
    String? summary,
    String? version,
    String? content,
    String? markdownContent,
    String? codeSnippets,
    String? quotes,
    String? conclusion,
    List<String>? checklist,
    String? objectives,
    String? exercises,
    String? questions,
    String? answers,
    List<String>? images,
    List<String>? gallery,
    List<String>? attachments,
    List<String>? links,
    List<String>? references,
    List<String>? videos,
    List<String>? audio,
    List<String>? pdfFiles,
    String? resources,
    DateTime? createdAt,
    DateTime? modifiedAt,
    int? order,
    int? estimatedMinutes,
    int? minutesSpent,
    bool? isFavorite,
    bool? isLocked,
    ChapterStatus? status,
    DifficultyLevel? difficulty,
    String? color,
    String? icon,
    String? emoji,
    List<String>? tags,
    String? notes,
    String? personalComments,
  }) {
    return Chapter(
      id: id ?? this.id,
      subjectId: subjectId ?? this.subjectId,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      description: description ?? this.description,
      summary: summary ?? this.summary,
      version: version ?? this.version,
      content: content ?? this.content,
      markdownContent: markdownContent ?? this.markdownContent,
      codeSnippets: codeSnippets ?? this.codeSnippets,
      quotes: quotes ?? this.quotes,
      conclusion: conclusion ?? this.conclusion,
      checklist: checklist ?? this.checklist,
      objectives: objectives ?? this.objectives,
      exercises: exercises ?? this.exercises,
      questions: questions ?? this.questions,
      answers: answers ?? this.answers,
      images: images ?? this.images,
      gallery: gallery ?? this.gallery,
      attachments: attachments ?? this.attachments,
      links: links ?? this.links,
      references: references ?? this.references,
      videos: videos ?? this.videos,
      audio: audio ?? this.audio,
      pdfFiles: pdfFiles ?? this.pdfFiles,
      resources: resources ?? this.resources,
      createdAt: createdAt ?? this.createdAt,
      modifiedAt: modifiedAt ?? DateTime.now(),
      order: order ?? this.order,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      minutesSpent: minutesSpent ?? this.minutesSpent,
      isFavorite: isFavorite ?? this.isFavorite,
      isLocked: isLocked ?? this.isLocked,
      status: status ?? this.status,
      difficulty: difficulty ?? this.difficulty,
      color: color ?? this.color,
      icon: icon ?? this.icon,
      emoji: emoji ?? this.emoji,
      tags: tags ?? this.tags,
      notes: notes ?? this.notes,
      personalComments: personalComments ?? this.personalComments,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subjectId': subjectId,
      'title': title,
      'subtitle': subtitle,
      'description': description,
      'summary': summary,
      'version': version,
      'content': content,
      'markdownContent': markdownContent,
      'codeSnippets': codeSnippets,
      'quotes': quotes,
      'conclusion': conclusion,
      'checklist': checklist,
      'objectives': objectives,
      'exercises': exercises,
      'questions': questions,
      'answers': answers,
      'images': images,
      'gallery': gallery,
      'attachments': attachments,
      'links': links,
      'references': references,
      'videos': videos,
      'audio': audio,
      'pdfFiles': pdfFiles,
      'resources': resources,
      'createdAt': createdAt.toIso8601String(),
      'modifiedAt': modifiedAt.toIso8601String(),
      'order': order,
      'estimatedMinutes': estimatedMinutes,
      'minutesSpent': minutesSpent,
      'isFavorite': isFavorite,
      'isLocked': isLocked,
      'status': status.name,
      'difficulty': difficulty.name,
      'color': color,
      'icon': icon,
      'emoji': emoji,
      'tags': tags,
      'notes': notes,
      'personalComments': personalComments,
    };
  }

  factory Chapter.fromJson(Map<String, dynamic> json) {
    return Chapter(
      id: json['id'] as int?,
      subjectId: json['subjectId'] as int,
      title: json['title'] as String? ?? '',
      subtitle: json['subtitle'] as String?,
      description: json['description'] as String?,
      summary: json['summary'] as String?,
      version: json['version'] as String?,
      content: json['content'] as String? ?? '',
      markdownContent: json['markdownContent'] as String?,
      codeSnippets: json['codeSnippets'] as String?,
      quotes: json['quotes'] as String?,
      conclusion: json['conclusion'] as String?,
      checklist: (json['checklist'] as List<dynamic>?)?.cast<String>() ?? [],
      objectives: json['objectives'] as String?,
      exercises: json['exercises'] as String?,
      questions: json['questions'] as String?,
      answers: json['answers'] as String?,
      images: (json['images'] as List<dynamic>?)?.cast<String>() ?? [],
      gallery: (json['gallery'] as List<dynamic>?)?.cast<String>() ?? [],
      attachments: (json['attachments'] as List<dynamic>?)?.cast<String>() ?? [],
      links: (json['links'] as List<dynamic>?)?.cast<String>() ?? [],
      references: (json['references'] as List<dynamic>?)?.cast<String>() ?? [],
      videos: (json['videos'] as List<dynamic>?)?.cast<String>() ?? [],
      audio: (json['audio'] as List<dynamic>?)?.cast<String>() ?? [],
      pdfFiles: (json['pdfFiles'] as List<dynamic>?)?.cast<String>() ?? [],
      resources: json['resources'] as String?,
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
      modifiedAt: DateTime.tryParse(json['modifiedAt'] as String? ?? '') ?? DateTime.now(),
      order: json['order'] as int? ?? 0,
      estimatedMinutes: json['estimatedMinutes'] as int? ?? 10,
      minutesSpent: json['minutesSpent'] as int? ?? 0,
      isFavorite: json['isFavorite'] as bool? ?? false,
      isLocked: json['isLocked'] as bool? ?? false,
      status: ChapterStatus.values.firstWhere(
        (value) => value.name == json['status'],
        orElse: () => ChapterStatus.draft,
      ),
      difficulty: DifficultyLevel.values.firstWhere(
        (value) => value.name == json['difficulty'],
        orElse: () => DifficultyLevel.medium,
      ),
      color: json['color'] as String?,
      icon: json['icon'] as String?,
      emoji: json['emoji'] as String?,
      tags: (json['tags'] as List<dynamic>?)?.cast<String>() ?? [],
      notes: json['notes'] as String?,
      personalComments: json['personalComments'] as String?,
    );
  }
}
