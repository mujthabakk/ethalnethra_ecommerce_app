import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Filter popup with chip options. Single-select returns the picked index;
/// multi-select returns the picked set. Null when dismissed.
Future<Set<int>?> showChipFilterSheet(
  BuildContext context, {
  required String title,
  required List<String> options,
  Set<int> selected = const {},
  bool multi = false,
  Color accent = const Color(0xFF0E5A03),
}) {
  var picked = {...selected};
  return showModalBottomSheet<Set<int>>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (sheet) => StatefulBuilder(
      builder: (sheet, set) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (multi)
                    TextButton(
                      onPressed: () => set(() => picked = {}),
                      child: const Text('Clear'),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              if (options.isEmpty)
                Text(
                  'No filters available right now.',
                  style: GoogleFonts.poppins(color: Colors.black54),
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (var i = 0; i < options.length; i++)
                      ChoiceChip(
                        label: Text(options[i]),
                        selected: picked.contains(i),
                        selectedColor: accent.withValues(alpha: 0.18),
                        onSelected: (_) => set(() {
                          if (multi) {
                            if (!picked.remove(i)) picked.add(i);
                          } else {
                            picked = {i};
                          }
                        }),
                      ),
                  ],
                ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accent,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => Navigator.of(sheet).pop(picked),
                  child: const Text('Apply'),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
