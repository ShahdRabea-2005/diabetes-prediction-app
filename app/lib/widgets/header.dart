import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final p = Path()..lineTo(0, size.height - 30);
    p.quadraticBezierTo(size.width * 0.25, size.height + 10,
        size.width * 0.55, size.height - 25);
    p.quadraticBezierTo(
        size.width * 0.8, size.height - 50, size.width, size.height - 15);
    p.lineTo(size.width, 0);
    p.close();
    return p;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> old) => false;
}

class AppHeader extends StatelessWidget {
  final String? subtitle;
  final bool showNav;
  final double height;
  const AppHeader(
      {super.key, this.subtitle, this.showNav = false, this.height = 190});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: WaveClipper(),
      child: Container(
        height: height,
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primaryDark, AppColors.primary],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              if (showNav) ...[
                Positioned(
                  left: 12,
                  top: 8,
                  child: _roundBtn(Icons.arrow_back_ios_new,
                      () => Navigator.of(context).maybePop()),
                ),
                Positioned(
                  right: 12,
                  top: 8,
                  child: _roundBtn(Icons.home, () {
                    Navigator.of(context).popUntil((r) => r.isFirst);
                  }),
                ),
              ],
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.favorite_border,
                          color: Colors.white, size: 64),
                      const SizedBox(width: 10),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Diabetes\nPrediction',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  height: 1.1,
                                  fontWeight: FontWeight.bold)),
                          if (subtitle != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(subtitle!,
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 13)),
                            ),
                        ],
                      ),
                    ],
                  )),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _roundBtn(IconData icon, VoidCallback onTap) => InkWell(
        onTap: onTap,
        child: CircleAvatar(
          radius: 20,
          backgroundColor: Colors.white,
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
      );
}
