import 'package:flutter/material.dart';

class BandCard extends StatelessWidget {
  final String band;
  final List<String> lagu;
  const BandCard({super.key, required this.band, required this.lagu});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0B0B0B), Color(0xFF2B2B2B)],
        ),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 16, offset: Offset(0, 8))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: const [
          Icon(Icons.graphic_eq_rounded, color: Colors.white70, size: 18),
          SizedBox(width: 8),
          Text('BAND FAVORIT',
              style: TextStyle(color: Colors.white60, fontSize: 12, letterSpacing: 3)),
        ]),
        const SizedBox(height: 10),
        Text(band.toUpperCase(),
            style: const TextStyle(
                color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800, letterSpacing: 3)),
        const Divider(color: Colors.white24, height: 28),
        for (var i = 0; i < lagu.length; i++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(children: [
              Text('${i + 1}'.padLeft(2, '0'),
                  style: const TextStyle(color: Colors.white38, fontWeight: FontWeight.w700)),
              const SizedBox(width: 14),
              Expanded(child: Text(lagu[i], style: const TextStyle(color: Colors.white, fontSize: 15))),
              const Icon(Icons.play_circle_outline_rounded, color: Colors.white54, size: 20),
            ]),
          ),
      ]),
    );
  }
}
