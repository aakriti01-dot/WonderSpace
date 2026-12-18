
import 'package:flutter/material.dart';

class ContentFormDialog extends StatefulWidget {
  final Map<String, dynamic>? initialData;

  const ContentFormDialog({
    super.key,
    this.initialData,
  });

  @override
  State<ContentFormDialog> createState() => _ContentFormDialogState();
}

class _ContentFormDialogState extends State<ContentFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _instructionsController;
  late final TextEditingController _materialsController;
  late final TextEditingController _ageRangeController;
  late final TextEditingController _durationController;

  String _category = 'Stories';
  bool _isPublished = false;

  @override
  void initState() {
    super.initState();

    final data = widget.initialData;

    _titleController = TextEditingController(text: data?['title'] ?? '');
    _descriptionController =
        TextEditingController(text: data?['description'] ?? '');
    _instructionsController =
        TextEditingController(text: data?['instructions'] ?? '');
    _materialsController =
        TextEditingController(text: data?['materials'] ?? '');
    _ageRangeController =
        TextEditingController(text: data?['ageRange'] ?? '3–12 years');
    _durationController =
        TextEditingController(text: data?['duration'] ?? '10 minutes');

    _category = data?['category'] ?? 'Stories';
    _isPublished = data?['isPublished'] ?? false;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _instructionsController.dispose();
    _materialsController.dispose();
    _ageRangeController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  void _saveContent() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pop(context, {
      'title': _titleController.text.trim(),
      'description': _descriptionController.text.trim(),
      'instructions': _instructionsController.text.trim(),
      'materials': _materialsController.text.trim(),
      'ageRange': _ageRangeController.text.trim(),
      'duration': _durationController.text.trim(),
      'category': _category,
      'isPublished': _isPublished,
    });
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initialData != null;

    return AlertDialog(
      title: Text(isEditing ? 'Edit Content' : 'Add New Content'),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildField(_titleController, 'Content Title'),
                _buildField(_descriptionController, 'Description',
                    maxLines: 3),
                DropdownButtonFormField<String>(
                  initialValue: _category,
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                        value: 'Stories', child: Text('Stories')),
                    DropdownMenuItem(
                        value: 'Games', child: Text('Games')),
                    DropdownMenuItem(
                        value: 'Crafts', child: Text('Crafts')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _category = value);
                    }
                  },
                ),
                const SizedBox(height: 12),
                _buildField(_ageRangeController, 'Age Range'),
                _buildField(_durationController, 'Duration'),
                _buildField(_materialsController, 'Materials',
                    maxLines: 2),
                _buildField(_instructionsController, 'Instructions',
                    maxLines: 3),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Publish content'),
                  subtitle: const Text(
                    'Published content can be visible to users.',
                  ),
                  value: _isPublished,
                  onChanged: (value) {
                    setState(() => _isPublished = value);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _saveContent,
          child: Text(isEditing ? 'Save Changes' : 'Add Content'),
        ),
      ],
    );
  }

  Widget _buildField(
      TextEditingController controller,
      String label, {
        int maxLines = 1,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Please enter $label';
          }
          return null;
        },
      ),
    );
  }
}
