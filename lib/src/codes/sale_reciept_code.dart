enum SaleRecieptCode {
  sale('S'),
  creditNote('R'),
  proforma('P');

  final String code;
  const SaleRecieptCode(this.code);

}


extension SaleRecieptCodeExt on List<SaleRecieptCode>{
  SaleRecieptCode? byCode(String? code){
    if(code == null){
      return null;
    }
    switch (code.toLowerCase()) {
      case 's':
        return SaleRecieptCode.sale;
      case 'r':
        return SaleRecieptCode.creditNote;
      case 'p':
        return SaleRecieptCode.proforma;
      default:
      return null;
    }
  }
}


enum PurchaseRecieptCode {
  purchase('P'),
  creditNote('R');

  final String code;
  const PurchaseRecieptCode(this.code);

}


extension PurchaseRecieptCodeExt on List<PurchaseRecieptCode>{
  PurchaseRecieptCode? byCode(String? code){
    if(code == null){
      return null;
    }
    switch (code.toLowerCase()) {
      case 'p':
        return PurchaseRecieptCode.purchase;
      case 'r':
        return PurchaseRecieptCode.creditNote;
      default:
      return null;
    }
  }
}
