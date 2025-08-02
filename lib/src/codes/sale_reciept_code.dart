enum SaleRecieptCode {
  sale('S'),
  creditNote('R');

  final String code;
  const SaleRecieptCode(this.code);

}


enum PurchaseRecieptCode {
  purchase('P'),
  creditNote('R');

  final String code;
  const PurchaseRecieptCode(this.code);

}