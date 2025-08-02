import 'package:etims_tax_service/src/codes/tax_type.dart';

class SaleProductModel {
  SaleProductModel({
    required this.itemCode,
    required this.itemName,
    this.itemClassCode,
    this.barcode,
    this.packageUnitCode = 'NT', // defaults to Net
    this.quantityUnitCode = 'U', // defaults to pieces/ item[number],
    this.packageQuantity = 1,
    required this.quantity,
    required this.price,
    this.supplyAmount,
    this.discountAmount = 0,
    this.taxType = TaxType.b,
  }){
    supplyAmount ??= price;
  }

  SaleProductModel.fromMap(Map map):
      itemCode= map['itemCode'].toString(),
      itemName= map['itemName'].toString(),
      itemClassCode= map['itemClassCode']?.toString(),
      barcode= map['barcode']?.toString(),
      packageUnitCode= map['packageUnitCode']?.toString() ?? 'NT',
      quantityUnitCode= map['quantityUnitCode']?.toString() ?? 'U',
      packageQuantity= double.tryParse(map['packageQuantity'].toString()) ?? 1,
      quantity= double.tryParse(map['quantity'].toString()) ?? 1,
      price= double.tryParse(map['price'].toString()) ?? 1,
      supplyAmount= double.tryParse(map['supplyAmount'].toString()) ?? 1,
      discountAmount= double.tryParse(map['discountAmount'].toString()) ?? 0{
        try {
          taxType= TaxType.values.byName(map['taxType'].toString().toLowerCase());
        } catch (_) {
          taxType = TaxType.b;
        }
      }
      

  String itemCode;
  String itemName;
  String? itemClassCode;
  String packageUnitCode;
  String? barcode;
  String quantityUnitCode;
  double packageQuantity;
  double quantity;
  double price;
  double? supplyAmount;
  double discountAmount;
  TaxType taxType = TaxType.b;

  Map<String, dynamic> asMap(){
    return {
    'itemCode': itemCode,
    'itemName': itemName,
    'itemClassCode': itemClassCode,
    'barcode': barcode,
    'packageUnitCode': packageUnitCode,
    'quantityUnitCode': quantityUnitCode,
    'packageQuantity': packageQuantity,
    'quantity': quantity,
    'price': price,
    'supplyAmount': supplyAmount,
    'discountAmount': discountAmount,
    'taxType': taxType.name,
    };
  }
}


extension SaleProductModelList on List<SaleProductModel>{
  List<Map<String, dynamic>> toMap(){
    List<Map<String, dynamic>> items = [];
    for (var i = 0; i < length; i++) {
      items.add(SaleProductPostModel(i+1, this[i]).asMap());
    }

    return items;
  }
}

class SaleProductPostModel {
  SaleProductPostModel(this.index, this.saleProductModel);
  int index;
  SaleProductModel saleProductModel;

  double get taxableAmount => (saleProductModel.quantity * saleProductModel.price) - saleProductModel.discountAmount;
  double get discountRate {
    if(saleProductModel.discountAmount == 0){
      return 0;
    }
    return 100 * saleProductModel.discountAmount/(saleProductModel.quantity * saleProductModel.price);
  }

  Map<String, dynamic> asMap()=>{
    "itemSeq": index,
    "itemCd": saleProductModel.itemCode, 
    "itemClsCd": saleProductModel.itemClassCode,
    "itemNm": saleProductModel.itemName,
    "bcd":saleProductModel.barcode,
    "pkgUnitCd": saleProductModel.packageUnitCode,
    "pkg": saleProductModel.packageQuantity,
    "qtyUnitCd": saleProductModel.quantityUnitCode,
    "qty": saleProductModel.quantity, 
    "prc": saleProductModel.price, 
    "splyAmt": saleProductModel.supplyAmount ?? saleProductModel.price,
    "dcRt": discountRate, 
    "dcAmt": saleProductModel.discountAmount,
    "isr ccCd":null,"isrccNm":null,"isrcRt":null,"isrcAmt":null,
    "taxTyCd": saleProductModel.taxType.name.toUpperCase(),
    "taxblAmt":taxableAmount,
    "taxAmt":taxableAmount * saleProductModel.taxType.value,
    "totAmt": saleProductModel.quantity * saleProductModel.price
  };
}