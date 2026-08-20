import 'dart:io';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_premium_app/presentation/providers/subjects_provider.dart';
import 'package:flutter_premium_app/domain/models/subject.dart' as domain;
import 'package:flutter_premium_app/core/constants/app_colors.dart';
import 'package:flutter_premium_app/presentation/widgets/premium_glass_card.dart';
import 'package:image_picker/image_picker.dart';

class CreateSubjectPage extends ConsumerStatefulWidget {
  const CreateSubjectPage({super.key});

  @override
  ConsumerState<CreateSubjectPage> createState() => _CreateSubjectPageState();
}

class _CreateSubjectPageState extends ConsumerState<CreateSubjectPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _typeController = TextEditingController();
  final TextEditingController _tagController = TextEditingController();

  final List<String> _suggestions = [
    'Développement Personnel',
    'Business',
    'Méditation',
    'Spiritualité',
    'Chakras',
    'Philosophie',
    'Informatique',
    'IA',
    'Programmation',
    'Finance',
    'Marketing',
    'Santé',
    'Sport',
    'Religion',
    'Études',
    'Psychologie',
  ];

  final List<String> _tags = [];
  final List<Color> _colorOptions = [
    AppColors.iceCyan,
    AppColors.electricViolet,
    AppColors.neonBlue,
    AppColors.softWhite,
    Colors.deepOrange,
    Colors.greenAccent,
  ];
  final List<IconData> _iconOptions = [
    Icons.auto_graph,
    Icons.lightbulb,
    Icons.self_improvement,
    Icons.code,
    Icons.shield,
    Icons.local_fire_department,
  ];

  String _selectedTheme = 'Développement Personnel';
  String _selectedPriority = 'Normale';
  String _selectedStatus = 'En cours';
  IconData? _selectedIcon;
  Color _selectedColor = AppColors.iceCyan;
  String? _coverImageLabel;
  String? _coverImagePath;
  XFile? _coverImageFile;
  late final String _createdAtLabel;

  @override
  void initState() {
    super.initState();
    _createdAtLabel = _formatDate(DateTime.now());
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _typeController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  void _addTag() {
    final value = _tagController.text.trim();
    if (value.isEmpty) return;
    setState(() {
      _tags.add(value);
      _tagController.clear();
    });
  }

  Future<void> _pickCoverImage() async {
    final picker = ImagePicker();
    final xfile = await picker.pickImage(source: ImageSource.gallery);
    if (xfile == null) return;

    setState(() {
      _coverImageFile = xfile;
      _coverImagePath = xfile.path;
      _coverImageLabel = xfile.name;
    });
  }

  void _pickIcon(IconData icon) {
    setState(() {
      _selectedIcon = icon;
    });
  }

  Future<void> _submitForm() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final subject = domain.Subject(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      theme: _selectedTheme,
      type:
          _typeController.text.isEmpty ? 'Global' : _typeController.text.trim(),
      tags: List<String>.from(_tags),
      dominantColor: '0x${_selectedColor.value.toRadixString(16)}',
      coverImage: _coverImagePath,
    );

    await ref.read(subjectsProvider.notifier).createSubject(subject);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Sujet créé avec succès !'),
        backgroundColor: AppColors.iceCyan,
      ),
    );

    context.go('/subjects');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.deepBlack, AppColors.nightGray],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeInDown(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Créer un Sujet',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    IconButton(
                      onPressed: () => context.go('/subjects'),
                      icon: const Icon(Icons.close, color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              FadeIn(
                delay: const Duration(milliseconds: 120),
                child: const Text(
                  'Formulaire premium pour créer un sujet complet, moderne et fluide.',
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Form(
                  key: _formKey,
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    children: [
                      _buildSectionTitle('Informations principales'),
                      const SizedBox(height: 10),
                      _buildTextField(
                        label: 'Titre',
                        controller: _titleController,
                        hint: 'Nom du sujet',
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Le titre est requis';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildTextField(
                        label: 'Description',
                        controller: _descriptionController,
                        hint: 'Résumé du sujet',
                        maxLines: 4,
                      ),
                      const SizedBox(height: 16),
                      _buildInfoTile(
                        label: 'Date de création',
                        value: _createdAtLabel,
                        icon: Icons.calendar_today,
                      ),
                      const SizedBox(height: 24),
                      _buildSectionTitle('Visuel & identité'),
                      const SizedBox(height: 12),
                      _buildCoverImageCard(),
                      const SizedBox(height: 16),
                      _buildIconSelector(),
                      const SizedBox(height: 16),
                      _buildColorPicker(),
                      const SizedBox(height: 24),
                      _buildSectionTitle('Organisation'),
                      const SizedBox(height: 12),
                      _buildSuggestionChips(),
                      const SizedBox(height: 16),
                      _buildTextField(
                        label: 'Type',
                        controller: _typeController,
                        hint: 'Ajouter un type personnalisé',
                      ),
                      const SizedBox(height: 16),
                      _buildTagsInput(),
                      const SizedBox(height: 16),
                      _buildChoiceRow(
                        title: 'Priorité',
                        options: const ['Faible', 'Normale', 'Haute'],
                        selectedValue: _selectedPriority,
                        onSelected: (value) {
                          setState(() => _selectedPriority = value);
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildChoiceRow(
                        title: 'Statut',
                        options: const ['En cours', 'Terminé', 'Archivé'],
                        selectedValue: _selectedStatus,
                        onSelected: (value) {
                          setState(() => _selectedStatus = value);
                        },
                      ),
                      const SizedBox(height: 30),
                      ElevatedButton.icon(
                        onPressed: _submitForm,
                        icon: const Icon(Icons.check_circle_outline),
                        label: const Text('Créer le sujet'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _selectedColor,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return PremiumGlassCard(
      borderRadius: BorderRadius.circular(24),
      blur: 18,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: controller,
            maxLines: maxLines,
            style: const TextStyle(color: Colors.white),
            validator: validator,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.white30),
              filled: true,
              fillColor: AppColors.surfaceGray.withOpacity(0.88),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return PremiumGlassCard(
      borderRadius: BorderRadius.circular(24),
      blur: 18,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.surfaceGray,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(icon, color: AppColors.iceCyan),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCoverImageCard() {
    return PremiumGlassCard(
      borderRadius: BorderRadius.circular(24),
      blur: 18,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Image de couverture (optionnelle)',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 10),
          InkWell(
            onTap: _pickCoverImage,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: double.infinity,
              height: 160,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white12),
                color: AppColors.surfaceGray.withOpacity(0.7),
              ),
              child: _coverImagePath == null
                  ? const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.photo, color: Colors.white38, size: 32),
                          SizedBox(height: 10),
                          Text(
                            'Ajouter une image',
                            style: TextStyle(color: Colors.white38),
                          ),
                        ],
                      ),
                    )
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.file(
                        File(_coverImagePath!),
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 160,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconSelector() {
    return PremiumGlassCard(
      borderRadius: BorderRadius.circular(24),
      blur: 18,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Icône (optionnelle)',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _selectedIcon != null
                      ? _selectedColor.withOpacity(0.18)
                      : AppColors.surfaceGray,
                ),
                child: Icon(
                  _selectedIcon ?? Icons.add_reaction,
                  color:
                      _selectedIcon != null ? _selectedColor : Colors.white38,
                  size: 32,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: _iconOptions.map((icon) {
                    final selected = icon == _selectedIcon;
                    return InkWell(
                      onTap: () => _pickIcon(icon),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: selected
                              ? _selectedColor.withOpacity(0.22)
                              : AppColors.surfaceGray.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: selected ? _selectedColor : Colors.white10,
                          ),
                        ),
                        child: Icon(
                          icon,
                          color: selected ? _selectedColor : Colors.white54,
                          size: 26,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildColorPicker() {
    return PremiumGlassCard(
      borderRadius: BorderRadius.circular(24),
      blur: 18,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Couleur dominante',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            children: _colorOptions.map((color) {
              final isSelected = color == _selectedColor;
              return GestureDetector(
                onTap: () {
                  setState(() => _selectedColor = color);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: isSelected ? 50 : 42,
                  height: isSelected ? 50 : 42,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? Colors.white : Colors.white12,
                      width: isSelected ? 3 : 1,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionChips() {
    return PremiumGlassCard(
      borderRadius: BorderRadius.circular(24),
      blur: 18,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Thème',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _suggestions.map((suggestion) {
              final selected = suggestion == _selectedTheme;
              return ChoiceChip(
                selected: selected,
                label: Text(suggestion),
                selectedColor: AppColors.iceCyan.withOpacity(0.24),
                backgroundColor: Colors.white10,
                labelStyle: TextStyle(
                  color: selected ? AppColors.iceCyan : Colors.white70,
                ),
                onSelected: (_) {
                  setState(() => _selectedTheme = suggestion);
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          Text(
            'Thème sélectionné : $_selectedTheme',
            style: const TextStyle(color: Colors.white60, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildTagsInput() {
    return PremiumGlassCard(
      borderRadius: BorderRadius.circular(24),
      blur: 18,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tags',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _tagController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Ajouter un tag',
                    hintStyle: const TextStyle(color: Colors.white30),
                    filled: true,
                    fillColor: AppColors.surfaceGray.withOpacity(0.88),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onSubmitted: (_) => _addTag(),
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: _addTag,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.iceCyan,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                ),
                child: const Icon(Icons.add, color: Colors.black),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _tags.map((tag) {
              return Chip(
                backgroundColor: AppColors.surfaceGray,
                label: Text(tag, style: const TextStyle(color: Colors.white)),
                deleteIcon: const Icon(
                  Icons.close,
                  size: 18,
                  color: Colors.white60,
                ),
                onDeleted: () {
                  setState(() {
                    _tags.remove(tag);
                  });
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildChoiceRow({
    required String title,
    required List<String> options,
    required String selectedValue,
    required ValueChanged<String> onSelected,
  }) {
    return PremiumGlassCard(
      borderRadius: BorderRadius.circular(24),
      blur: 18,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            children: options.map((option) {
              final selected = option == selectedValue;
              return ChoiceChip(
                selected: selected,
                label: Text(option),
                selectedColor: AppColors.electricViolet.withOpacity(0.22),
                backgroundColor: Colors.white10,
                labelStyle: TextStyle(
                  color: selected ? AppColors.electricViolet : Colors.white70,
                ),
                onSelected: (_) => onSelected(option),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
