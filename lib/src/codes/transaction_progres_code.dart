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
