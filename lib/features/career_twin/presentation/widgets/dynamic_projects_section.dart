import 'package:flutter/material.dart';
import '../../data/models/project_model.dart';

abstract final class _C {
  static const Color surface    = Color(0xFF1A1A1A);
  static const Color border     = Color(0xFF2A2A2A);
  static const Color textHi     = Color(0xFFFFFFFF);
  static const Color textMid    = Color(0xFFA0A0A0);
}

class DynamicProjectsSection extends StatefulWidget {
  final List<ProjectModel> initialProjects;
  final String userId;
  final void Function(List<ProjectModel>) onChanged;

  const DynamicProjectsSection({
    super.key,
    required this.initialProjects,
    required this.userId,
    required this.onChanged,
  });

  @override
  State<DynamicProjectsSection> createState() => _DynamicProjectsSectionState();
}

class _DynamicProjectsSectionState extends State<DynamicProjectsSection> {
  late List<ProjectModel> _projects;

  @override
  void initState() {
    super.initState();
    _projects = List.from(widget.initialProjects);
  }

  void _addProject() {
    setState(() {
      _projects.add(ProjectModel(id: DateTime.now().toIso8601String(), userId: widget.userId, title: ''));
    });
    widget.onChanged(_projects);
  }

  void _removeProject(int index) {
    setState(() {
      _projects.removeAt(index);
    });
    widget.onChanged(_projects);
  }

  void _updateProject(int index, {String? title, String? url}) {
    _projects[index] = _projects[index].copyWith(
      title: title ?? _projects[index].title,
      url: url ?? _projects[index].url,
    );
    widget.onChanged(_projects);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('PROJECTS', style: TextStyle(color: _C.textMid, fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1.5)),
        const SizedBox(height: 16),
        ..._projects.asMap().entries.map((entry) {
          final index = entry.key;
          final project = entry.value;
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _C.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: _C.border),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Project ${index + 1}', style: const TextStyle(color: _C.textHi, fontWeight: FontWeight.w600)),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.redAccent, size: 20),
                      onPressed: () => _removeProject(index),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextFormField(
                  initialValue: project.title,
                  style: const TextStyle(color: _C.textHi),
                  onChanged: (val) => _updateProject(index, title: val),
                  validator: (val) => val == null || val.trim().isEmpty ? 'Required' : null,
                  decoration: InputDecoration(
                    hintText: 'Project Title',
                    hintStyle: const TextStyle(color: _C.textMid),
                    isDense: true,
                    enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: _C.border)),
                    focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: _C.textHi)),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  initialValue: project.url,
                  style: const TextStyle(color: _C.textHi),
                  onChanged: (val) => _updateProject(index, url: val),
                  decoration: InputDecoration(
                    hintText: 'https://...',
                    hintStyle: const TextStyle(color: _C.textMid),
                    isDense: true,
                    enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: _C.border)),
                    focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: _C.textHi)),
                  ),
                ),
              ],
            ),
          );
        }),
        TextButton.icon(
          onPressed: _addProject,
          icon: const Icon(Icons.add, color: _C.textHi),
          label: const Text('Add Project', style: TextStyle(color: _C.textHi)),
        ),
      ],
    );
  }
}
