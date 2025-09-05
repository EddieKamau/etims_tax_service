enum TransactionProgresCode {
  waitForApproval('01'),
  approved('02'),
  creditNoteRequest('03'),
  canceled('04'),
  creditNotGenerated('05'),
  transaferred('06');

  final String code;
  const TransactionProgresCode(this.code);
}


extension TransactionProgresCodeExt on List<TransactionProgresCode>{
  TransactionProgresCode? byCode(String? code){
    if(code == null){
      return null;
    }
    switch (int.tryParse(code)) {
      case 1:
        return TransactionProgresCode.waitForApproval;
      case 2:
        return TransactionProgresCode.approved;
      case 3:
        return TransactionProgresCode.creditNoteRequest;
      case 4:
        return TransactionProgresCode.canceled;
      case 5:
        return TransactionProgresCode.creditNotGenerated;
      case 6:
        return TransactionProgresCode.transaferred;
      default:
      return null;
    }
  }
}