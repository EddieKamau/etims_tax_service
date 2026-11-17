bool kraPinValidate(String kraPin){
  final kraPinPattern = RegExp(r'^[PA]\d{9}[A-Z]$');
  return kraPinPattern.hasMatch(kraPin.trim());
}