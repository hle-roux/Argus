import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';

/// Étiquette `mx-tag`, variante Ink (libellé de champ).
class ArgusTag extends StatelessWidget {
  const ArgusTag({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ArgusColors.ink,
      padding: const EdgeInsets.symmetric(
        horizontal: ArgusSpace.s2,
        vertical: 2,
      ),
      child: Text(
        label.toUpperCase(),
        style: ArgusText.caption.copyWith(color: ArgusColors.phosphor),
      ),
    );
  }
}

/// Surface sur laquelle est posé le champ (variantes Figma Signal / Dark).
enum ArgusFieldSurface { signal, dark }

/// Champ `mx-field` : libellé en [ArgusTag] au-dessus d'un bloc de 44px.
/// - Signal : fond `signalDeep`, texte, curseur et contour de focus ink.
/// - Dark : fond `bg300`, texte phosphor, contour de focus signal.
class ArgusField extends StatelessWidget {
  const ArgusField({
    super.key,
    required this.label,
    this.surface = ArgusFieldSurface.signal,
    this.controller,
    this.hint,
    this.obscureText = false,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
  });

  final String label;
  final ArgusFieldSurface surface;
  final TextEditingController? controller;
  final String? hint;
  final bool obscureText;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  static const _border = OutlineInputBorder(
    borderRadius: BorderRadius.zero,
    borderSide: BorderSide.none,
  );

  @override
  Widget build(BuildContext context) {
    final isDark = surface == ArgusFieldSurface.dark;
    final textColor = isDark ? ArgusColors.phosphor : ArgusColors.ink;
    final valueStyle = ArgusText.dataMd.copyWith(color: textColor);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        ArgusTag(label: label),
        TextField(
          controller: controller,
          obscureText: obscureText,
          obscuringCharacter: '•',
          textInputAction: textInputAction,
          onChanged: onChanged,
          onSubmitted: onSubmitted,
          autocorrect: false,
          enableSuggestions: false,
          textCapitalization: TextCapitalization.characters,
          inputFormatters: [_UpperCaseFormatter()],
          style: valueStyle,
          cursorColor: textColor,
          cursorWidth: 9,
          cursorHeight: 16,
          cursorRadius: Radius.zero,
          decoration: InputDecoration(
            hintText: hint?.toUpperCase(),
            hintStyle: valueStyle.copyWith(
              color: isDark
                  ? ArgusColors.phosphorDim
                  : ArgusColors.ink.withValues(alpha: 0.6),
            ),
            filled: true,
            fillColor: isDark ? ArgusColors.bg300 : ArgusColors.signalDeep,
            constraints: const BoxConstraints.tightFor(height: ArgusSize.field),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: ArgusSpace.s4,
              vertical: ArgusSpace.s3,
            ),
            border: _border,
            enabledBorder: _border,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.zero,
              borderSide: BorderSide(
                color: isDark ? ArgusColors.signal : ArgusColors.ink,
                width: ArgusSize.strokeBold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _UpperCaseFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    return newValue.copyWith(text: newValue.text.toUpperCase());
  }
}
