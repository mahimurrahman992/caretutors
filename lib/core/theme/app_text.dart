import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/price_format.dart';
import 'app_colors.dart';

class AppText {
  AppText._();

  static const String sansFont = 'Manrope';
  static const String serifFont = 'InstrumentSerif';

  static TextStyle style({
    double size = 14,
    FontWeight weight = FontWeight.w500,
    Color? color,
    bool serif = false,
    bool italic = false,
    double? height,
    double? letterSpacing,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontFamily: serif ? serifFont : sansFont,
      fontSize: size.sp,
      fontWeight: weight,
      fontVariations: serif ? null : [FontVariation('wght', weight.value.toDouble())],
      fontStyle: italic ? FontStyle.italic : FontStyle.normal,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
      decoration: decoration,
      decorationColor: color,
    );
  }

  static Widget appBarTitle(
    String text, {
    Color? color,
    double size = 28,
    FontWeight weight = FontWeight.w400,
  }) {
    return _build(text, size: size, weight: weight, color: color, serif: true, maxLines: 1);
  }

  static Widget heading(
    String text, {
    Color? color,
    double size = 30,
    FontWeight weight = FontWeight.w400,
    bool italic = false,
    int? maxLines,
    TextAlign? align,
  }) {
    return _build(
      text,
      size: size,
      weight: weight,
      color: color,
      serif: true,
      italic: italic,
      height: 1.1,
      maxLines: maxLines,
      align: align,
    );
  }

  static Widget title(
    String text, {
    Color? color,
    double size = 16,
    FontWeight weight = FontWeight.w700,
    int? maxLines,
    TextAlign? align,
  }) {
    return _build(text, size: size, weight: weight, color: color, height: 1.3, maxLines: maxLines, align: align);
  }

  static Widget body(
    String text, {
    Color? color,
    double size = 14,
    FontWeight weight = FontWeight.w500,
    double height = 1.6,
    int? maxLines,
    TextAlign? align,
  }) {
    return _build(text, size: size, weight: weight, color: color, height: height, maxLines: maxLines, align: align);
  }

  static Widget caption(
    String text, {
    Color? color,
    double size = 12,
    FontWeight weight = FontWeight.w600,
    int? maxLines,
    TextAlign? align,
  }) {
    return _build(text, size: size, weight: weight, color: color, muted: true, maxLines: maxLines, align: align);
  }

  static Widget label(
    String text, {
    Color? color,
    double size = 11,
    FontWeight weight = FontWeight.w800,
    double letterSpacing = 1.4,
  }) {
    return _build(
      text.toUpperCase(),
      size: size,
      weight: weight,
      color: color,
      muted: true,
      letterSpacing: letterSpacing,
      maxLines: 1,
    );
  }

  static Widget button(
    String text, {
    Color? color,
    double size = 15,
    FontWeight weight = FontWeight.w700,
  }) {
    return _build(text, size: size, weight: weight, color: color, letterSpacing: 0.2, maxLines: 1);
  }

  static Widget price(
    num value, {
    Color? color,
    double size = 22,
    FontWeight weight = FontWeight.w400,
  }) {
    return _build(value.asPrice, size: size, weight: weight, color: color, serif: true, maxLines: 1);
  }

  static Widget oldPrice(
    num value, {
    Color? color,
    double size = 12,
    FontWeight weight = FontWeight.w600,
  }) {
    return _build(
      value.asPrice,
      size: size,
      weight: weight,
      color: color,
      muted: true,
      decoration: TextDecoration.lineThrough,
      maxLines: 1,
    );
  }

  static Widget _build(
    String text, {
    required double size,
    required FontWeight weight,
    Color? color,
    bool muted = false,
    bool serif = false,
    bool italic = false,
    double? height,
    double? letterSpacing,
    TextDecoration? decoration,
    int? maxLines,
    TextAlign? align,
  }) {
    return Builder(
      builder: (context) {
        final textColor = color ?? (muted ? AppColors.muted(context) : AppColors.text(context));
        return Text(
          text,
          maxLines: maxLines,
          overflow: maxLines == null ? null : TextOverflow.ellipsis,
          textAlign: align,
          style: style(
            size: size,
            weight: weight,
            color: textColor,
            serif: serif,
            italic: italic,
            height: height,
            letterSpacing: letterSpacing,
            decoration: decoration,
          ),
        );
      },
    );
  }
}
