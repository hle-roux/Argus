import 'package:material_ui/material_ui.dart';

/// Couleurs du thème « Terminal » (variables Figma).
abstract final class ArgusColors {
  // Fonds
  static const bg000 = Color(0xFF0B0B0C); // Boot, splash, chargements
  static const bg100 = Color(0xFF141415); // Fond principal
  static const bg200 = Color(0xFF232324); // Zones secondaires, onglets
  static const bg300 = Color(0xFF333335); // Cartes, listes, champs sombres
  static const bg400 = Color(0xFF444447); // Survol/pression de bg300
  static const line = Color(0xFF3D3D40); // Séparateurs et bordures

  // Texte et éléments phosphorescents
  static const phosphor = Color(0xFFE8F4E2); // Texte principal
  static const phosphorDim = Color(0xFFA3B09E); // Texte secondaire
  static const phosphorFaint = Color(0xFF5C6559); // Décoratif uniquement

  // Accent orange
  static const signal = Color(0xFFF07818); // Accent principal
  static const signalDeep = Color(0xFFD9620C); // Champs sur orange, pression
  static const signalHot = Color(0xFFFF9442); // Survol/focus sur fond sombre
  static const ink = Color(0xFF0C0C0C); // Texte sur orange, tags
  static const onSignal = Color(0xFFFFF4E8); // Pas pour du texte courant

  // Rôles encore à confirmer dans Figma
  static const ok = Color(0xFFA6E98F);
  static const alert = Color(0xFFFF6B86);

  /// Teinte des halos, distincte de [phosphor].
  static const glow = Color(0xFFC8FFB4);
}

/// Espacements (px).
abstract final class ArgusSpace {
  static const double s1 = 4;
  static const double s2 = 8;
  static const double s3 = 12;
  static const double s4 = 16;
  static const double s6 = 24;
  static const double s8 = 32;
  static const double s12 = 48;
  static const double s16 = 64;
}

/// Arrondis : angles vifs par défaut, 2px pour les segments de progression.
abstract final class ArgusRadius {
  static const double r0 = 0;
  static const double r1 = 2;
}

/// Dimensions, épaisseurs et opacités.
abstract final class ArgusSize {
  static const double touch = 48; // Cible tactile minimale
  static const double field = 44; // Hauteur visuelle d'un champ
  static const double tabbar = 64; // Hors safe-area
  static const double rail = 40; // Rail vertical

  static const double strokeHair = 1;
  static const double strokeBold = 2;

  static const double opacityScanline = 0.07;
  static const double opacityWatermark = 0.35;
  static const double opacityDisabled = 0.4;
}

/// Halos (effets Figma). Utilisables en `shadows` d'un TextStyle
/// ou en `boxShadow` d'un BoxDecoration.
abstract final class ArgusGlow {
  static const text = [
    BoxShadow(color: Color(0x73C8FFB4), blurRadius: 6), // 45 %
  ];
  static const strong = [
    BoxShadow(color: Color(0x8CC8FFB4), blurRadius: 16), // 55 %
  ];
  static const signal = [
    BoxShadow(color: Color(0x73F07818), blurRadius: 20), // 45 %
  ];
}
