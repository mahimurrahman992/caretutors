import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/routes/reveal_route.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import 'pressable_scale.dart';

enum _MorphState { idle, loading, done }

class MorphButton extends StatefulWidget {
  const MorphButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.backgroundColor,
    this.foregroundColor,
    this.enabled = true,
    this.nextPage,
    this.clearStack = false,
  });

  final String label;
  final Future<bool> Function() onPressed;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool enabled;
  final Widget Function()? nextPage;
  final bool clearStack;

  @override
  State<MorphButton> createState() => _MorphButtonState();
}

class _MorphButtonState extends State<MorphButton> {
  _MorphState _state = _MorphState.idle;

  Future<void> _handleTap() async {
    if (_state != _MorphState.idle || !widget.enabled) return;
    setState(() => _state = _MorphState.loading);

    final results = await Future.wait([
      widget.onPressed(),
      Future.delayed(const Duration(milliseconds: 650), () => true),
    ]);
    if (!mounted) return;

    if (!results.first) {
      setState(() => _state = _MorphState.idle);
      return;
    }

    if (widget.nextPage != null) {
      _openNextPage();
      return;
    }

    setState(() => _state = _MorphState.done);
    await Future.delayed(const Duration(milliseconds: 900));
    if (mounted) setState(() => _state = _MorphState.idle);
  }

  void _openNextPage() {
    final box = context.findRenderObject() as RenderBox;
    final center = box.localToGlobal(box.size.center(Offset.zero));
    final route = RevealRoute(page: widget.nextPage!(), center: center, startRadius: box.size.height / 2);
    final navigator = Navigator.of(context);

    if (widget.clearStack) {
      navigator.pushAndRemoveUntil(route, (existingRoute) => existingRoute.isFirst);
    } else {
      navigator.push(route);
    }

    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) setState(() => _state = _MorphState.idle);
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = 56.h;
    final isCollapsed = _state != _MorphState.idle;
    final foreground = widget.foregroundColor ?? AppColors.background(context);
    final background = !widget.enabled
        ? AppColors.muted(context).withValues(alpha: 0.35)
        : _state == _MorphState.done
            ? AppColors.success
            : widget.backgroundColor ?? AppColors.text(context);

    final Widget content = switch (_state) {
      _MorphState.loading => SizedBox(
          key: const ValueKey('loading'),
          width: 22.r,
          height: 22.r,
          child: CircularProgressIndicator(strokeWidth: 2.4, color: foreground),
        ),
      _MorphState.done => Icon(Icons.check_rounded, key: const ValueKey('done'), color: AppColors.white, size: 26.sp),
      _MorphState.idle => FittedBox(
          key: const ValueKey('idle'),
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, color: foreground, size: 20.sp),
                SizedBox(width: 8.w),
              ],
              AppText.button(widget.label, color: foreground),
            ],
          ),
        ),
    };

    return LayoutBuilder(
      builder: (context, constraints) => Center(
        heightFactor: 1,
        child: PressableScale(
          onTap: widget.enabled ? _handleTap : null,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 450),
            curve: Curves.easeInOutCubic,
            width: isCollapsed ? height : constraints.maxWidth,
            height: height,
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: isCollapsed ? 0 : 20.w),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(height / 2),
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: ScaleTransition(scale: animation, child: child),
              ),
              child: content,
            ),
          ),
        ),
      ),
    );
  }
}
