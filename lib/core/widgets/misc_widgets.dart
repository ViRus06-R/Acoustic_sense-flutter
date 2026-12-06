import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../domain/health_rules.dart';
import '../theme/app_theme.dart';

/// Wi-Fi signal bars with the bucket name as text.
class RssiIndicator extends StatelessWidget {
  const RssiIndicator(this.rssi, {super.key, this.showLabel = true});
  final int rssi;
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    final b = rssiBucket(rssi);
    final color = switch (b) {
      RssiBucket.excellent || RssiBucket.good => AppColors.success,
      RssiBucket.fair => AppColors.warning,
      RssiBucket.weak => AppColors.danger,
    };
    return Semantics(
      label: 'Wi-Fi signal ${b.label}, $rssi dBm',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 18,
            height: 14,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (var i = 1; i <= 4; i++)
                  Container(
                    width: 3,
                    height: 3.5 * i,
                    decoration: BoxDecoration(
                      color: i <= b.bars ? color : AppColors.border,
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
              ],
            ),
          ),
          if (showLabel) ...[
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                '${b.label} · $rssi dBm',
                style: AppText.caption,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Briefly flashes a teal background when [value] changes (live updates).
class FlashOnChange<T> extends StatefulWidget {
  const FlashOnChange({super.key, required this.value, required this.child});
  final T value;
  final Widget child;

  @override
  State<FlashOnChange<T>> createState() => _FlashOnChangeState<T>();
}

class _FlashOnChangeState<T> extends State<FlashOnChange<T>> {
  bool _flash = false;
  Timer? _timer;

  @override
  void didUpdateWidget(covariant FlashOnChange<T> old) {
    super.didUpdateWidget(old);
    if (old.value != widget.value) {
      setState(() => _flash = true);
      _timer?.cancel();
      _timer = Timer(const Duration(milliseconds: 700), () {
        if (mounted) setState(() => _flash = false);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 300),
    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
    decoration: BoxDecoration(
      color: _flash ? AppColors.tealLight : const Color(0x00FFFFFF),
      borderRadius: BorderRadius.circular(6),
    ),
    child: widget.child,
  );
}

/// Red error box used on forms.
class ErrorBox extends StatelessWidget {
  const ErrorBox(this.message, {super.key, this.tone = Tone.danger});
  final String message;
  final Tone tone;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: tone.background,
        borderRadius: BorderRadius.circular(AppRadii.input),
        border: Border.all(color: tone.color.withValues(alpha: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            tone == Tone.danger
                ? Icons.error_outline_rounded
                : Icons.info_outline_rounded,
            color: tone.textColor,
            size: 20,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              message,
              style: AppText.body.copyWith(color: tone.textColor),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Pill that tells the user offline changes are waiting to sync.
class PendingSyncChip extends StatelessWidget {
  const PendingSyncChip({super.key, this.label = 'Pending sync'});
  final String label;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.warningLight,
        borderRadius: BorderRadius.circular(AppRadii.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.cloud_upload_outlined,
            size: 13,
            color: AppColors.warningDark,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppText.label.copyWith(
              color: AppColors.warningDark,
              fontSize: 11,
            ),
          ),
        ],
      ),
    ),
  );
}

/// Brand mark: concentric sound waves.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 56, this.light = false});
  final double size;
  final bool light;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Acoustic Sense',
    image: true,
    child: Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: light ? AppColors.white : AppColors.navy,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: CustomPaint(painter: _WavePainter(light: light)),
    ),
  );
}

class _WavePainter extends CustomPainter {
  _WavePainter({required this.light});
  final bool light;

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width * 0.32, size.height / 2);
    final dot = Paint()..color = AppColors.teal;
    canvas.drawCircle(c, size.width * 0.07, dot);
    for (var i = 1; i <= 3; i++) {
      final p = Paint()
        ..color = (light ? AppColors.navy : AppColors.white).withValues(
          alpha: 1 - i * 0.22,
        )
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = size.width * 0.055;
      final r = size.width * (0.12 + i * 0.12);
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: r),
        -0.9,
        1.8,
        false,
        p,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WavePainter old) => old.light != light;
}

/// Avatar with initials.
class InitialsAvatar extends StatelessWidget {
  const InitialsAvatar(this.initials, {super.key, this.size = 36});
  final String initials;
  final double size;

  @override
  Widget build(BuildContext context) => CircleAvatar(
    radius: size / 2,
    backgroundColor: AppColors.teal,
    child: Text(
      initials,
      style: AppText.label.copyWith(
        color: AppColors.white,
        fontSize: size * 0.36,
      ),
    ),
  );
}
