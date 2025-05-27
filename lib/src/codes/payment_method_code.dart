enum PaymentMethod{
  cash("01"),
  credit("02"),
  cashOrCredit("03"),
  bankCheck("04"),
  debitOrCreditCard("05"),
  mobileMoney("06"),
  other("07");

  final String code;
  const PaymentMethod(this.code);
}