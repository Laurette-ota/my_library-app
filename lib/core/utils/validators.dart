/// Validations réutilisables partout dans l’app.
class Validators {
  /// Vérifie qu’un champ est non vide.
  static String? notEmpty(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName est requis';
    }
    return null;
  }

  /// Vérifie qu’une année est raisonnable.
  static String? year(String? value) {
    final y = int.tryParse(value ?? '');
    if (y == null || y < 1900 || y > 2100) {
      return 'Année invalide';
    }
    return null;
  }
}
