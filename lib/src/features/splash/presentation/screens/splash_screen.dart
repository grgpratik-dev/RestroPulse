import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:restropulse/gen/assets.gen.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/splash/presentation/widgets/splash_pulse_painter.dart';

/// Shown while the app works out where to go (the router leaves it as soon
/// as the session knows). Deep green, the logo on a white tile, and a
/// saffron heartbeat running through it. Still when animations are off.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  static const _tileSize = 112.0;

  late final _entrance = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 750),
  );
  late final _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  );
  bool? _animationsDisabled;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disabled = MediaQuery.disableAnimationsOf(context);
    if (_animationsDisabled == disabled) return;
    _animationsDisabled = disabled;
    if (disabled) {
      _entrance.value = 1;
      _pulse.stop();
    } else {
      _entrance.forward();
      _pulse.repeat();
    }
  }

  @override
  void dispose() {
    _entrance.dispose();
    _pulse.dispose();
    super.dispose();
  }

  /// Fade and lift in over [begin]–[end] of the entrance.
  Widget _reveal(Widget child, double begin, double end) {
    final curve = CurvedAnimation(
      parent: _entrance,
      curve: Interval(begin, end, curve: Curves.easeOutCubic),
    );
    return FadeTransition(
      opacity: curve,
      child: SlideTransition(
        position: Tween(
          begin: const Offset(0, 0.4),
          end: Offset.zero,
        ).animate(curve),
        child: child,
      ),
    );
  }

  /// A quick 1 → 1.07 → 1 beat when the pulse passes behind the logo.
  double _beatScale(double value) {
    const rise = 0.05;
    const fall = 0.14;
    final t = value - splashBeatAt;
    if (t < 0 || t > rise + fall) return 1;
    if (t < rise) return 1 + 0.07 * Curves.easeOut.transform(t / rise);
    return 1 + 0.07 * (1 - Curves.easeInOut.transform((t - rise) / fall));
  }

  @override
  Widget build(BuildContext context) {
    final still = _animationsDisabled ?? false;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.brandDeep,
        body: Stack(
          fit: StackFit.expand,
          children: [
            const _Backdrop(),
            SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Spacer(),
                  SizedBox(
                    height: 220,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Positioned.fill(
                          child: RepaintBoundary(
                            child: CustomPaint(
                              key: const ValueKey('splash-pulse'),
                              painter: SplashPulsePainter(
                                progress: still ? null : _pulse,
                                ringRadius: _tileSize / 2,
                              ),
                            ),
                          ),
                        ),
                        ScaleTransition(
                          scale: CurvedAnimation(
                            parent: _entrance,
                            curve: const Interval(
                              0,
                              0.7,
                              curve: Curves.easeOutBack,
                            ),
                          ).drive(Tween(begin: 0.8, end: 1)),
                          child: FadeTransition(
                            opacity: CurvedAnimation(
                              parent: _entrance,
                              curve: const Interval(0, 0.4),
                            ),
                            child: AnimatedBuilder(
                              animation: _pulse,
                              builder: (context, child) => Transform.scale(
                                key: const ValueKey('splash-logo-beat'),
                                scale: still ? 1 : _beatScale(_pulse.value),
                                child: child,
                              ),
                              child: const _LogoTile(size: _tileSize),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.spaceMd),
                  _reveal(
                    Text.rich(
                      textAlign: TextAlign.center,
                      const TextSpan(
                        text: 'Restro',
                        children: [
                          TextSpan(
                            text: 'Pulse',
                            style: TextStyle(color: AppColors.saffron),
                          ),
                        ],
                      ),
                      semanticsLabel: 'RestroPulse',
                      style: AppTypography.headlineLarge.copyWith(
                        color: AppColors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.8,
                      ),
                    ),
                    0.25,
                    0.85,
                  ),
                  const SizedBox(height: AppSpacing.spaceXs),
                  _reveal(
                    Text(
                      'See how your restaurant is really doing',
                      textAlign: TextAlign.center,
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.onBrandMuted,
                      ),
                    ),
                    0.4,
                    1,
                  ),
                  const Spacer(),
                  _reveal(
                    Text(
                      textAlign: TextAlign.center,
                      'SALES  ·  COSTS  ·  MENU  ·  INSIGHTS',
                      style: AppTypography.eyebrow.copyWith(
                        color: AppColors.onBrandMuted.withValues(alpha: 0.7),
                        letterSpacing: 1.6,
                      ),
                    ),
                    0.55,
                    1,
                  ),
                  const SizedBox(height: AppSpacing.spaceLg),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The app logo on a white rounded tile, like a home-screen icon.
class _LogoTile extends StatelessWidget {
  const _LogoTile({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.hero),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.22),
            blurRadius: 32,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: ExcludeSemantics(
        child: Image.asset(
          Assets.logo.applogo.path,
          key: const ValueKey('splash-logo'),
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

/// Deep green with a warm saffron glow up top and a mint one below.
class _Backdrop extends StatelessWidget {
  const _Backdrop();

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.brand, AppColors.brandDeep],
            ),
          ),
        ),
        _glow(const Alignment(1.1, -0.95), AppColors.saffron, 0.22),
        _glow(const Alignment(-1.2, 0.9), AppColors.brandLight, 0.2),
      ],
    );
  }

  Widget _glow(Alignment centre, Color color, double alpha) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: centre,
          radius: 0.9,
          colors: [
            color.withValues(alpha: alpha),
            color.withValues(alpha: 0),
          ],
        ),
      ),
    );
  }
}
