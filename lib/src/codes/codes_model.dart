class CodesModel {
  CodesModel({
    required this.code, required this.codeName, required this.codeDescription
  });
  final String code;
  final String codeName;
  final String codeDescription;

  Map<String, String> asMap()=>{
    'code': code,
    'codeName': codeName,
    'codeDescription': codeDescription,
  };
}