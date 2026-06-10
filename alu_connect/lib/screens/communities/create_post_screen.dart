import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'club_model.dart';

class CreatePostScreen extends StatefulWidget {
  // when opened from club detail, the club is already known
  final Club? preSelectedClub;

  const CreatePostScreen({super.key, this.preSelectedClub});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  String? _selectedClub;
  String? _selectedType;
  bool _isPosting = false;
  String? _contentError;

  final List<String> _clubs = [
    'ALU Tech Club',
    'Entrepreneurship Hub',
    'ALU Arts & Culture',
    'Debate Society',
    'Environment Club',
    'Sports & Fitness',
  ];

  final List<String> _postTypes = [
    'Announcement',
    'Event',
    'Discussion',
    'Opportunity',
  ];

  @override
  void initState() {
    super.initState();
    // pre-fill club if coming from a specific club's page
    if (widget.preSelectedClub != null) {
      _selectedClub = widget.preSelectedClub!.name;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  bool _validateForm() {
    bool ok = true;
    setState(() {
      if (_contentController.text.trim().isEmpty) {
        _contentError = 'Please write something before posting.';
        ok = false;
      } else {
        _contentError = null;
      }
    });
    return ok;
  }

  void _submitPost() async {
    if (!_validateForm()) return;
    setState(() => _isPosting = true);

    await Future.delayed(const Duration(milliseconds: 800));

    if (!mounted) return;

    // save the new post to the shared store so club detail can show it
    final clubName = _selectedClub ?? 'General';
    clubPostsStore[clubName] ??= [];
    clubPostsStore[clubName]!.insert(
      0,
      ClubPost(
        author: 'You',
        content: _contentController.text.trim(),
        timeAgo: 'Just now',
        isEvent: _selectedType == 'Event',
      ),
    );

    setState(() => _isPosting = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Post shared to your community!'),
        backgroundColor: AppTheme.surface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10)),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final bool clubLocked = widget.preSelectedClub != null;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Create Post',
          style: TextStyle(
            color: AppTheme.textLight,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppTheme.textLight, size: 22),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16, top: 10, bottom: 10),
            child: ElevatedButton(
              onPressed: _isPosting ? null : _submitPost,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              child: _isPosting
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.black),
                    )
                  : const Text(
                      'Post',
                      style: TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 13),
                    ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel('Post to'),
            const SizedBox(height: 8),
            // if club is locked (came from club detail), show it as a read-only chip
            clubLocked
                ? _buildLockedClub(widget.preSelectedClub!.name)
                : _buildDropdown(
                    hint: 'Select a club',
                    value: _selectedClub,
                    items: _clubs,
                    onChanged: (val) =>
                        setState(() => _selectedClub = val),
                  ),
            const SizedBox(height: 16),
            _buildLabel('Post type'),
            const SizedBox(height: 8),
            _buildDropdown(
              hint: 'Select type',
              value: _selectedType,
              items: _postTypes,
              onChanged: (val) => setState(() => _selectedType = val),
            ),
            const SizedBox(height: 16),
            _buildLabel('Title (optional)'),
            const SizedBox(height: 8),
            _buildSingleLineField(
              controller: _titleController,
              hint: 'Give your post a title...',
            ),
            const SizedBox(height: 16),
            _buildLabel("What's on your mind?"),
            const SizedBox(height: 8),
            _buildContentArea(),
            if (_contentError != null) ...[
              const SizedBox(height: 6),
              Text(
                _contentError!,
                style: const TextStyle(
                    color: Colors.redAccent, fontSize: 12),
              ),
            ],
            const SizedBox(height: 24),
            _buildLabel('Quick tags'),
            const SizedBox(height: 10),
            _buildTagChips(),
          ],
        ),
      ),
    );
  }

  Widget _buildLockedClub(String clubName) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Row(
        children: [
          const Icon(Icons.group_outlined,
              color: AppTheme.primary, size: 18),
          const SizedBox(width: 10),
          Text(
            clubName,
            style: const TextStyle(color: AppTheme.textLight, fontSize: 14),
          ),
          const Spacer(),
          const Icon(Icons.lock_outline,
              color: AppTheme.textMuted, size: 16),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: AppTheme.textMuted,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.3,
      ),
    );
  }

  Widget _buildDropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required void Function(String?) onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Text(hint,
              style: const TextStyle(
                  color: AppTheme.textMuted, fontSize: 14)),
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down,
              color: AppTheme.textMuted),
          dropdownColor: AppTheme.surface,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          style: const TextStyle(color: AppTheme.textLight, fontSize: 14),
          items: items
              .map((item) =>
                  DropdownMenuItem(value: item, child: Text(item)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildSingleLineField({
    required TextEditingController controller,
    required String hint,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: TextField(
        controller: controller,
        style: const TextStyle(color: AppTheme.textLight, fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
              color: AppTheme.textMuted, fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
              horizontal: 14, vertical: 14),
        ),
      ),
    );
  }

  Widget _buildContentArea() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _contentError != null
              ? Colors.redAccent
              : Colors.white.withOpacity(0.08),
        ),
      ),
      child: TextField(
        controller: _contentController,
        maxLines: 6,
        style: const TextStyle(color: AppTheme.textLight, fontSize: 14),
        decoration: const InputDecoration(
          hintText:
              'Share an update, event, or opportunity with your club...',
          hintStyle: TextStyle(color: AppTheme.textMuted, fontSize: 14),
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(14),
        ),
        onChanged: (_) {
          if (_contentError != null) {
            setState(() => _contentError = null);
          }
        },
      ),
    );
  }

  Widget _buildTagChips() {
    final tags = ['Announcement', 'Event', 'Idea', 'Collaboration', 'Opportunity'];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: tags.map((tag) {
        return GestureDetector(
          onTap: () => setState(() => _selectedType = tag),
          child: Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: _selectedType == tag
                  ? AppTheme.primary.withOpacity(0.15)
                  : AppTheme.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: _selectedType == tag
                    ? AppTheme.primary
                    : Colors.white12,
              ),
            ),
            child: Text(
              tag,
              style: TextStyle(
                color: _selectedType == tag
                    ? AppTheme.primary
                    : AppTheme.textMuted,
                fontSize: 12,
                fontWeight: _selectedType == tag
                    ? FontWeight.w600
                    : FontWeight.normal,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
