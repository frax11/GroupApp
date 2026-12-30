extension StringValidation on String {
  ///
  ///
  ///
  bool get isValidEmail {
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
    );
    return emailRegex.hasMatch(this);
  }

  ///8 characters length
  ///1 letters in Upper Case
  ///1 Special Character (!@#$&.*)
  ///1 numerals (0-9)
  bool get isWeakPassword {
    final passwRegex = RegExp(r"^(?=.*[A-Z])(?=.*[!@#$&.*])(?=.*[0-9]).{8}$");
    return passwRegex.hasMatch(this);
  }

  bool get isValidNickName {
    final nameRegex = RegExp(r"^[a-zA-ZÀ-ÿ0-9._-]{3,20}$");
    return nameRegex.hasMatch(trim());
  }


}
