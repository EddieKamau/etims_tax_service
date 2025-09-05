import 'package:etims_tax_service/src/codes/tax_type.dart';
import 'package:etims_tax_service/src/utils/double_formater.dart';

class SaleProductModel {
  SaleProductModel({
    required this.itemCode,
    required this.itemName,
    this.itemClassCode,
    this.itemTypeCode,
    this.barcode,
    this.packageUnitCode = 'NT', // defaults to Net
    this.quantityUnitCode = 'U', // defaults to pieces/ item[number],
    this.packageQuantity = 1,
    required this.quantity,
    required this.price,
    this.discountAmount = 0,
    this.taxType = TaxType.b,
    this.providedSupplyAmount
  }){
    if(providedSupplyAmount != null){
      if (quantity == 0) {
        quantity = (providedSupplyAmount!/price).toDecimalPlaces(2);
      }
    }
  }

  SaleProductModel.fromMap(Map map):
      itemCode= map['itemCode'].toString(),
      itemName= map['itemName'].toString(),
      itemClassCode= map['itemClassCode']?.toString(),
      itemTypeCode= map['itemTypeCode']?.toString(),
      barcode= map['barcode']?.toString(),
      packageUnitCode= map['packageUnitCode']?.toString() ?? 'NT',
      quantityUnitCode= map['quantityUnitCode']?.toString() ?? 'U',
      packageQuantity= double.tryParse(map['packageQuantity'].toString()) ?? 1,
      quantity= double.tryParse(map['quantity'].toString()) ?? 1,
      price= double.tryParse(map['price'].toString()) ?? 1,
      discountAmount= double.tryParse(map['discountAmount'].toString()) ?? 0{
        if(map['supplyAmount'] != null){
          providedSupplyAmount = double.tryParse(map['supplyAmount'].toString());
          if(providedSupplyAmount != null){
            if (quantity == 0) {
              quantity = (providedSupplyAmount!/price).toDecimalPlaces(2);
            }
          }
        }
        try {
          taxType= TaxType.values.byName(map['taxType'].toString().toLowerCase());
        } catch (_) {
          taxType = TaxType.b;
        }
      }
      

  String itemCode;
  String itemName;
  String? itemClassCode;
  String? itemTypeCode;
  String packageUnitCode;
  String? barcode;
  String quantityUnitCode;
  double packageQuantity;
  double quantity;
  double price;
  double? providedSupplyAmount;
  double get supplyAmount => providedSupplyAmount ?? (((price * quantity) - discountAmount) * 100).round() / 100;
  double discountAmount;
  TaxType taxType = TaxType.b;

  Map<String, dynamic> asMap(){
    return {
    'itemCode': itemCode,
    'itemName': itemName,
    'itemClassCode': itemClassCode,
    'itemTypeCode': itemTypeCode,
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

  SaleProductModel get copy => SaleProductModel(
    itemCode: itemCode,
    itemName: itemName,
    itemClassCode: itemClassCode,
    itemTypeCode: itemTypeCode,
    barcode: barcode,
    packageUnitCode: packageUnitCode,
    quantityUnitCode: quantityUnitCode,
    packageQuantity: packageQuantity,
    quantity: quantity,
    price: price,
    discountAmount: discountAmount,
    taxType: taxType,
  );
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

  double get taxableAmount => ((saleProductModel.supplyAmount - taxAmount) * 100).round() / 100;
  double get taxAmountRaw => (saleProductModel.supplyAmount * saleProductModel.taxType.value / (1+ saleProductModel.taxType.value)).toDouble();
  double get taxAmount => (taxAmountRaw * 100).round() / 100;
  double get discountRate {
    if(saleProductModel.discountAmount == 0){
      return 0;
    }
    return ((100 * saleProductModel.discountAmount/(saleProductModel.quantity * saleProductModel.price)) * 100).round() / 100;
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
    "prc": saleProductModel.price.toDecimalPlaces(2), 
    "splyAmt": saleProductModel.supplyAmount.toDecimalPlaces(2) ,
    "dcRt": discountRate.toDecimalPlaces(2), 
    "dcAmt": saleProductModel.discountAmount.toDecimalPlaces(2),
    "isrccCd":null,"isrccNm":null,"isrcRt":null,"isrcAmt":null,
    "taxTyCd": saleProductModel.taxType.name.toUpperCase(),
    "taxblAmt":taxableAmount.toDecimalPlaces(2),
    "taxAmt": taxAmount.toDecimalPlaces(2),
    "totAmt": saleProductModel.supplyAmount.toDecimalPlaces(2)
  };
}