enum CreditNoteReasonCode {
  missingQuantity('01'),
  missingWaiting('02'),
  damaged('03'),
  wasted('04'),
  rawMaterialShortage('05'),
  refund('06'),
  wrongCustomerPin('07');

  final String code;
  const CreditNoteReasonCode(this.code);
}

extension CreditNoteReasonCodeExt on List<CreditNoteReasonCode>{
  CreditNoteReasonCode? byCode(String? code){
    if(code == null){
      return null;
    }
    switch (int.tryParse(code)) {
      case 1:
        return CreditNoteReasonCode.missingQuantity;
      case 2:
        return CreditNoteReasonCode.missingWaiting;
      case 3:
        return CreditNoteReasonCode.damaged;
      case 4:
        return CreditNoteReasonCode.wasted;
      case 5:
        return CreditNoteReasonCode.rawMaterialShortage;
      case 6:
        return CreditNoteReasonCode.refund;
      case 7:
        return CreditNoteReasonCode.wrongCustomerPin;
      default:
      return null;
    }
  }
}