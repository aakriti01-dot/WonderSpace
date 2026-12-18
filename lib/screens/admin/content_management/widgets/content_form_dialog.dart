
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
  late final TextEditingController _minAgeController;
  late final TextEditingController _maxAgeController;
  late final TextEditingController _durationController;
  late final TextEditingController _minPlayersController;
  late final TextEditingController _maxPlayersController;
  late final TextEditingController _materialsController;
  late final TextEditingController _instructionsController;
  late final TextEditingController _storyController;

  String _category = 'story';
  String _setting = 'either';
  bool _isPublished = false;

  @override
  void initState() {
    super.initState();

    final data = widget.initialData;

    _titleController = TextEditingController(
      text: data?['title'] ?? '',
    );
    _minAgeController = TextEditingController(
      text: '${data?['minAge'] ?? 3}',
    );
    _maxAgeController = TextEditingController(
      text: '${data?['maxAge'] ?? 12}',
    );
    _durationController = TextEditingController(
      text: '${data?['minutes'] ?? 10}',
    );
    _minPlayersController = TextEditingController(
      text: '${data?['minPlayers'] ?? 1}',
    );
    _maxPlayersController = TextEditingController(
      text: '${data?['maxPlayers'] ?? 8}',
    );
    _materialsController = TextEditingController(
      text: data?['materials'] ?? '',
    );
    _instructionsController = TextEditingController(
      text: data?['instructions'] ?? '',
    );
    _storyController = TextEditingController(
      text: data?['story'] ?? '',
    );

    _category = data?['library'] ?? 'story';
    _setting = data?['setting'] ?? 'either';
    _isPublished = data?['status'] == 'published';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _minAgeController.dispose();
    _maxAgeController.dispose();
    _durationController.dispose();
    _minPlayersController.dispose();
    _maxPlayersController.dispose();
    _materialsController.dispose();
    _instructionsController.dispose();
    _storyController.dispose();
    super.dispose();
  }

  int? _number(String value) => int.tryParse(value.trim());

  void _saveContent() {
    if (!_formKey.currentState!.validate()) return;

    final minAge = _number(_minAgeController.text)!;
    final maxAge = _number(_maxAgeController.text)!;
    final minPlayers = _number(_minPlayersController.text)!;
    final maxPlayers = _number(_maxPlayersController.text)!;

    if (minAge > maxAge) {
      _showError('Maximum age must be greater than minimum age.');
      return;
    }

    if (minPlayers > maxPlayers) {
      _showError('Maximum players must be greater than minimum players.');
      return;
    }

    Navigator.pop(context, {
      'title': _titleController.text.trim(),
      'library': _category,
      'setting': _setting,
      'minAge': minAge,
      'maxAge': maxAge,
      'minutes': _number(_durationController.text)!,
      'minPlayers': minPlayers,
      'maxPlayers': maxPlayers,
      'materials': _materialsController.text.trim(),
      'instructions': _instructionsController.text.trim(),
      'story': _storyController.text.trim(),
      'status': _isPublished ? 'published' : 'draft',
    });
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Widget _buildField(
      TextEditingController controller,
      String label, {
        int maxLines = 1,
        bool numeric = false,
        bool required = true,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: numeric
            ? TextInputType.number
            : TextInputType.multiline,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (required && (value == null || value.trim().isEmpty)) {
            return 'Please enter $label';
          }

          if (numeric && value != null && value.trim().isNotEmpty) {
            final number = int.tryParse(value.trim());
            if (number == null || number <= 0) {
              return 'Enter a valid positive number';
            }
          }

          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initialData != null;

    return AlertDialog(
      title: Text(isEditing ? 'Edit Activity' : 'Add New Activity'),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildField(_titleController, 'Activity Title'),

                DropdownButtonFormField<String>(
                  initialValue: _category,
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'story',
                      child: Text('Story World'),
                    ),
                    DropdownMenuItem(
                      value: 'play',
                      child: Text('Play Zone'),
                    ),
                    DropdownMenuItem(
                      value: 'creative',
                      child: Text('Creative Corner'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _category = value);
                    }
                  },
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: _buildField(
                        _minAgeController,
                        'Minimum Age',
                        numeric: true,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildField(
                        _maxAgeController,
                        'Maximum Age',
                        numeric: true,
                      ),
                    ),
                  ],
                ),

                _buildField(
                  _durationController,
                  'Duration (minutes)',
                  numeric: true,
                ),

                DropdownButtonFormField<String>(
                  initialValue: _setting,
                  decoration: const InputDecoration(
                    labelText: 'Setting',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'indoor',
                      child: Text('Indoors'),
                    ),
                    DropdownMenuItem(
                      value: 'outdoor',
                      child: Text('Outdoors'),
                    ),
                    DropdownMenuItem(
                      value: 'either',
                      child: Text('Indoors or outdoors'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _setting = value);
                    }
                  },
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: _buildField(
                        _minPlayersController,
                        'Minimum Players',
                        numeric: true,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildField(
                        _maxPlayersController,
                        'Maximum Players',
                        numeric: true,
                      ),
                    ),
                  ],
                ),

                _buildField(
                  _materialsController,
                  'Materials (one per line)',
                  maxLines: 3,
                  required: false,
                ),

                _buildField(
                  _instructionsController,
                  'Instructions (one per line)',
                  maxLines: 4,
                ),

                _buildField(
                  _storyController,
                  'Story Content (optional)',
                  maxLines: 4,
                  required: false,
                ),

                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Publish activity'),
                  subtitle: const Text(
                    'Published activities are visible to users.',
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
          child: Text(isEditing ? 'Save Changes' : 'Add Activity'),
        ),
      ],
    );
  }
}
