// A class containing various validation functions.
class Validations {
  /// Validates if the value is empty or whitespace.
  ///
  /// Returns an error message if the value is empty or whitespace; otherwise,
  /// returns null.
  static String? emptyValidation(String? value) {
    if (value == null || value.isEmpty || value.trim() == "") {
      return "Champ obligatoire.";
    }
    return null;
  }

  /// Validates if the value is a valid email address.
  ///
  /// Returns an error message if the value is not a valid email; otherwise,
  /// returns null.
  static String? emailValidation(String? value) {
    final regex = RegExp(
        r'^[_A-Za-z0-9-+]+(\.[_A-Za-z0-9-]+)*@[A-Za-z0-9-]+(\.[A-Za-z0-9]+)*(\.[A-Za-z]{2,})\$*(\s?)');
    final emailNonNullValue = value ?? "";
    if (emailNonNullValue.isEmpty || emailNonNullValue.trim() == "") {
      return "Champ obligatoire.";
    } else if (!regex.hasMatch(emailNonNullValue)) {
      return "Email invalide.";
    }
    return null;
  }

  /// Validates if the value is a valid contact number.
  ///
  /// Returns an error message if the value is not a valid contact number;
  /// otherwise, returns null.
  static String? contactNumberValidation(String? value) {
    final regex = RegExp(r'^[0-9]+$'); // Accepte uniquement les chiffres
    final contactVal = value ?? "";

    if (contactVal.isEmpty || contactVal.trim() == "") {
      return "Champ obligatoire.";
    } else if (!regex.hasMatch(contactVal)) {
      return "Seuls les chiffres sont autorisés.";
    }

    return null; // Validation réussie
  }
}
