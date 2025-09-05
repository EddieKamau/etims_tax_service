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

extension PaymentMethodExt on List<PaymentMethod>{
  PaymentMethod? byCode(String? code){
    if(code == null){
      return null;
    }
    switch (int.tryParse(code)) {
      case 1:
        return PaymentMethod.cash;
      case 2:
        return PaymentMethod.credit;
      case 3:
        return PaymentMethod.cashOrCredit;
      case 4:
        return PaymentMethod.bankCheck;
      case 5:
        return PaymentMethod.debitOrCreditCard;
      case 6:
        return PaymentMethod.mobileMoney;
      case 7:
        return PaymentMethod.other;
      default:
      return null;
    }
  }
}