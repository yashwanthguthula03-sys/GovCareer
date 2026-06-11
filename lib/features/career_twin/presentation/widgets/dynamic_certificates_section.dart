import 'package:flutter/material.dart';
import '../../data/models/certificate_model.dart';

abstract final class _C {
  static const Color surface    = Color(0xFF1A1A1A);
  static const Color border     = Color(0xFF2A2A2A);
  static const Color textHi     = Color(0xFFFFFFFF);
  static const Color textMid    = Color(0xFFA0A0A0);
}

class DynamicCertificatesSection extends StatefulWidget {
  final List<CertificateModel> initialCertificates;
  final String userId;
  final void Function(List<CertificateModel>) onChanged;

  const DynamicCertificatesSection({
    super.key,
    required this.initialCertificates,
    required this.userId,
    required this.onChanged,
  });

  @override
  State<DynamicCertificatesSection> createState() => _DynamicCertificatesSectionState();
}

class _DynamicCertificatesSectionState extends State<DynamicCertificatesSection> {
  late List<CertificateModel> _certificates;

  @override
  void initState() {
    super.initState();
    _certificates = List.from(widget.initialCertificates);
  }

  void _addCertificate() {
    setState(() {
      _certificates.add(CertificateModel(id: DateTime.now().toIso8601String(), userId: widget.userId, name: ''));
    });
    widget.onChanged(_certificates);
  }

  void _removeCertificate(int index) {
    setState(() {
      _certificates.removeAt(index);
    });
    widget.onChanged(_certificates);
  }

  void _updateCertificate(int index, {String? name, String? issuer}) {
    _certificates[index] = _certificates[index].copyWith(
      name: name ?? _certificates[index].name,
      issuer: issuer ?? _certificates[index].issuer,
    );
    widget.onChanged(_certificates);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('CERTIFICATES', style: TextStyle(color: _C.textMid, fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1.5)),
        const SizedBox(height: 16),
        ..._certificates.asMap().entries.map((entry) {
          final index = entry.key;
          final cert = entry.value;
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
                    Text('Certificate ${index + 1}', style: const TextStyle(color: _C.textHi, fontWeight: FontWeight.w600)),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.redAccent, size: 20),
                      onPressed: () => _removeCertificate(index),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextFormField(
                  initialValue: cert.name,
                  style: const TextStyle(color: _C.textHi),
                  onChanged: (val) => _updateCertificate(index, name: val),
                  validator: (val) => val == null || val.trim().isEmpty ? 'Required' : null,
                  decoration: InputDecoration(
                    hintText: 'Certificate Name',
                    hintStyle: const TextStyle(color: _C.textMid),
                    isDense: true,
                    enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: _C.border)),
                    focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: _C.textHi)),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  initialValue: cert.issuer,
                  style: const TextStyle(color: _C.textHi),
                  onChanged: (val) => _updateCertificate(index, issuer: val),
                  decoration: InputDecoration(
                    hintText: 'Issuer (e.g. Google, AWS)',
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
          onPressed: _addCertificate,
          icon: const Icon(Icons.add, color: _C.textHi),
          label: const Text('Add Certificate', style: TextStyle(color: _C.textHi)),
        ),
      ],
    );
  }
}
