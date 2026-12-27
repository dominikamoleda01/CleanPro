import 'package:material_ui/material_ui.dart';

/// Kremowy symbol „K” w kremowym kwadracie, odwzorowany z logo Czysta Pasja.
/// Rysowany wektorowo (CustomPainter), dzięki czemu pozostaje ostry na każdym
/// ekranie i nie wymaga dodatkowych zasobów graficznych.
class CzystaPasjaMark extends StatelessWidget {
  const CzystaPasjaMark({super.key, this.size = 26});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: const _CzystaPasjaMarkPainter()),
    );
  }
}

class _CzystaPasjaMarkPainter extends CustomPainter {
  const _CzystaPasjaMarkPainter();

  // Kremowy odcień z logo (średnia próbka z załączonej grafiki: 246, 245, 245).
  static const Color _cream = Color(0xFFF6F5F5);

  @override
  void paint(Canvas canvas, Size size) {
    final double s = size.shortestSide;
    canvas.translate((size.width - s) / 2, (size.height - s) / 2);

    final Paint paint = Paint()
      ..color = _cream
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Kremowa ramka kwadratu (wnętrze pozostaje przezroczyste, więc widać
    // bordowe tło nagłówka).
    final Path frame = Path()
      ..addRect(Offset.zero & Size(s, s))
      ..addRect(Rect.fromLTWH(s * 0.09, s * 0.09, s * 0.82, s * 0.82))
      ..fillType = PathFillType.evenOdd;
    canvas.drawPath(frame, paint);

    // Litera „K” – proporcje odwzorowane z logo Czysta Pasja.
    final Path letterK = Path()
      // pionowy trzon
      ..addRect(Rect.fromLTRB(s * 0.35, s * 0.33, s * 0.425, s * 0.69))
      // górne ramię
      ..moveTo(s * 0.575, s * 0.328)
      ..lineTo(s * 0.655, s * 0.328)
      ..lineTo(s * 0.505, s * 0.495)
      ..lineTo(s * 0.415, s * 0.495)
      ..close()
      // dolne ramię
      ..moveTo(s * 0.415, s * 0.495)
      ..lineTo(s * 0.505, s * 0.495)
      ..lineTo(s * 0.67, s * 0.69)
      ..lineTo(s * 0.575, s * 0.69)
      ..close();
    canvas.drawPath(letterK, paint);
  }

  @override
  bool shouldRepaint(covariant _CzystaPasjaMarkPainter oldDelegate) => false;
}
