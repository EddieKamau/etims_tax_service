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
