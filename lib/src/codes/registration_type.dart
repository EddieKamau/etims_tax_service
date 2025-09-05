enum RegistrationType {
  automatic('A'),
  manual('M');

  final String code;
  const RegistrationType(this.code);

}


extension RegistrationTypeExt on List<RegistrationType>{
  RegistrationType? byCode(String? code){
    if(code == null){
      return null;
    }
    switch (code.toLowerCase()) {
      case 'a':
        return RegistrationType.automatic;
      case 'm':
        return RegistrationType.manual;
      default:
      return null;
    }
  }
}