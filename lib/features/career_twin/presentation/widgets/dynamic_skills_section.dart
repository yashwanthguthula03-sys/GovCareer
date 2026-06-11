import 'package:flutter/material.dart';
import '../../data/models/skill_model.dart';

abstract final class _C {
  static const Color surface    = Color(0xFF1A1A1A);
  static const Color border     = Color(0xFF2A2A2A);
  static const Color textHi     = Color(0xFFFFFFFF);
  static const Color textMid    = Color(0xFFA0A0A0);
}

class DynamicSkillsSection extends StatefulWidget {
  final List<SkillModel> initialSkills;
  final String userId;
  final void Function(List<SkillModel>) onChanged;

  const DynamicSkillsSection({
    super.key,
    required this.initialSkills,
    required this.userId,
    required this.onChanged,
  });

  @override
  State<DynamicSkillsSection> createState() => _DynamicSkillsSectionState();
}

class _DynamicSkillsSectionState extends State<DynamicSkillsSection> {
  late List<SkillModel> _skills;

  @override
  void initState() {
    super.initState();
    _skills = List.from(widget.initialSkills);
    if (_skills.isEmpty) {
      _skills.add(SkillModel(id: DateTime.now().toIso8601String(), userId: widget.userId, name: ''));
    }
  }

  void _addSkill() {
    setState(() {
      _skills.add(SkillModel(id: DateTime.now().toIso8601String(), userId: widget.userId, name: ''));
    });
    widget.onChanged(_skills);
  }

  void _removeSkill(int index) {
    setState(() {
      _skills.removeAt(index);
    });
    widget.onChanged(_skills);
  }

  void _updateSkillName(int index, String newName) {
    _skills[index] = _skills[index].copyWith(name: newName);
    widget.onChanged(_skills);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('SKILLS', style: TextStyle(color: _C.textMid, fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1.5)),
        const SizedBox(height: 16),
        ..._skills.asMap().entries.map((entry) {
          final index = entry.key;
          final skill = entry.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    initialValue: skill.name,
                    style: const TextStyle(color: _C.textHi),
                    onChanged: (val) => _updateSkillName(index, val),
                    validator: (val) => val == null || val.trim().isEmpty ? 'Required' : null,
                    decoration: InputDecoration(
                      hintText: 'e.g. Flutter, Java',
                      hintStyle: const TextStyle(color: _C.textMid),
                      filled: true,
                      fillColor: _C.surface,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _C.border)),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _C.border)),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _C.textMid)),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline, color: Colors.redAccent),
                  onPressed: () => _removeSkill(index),
                ),
              ],
            ),
          );
        }),
        TextButton.icon(
          onPressed: _addSkill,
          icon: const Icon(Icons.add, color: _C.textHi),
          label: const Text('Add Skill', style: TextStyle(color: _C.textHi)),
        ),
      ],
    );
  }
}
