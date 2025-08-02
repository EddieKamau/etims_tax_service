enum TransactionType {
  copy('C'),
  normal('N'),
  proforma('P'),
  training('T');

  final String code;
  const TransactionType(this.code);

}