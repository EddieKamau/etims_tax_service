enum TaxType{
  a(codeName: "A", codeDescription: "A-Exempt", value: 0),
  b(codeName: "B-16.00%", codeDescription: "B-16.00%", value: 0.16),
  c(codeName: "C", codeDescription: "C-0%", value: 0),
  d(codeName: "D", codeDescription: "D- Non-VAT", value: 0),
  e(codeName: "E", codeDescription: "E-8%", value: .08),
  f(codeName: "F", codeDescription: "F-13%", value: .13);

  final String codeName;
  final String codeDescription;
  final double value;

  const TaxType({required this.codeName, required this.codeDescription, required this.value});


}