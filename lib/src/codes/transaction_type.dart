enum TransactionType {
  copy('C'),
  normal('N'),
  proforma('P'),
  training('T');

  final String code;
  const TransactionType(this.code);

}


extension TransactionTypeExt on List<TransactionType>{
  TransactionType? byCode(String? code){
    if(code == null){
      return null;
    }
    switch (code.toLowerCase()) {
      case 'c':
        return TransactionType.copy;
      case 'n':
        return TransactionType.normal;
      case 'p':
        return TransactionType.proforma;
      case 't':
        return TransactionType.training;
      default:
      return null;
    }
  }
}