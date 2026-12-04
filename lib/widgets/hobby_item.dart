import 'package:flutter/material.dart';

class HobbyItem extends StatelessWidget {
  final String label;
  const HobbyItem(this.label, {super.key});

  static IconData iconFor(String h) {
    final t = h.toLowerCase();
    if (t.contains('cod') || t.contains('program')) return Icons.code_rounded;
    if (t.contains('musik') || t.contains('gitar')) return Icons.music_note_rounded;
    if (t.contains('game')) return Icons.sports_esports_rounded;
    if (t.contains('baca') || t.contains('buku')) return Icons.menu_book_rounded;
    if (t.contains('futsal') || t.contains('bola') || t.contains('olahraga')) return Icons.sports_soccer_rounded;
    if (t.contains('foto')) return Icons.camera_alt_rounded;
    if (t.contains('travel') || t.contains('jalan')) return Icons.flight_takeoff_rounded;
    if (t.contains('film') || t.contains('nonton')) return Icons.movie_rounded;
    return Icons.star_rounded;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [cs.primary.withOpacity(.18), cs.tertiary.withOpacity(.10)],
        ),
        border: Border.all(color: cs.primary.withOpacity(.25)),
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(iconFor(label), size: 30, color: cs.primary),
        const SizedBox(height: 8),
        Text(label, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5)),
      ]),
    );
  }
}
