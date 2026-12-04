import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/theme_cubit.dart';
import '../models/profile.dart';
import '../widgets/band_card.dart';
import '../widgets/fade_slide.dart';
import '../widgets/hobby_item.dart';
import '../widgets/info_card.dart';
import '../widgets/section_title.dart';
import '../widgets/skill_item.dart';

class ProfilPage extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;
  const ProfilPage({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  // TODO: ganti dengan data dirimu sendiri
  final Profile _p = Profile(
    nama: 'Muhamad Fadillah Suhada',
    nim: '24552011018',
    jurusan: 'Teknik Informatika',
    email: 'justfadillah123@gmail.com',
    telepon: '0812-3456-7890',
    foto: 'assets/images/foto.jpg',
    bio: 'LEBIH BESAR PASAK DARIPADA TIANG.',
    hobi: ['Coding', 'Musik', 'Gaming', 'Membaca', 'Futsal', 'Fotografi'],
    band: 'Arctic Monkeys',
    lagu: ['Knee socks', 'R U Mine?', '505'],
    skill: const [
      Skill('Flutter & Dart', .85),
      Skill('UI/UX Design', .70),
      Skill('C#', .60),
      Skill('Java', .75),
    ],
  );

  static const _palet = [
    Color(0xFF6C5CE7), Color(0xFF00B894), Color(0xFFE17055), Color(0xFF0984E3), Color(0xFFE84393),
  ];

  Widget _anim(int i, Widget child) => FadeSlide(delayMs: i * 150, child: child);

  void _salin(String label, String value) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text('$label disalin ke clipboard'),
      ));
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final infos = [
      (Icons.school_rounded, 'Jurusan', _p.jurusan, false),
      (Icons.email_rounded, 'Email', _p.email, true),
      (Icons.phone_rounded, 'Telepon', _p.telepon, true),
    ];
    final cols = MediaQuery.of(context).size.width > 520 ? 4 : 3;

    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(children: [
              _header(cs),
              const SizedBox(height: 68),
              _anim(0, Column(children: [
                Text(_p.nama, style: tt.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text('NIM ${_p.nim}', style: tt.bodyMedium?.copyWith(color: cs.outline)),
                const SizedBox(height: 10),
                ActionChip(
                  avatar: Icon(Icons.verified_rounded, size: 18, color: cs.primary),
                  label: Text('${_p.status.label}  •  ketuk untuk ganti'),
                  onPressed: () => setState(_p.rotasiStatus),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(32, 14, 32, 0),
                  child: Text(_p.bio, textAlign: TextAlign.center, style: tt.bodyMedium),
                ),
              ])),
              const SizedBox(height: 18),
              _anim(1, Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(children: [
                  _stat('${_p.skill.length}', 'Skill'),
                  _stat('${_p.hobi.length}', 'Hobi'),
                  _stat('${(_p.rataRataSkill * 100).round()}%', 'Rata-rata'),
                ]),
              )),
              _anim(2, Column(children: [
                const SectionTitle('Informasi & Kontak', Icons.badge_rounded),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: infos.length,
                  itemBuilder: (_, i) {
                    final (icon, label, value, bisaSalin) = infos[i];
                    return InfoCard(
                      icon: icon,
                      label: label,
                      value: value,
                      onTap: bisaSalin ? () => _salin(label, value) : null,
                    );
                  },
                ),
              ])),
              _anim(3, Column(children: [
                const SectionTitle('Hobi', Icons.favorite_rounded),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _p.hobi.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: cols,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                  ),
                  itemBuilder: (_, i) => HobbyItem(_p.hobi[i]),
                ),
              ])),
              _anim(4, Column(children: [
                const SectionTitle('Skill', Icons.bolt_rounded),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _p.skill.length,
                  itemBuilder: (_, i) => SkillItem(_p.skill[i]),
                ),
              ])),
              _anim(5, Column(children: [
                const SectionTitle('Band Favorit', Icons.music_note_rounded),
                BandCard(band: _p.band, lagu: _p.lagu),
              ])),
              _anim(6, Column(children: [
                const SectionTitle('Warna Tema', Icons.palette_rounded),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: _palet.map(_swatch).toList(),
                ),
              ])),
              const SizedBox(height: 40),
              Text('Dibuat dengan Flutter 💙', style: tt.bodySmall?.copyWith(color: cs.outline)),
              const SizedBox(height: 24),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _header(ColorScheme cs) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomCenter,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(bottom: Radius.circular(44)),
          child: Container(
            height: 210,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/header_arctic.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        Positioned(
          top: 0, left: 20, right: 8,
          child: SafeArea(
            child: Row(children: [
              const Text('Profil Saya',
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
              const Spacer(),
              IconButton(
                tooltip: 'Ganti mode terang/gelap',
                onPressed: widget.onToggleTheme,
                icon: Icon(widget.isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                    color: Colors.white),
              ),
            ]),
          ),
        ),
        Positioned(bottom: -60, child: _avatar(cs)),
      ],
    );
  }

  Widget _bubble(double s) => Container(
        width: s, height: s,
        decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(.12)),
      );

  Widget _avatar(ColorScheme cs) {
    return Container(
      width: 120, height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Theme.of(context).scaffoldBackgroundColor, width: 5),
        boxShadow: [BoxShadow(color: cs.primary.withOpacity(.4), blurRadius: 24, offset: const Offset(0, 10))],
      ),
      child: ClipOval(
        child: Image.asset(
          _p.foto,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            color: cs.primaryContainer,
            alignment: Alignment.center,
            child: Text(_p.inisial,
                style: TextStyle(fontSize: 38, fontWeight: FontWeight.w800, color: cs.onPrimaryContainer)),
          ),
        ),
      ),
    );
  }

  Widget _stat(String value, String label) {
    final cs = Theme.of(context).colorScheme;
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: cs.surfaceContainerHighest.withOpacity(.5),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(children: [
          Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: cs.primary)),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ]),
      ),
    );
  }

  Widget _swatch(Color c) {
    final selected = c.value == context.watch<ThemeCubit>().state.value;
    return GestureDetector(
      onTap: () => context.read<ThemeCubit>().setSeed(c),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.symmetric(horizontal: 6),
        width: selected ? 46 : 38,
        height: selected ? 46 : 38,
        decoration: BoxDecoration(
          color: c,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: selected ? 3 : 0),
          boxShadow: [if (selected) BoxShadow(color: c.withOpacity(.5), blurRadius: 12)],
        ),
        child: selected ? const Icon(Icons.check, color: Colors.white, size: 20) : null,
      ),
    );
  }
}
