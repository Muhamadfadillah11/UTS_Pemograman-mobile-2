import 'package:flutter/material.dart';
import '../models/profile.dart';

class SkillItem extends StatelessWidget {
  final Skill skill;
  const SkillItem(this.skill, {super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Column(children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(skill.nama, style: const TextStyle(fontWeight: FontWeight.w600)),
          Text('${(skill.level * 100).round()}%',
              style: TextStyle(color: cs.primary, fontWeight: FontWeight.w700)),
        ]),
        const SizedBox(height: 6),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: skill.level),
          duration: const Duration(milliseconds: 1100),
          curve: Curves.easeOutCubic,
          builder: (_, v, __) => ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: v,
              minHeight: 10,
              backgroundColor: cs.primary.withOpacity(.12),
              color: cs.primary,
            ),
          ),
        ),
      ]),
    );
  }
}
