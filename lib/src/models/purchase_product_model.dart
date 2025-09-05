import 'package:etims_tax_service/src/codes/tax_type.dart';
import 'package:etims_tax_service/src/utils/double_formater.dart';

class PurchaseProductModel {
  PurchaseProductModel({
    required this.itemCode,
    required this.itemName,
    required this.itemClassCode,
    required this.itemTypeCode,
    this.barcode,
    this.packageUnitCode = 'NT', // defaults to Net
    this.quantityUnitCode = 'U', // defaults to pieces/ item[number],
    this.packageQuantity = 1,
    required this.quantity,
    required this.price,
    this.discountAmount = 0,
    this.taxType = TaxType.b,
    this.providedSupplyAmount,
    
    this.supplyerItemClassificationCode,
    this.supplyerItemCode,
    this.supplyerItemName,
    this.itemExportDate,
  }){
    if(providedSupplyAmount != null){
      if (quantity == 0) {
        quantity = (providedSupplyAmount!/price).toDecimalPlaces(2);
      }
    }
  }
  PurchaseProductModel.fromMap(Map map):
      itemCode= map['itemCode'].toString(),
      itemName= map['itemName'].toString(),
      itemClassCode= map['itemClassCode'].toString(),
      itemTypeCode= map['itemTypeCode'].toString(),
      barcode= map['barcode']?.toString(),
      packageUnitCode= map['packageUnitCode']?.toString() ?? 'NT',
      quantityUnitCode= map['quantityUnitCode']?.toString() ?? 'U',
      packageQuantity= double.tryParse(map['packageQuantity'].toString()) ?? 1,
      quantity= double.tryParse(map['quantity'].toString()) ?? 1,
      price= double.tryParse(map['price'].toString()) ?? 1,
      supplyerItemClassificationCode= map['supplyerItemClassificationCode']?.toString(),
      supplyerItemCode= map['supplyerItemCode']?.toString(),
      supplyerItemName= map['supplyerItemName']?.toString(),
      itemExportDate= map['itemExportDate'] == null ? null : DateTime.tryParse(map['itemExportDate'].toString()),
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
  String itemClassCode;
  String itemTypeCode;
  String? barcode;
  String packageUnitCode;
  String quantityUnitCode;
  double packageQuantity;
  double quantity;
  double price;
  double? providedSupplyAmount;
  double get supplyAmount => providedSupplyAmount ?? (((price * quantity) - discountAmount) * 100).round() / 100;
  double discountAmount;
  TaxType taxType = TaxType.b;

  String? supplyerItemClassificationCode;
  String? supplyerItemCode;
  String? supplyerItemName;
  DateTime? itemExportDate;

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
    'taxType': taxType.name.toUpperCase(),
    'supplyerItemClassificationCode': supplyerItemClassificationCode,
    'supplyerItemCode': supplyerItemCode,
    'supplyerItemName': supplyerItemName,
    'itemExportDate': itemExportDate,
    };
  }
}


extension PurchaseProductModelList on List<PurchaseProductModel>{
  List<Map<String, dynamic>> toMap(){
    List<Map<String, dynamic>> items = [];
    for (var i = 0; i < length; i++) {
      items.add(PurchaseProductPostModel(i+1, this[i]).asMap());
    }

    return items;
  }
}

class PurchaseProductPostModel {
  PurchaseProductPostModel(this.index, this.purchaseProductModel);
  int index;
  PurchaseProductModel purchaseProductModel;

  double get taxableAmount => ((purchaseProductModel.supplyAmount - taxAmount) * 100).round() / 100;
  double get taxAmountRaw => (purchaseProductModel.supplyAmount * purchaseProductModel.taxType.value / (1+ purchaseProductModel.taxType.value)).toDouble();
  double get taxAmount => (taxAmountRaw * 100).round() / 100;
  double get discountRate {
    if(purchaseProductModel.discountAmount == 0){
      return 0;
    }
    return ((100 * purchaseProductModel.discountAmount/(purchaseProductModel.quantity * purchaseProductModel.price)) * 100).round() / 100;
  }

  Map<String, dynamic> asMap()=>{
    "itemSeq": index,
    "itemCd": purchaseProductModel.itemCode, 
    "itemClsCd": purchaseProductModel.itemClassCode,
    "itemNm": purchaseProductModel.itemName,
    "bcd":purchaseProductModel.barcode,
    "pkgUnitCd": purchaseProductModel.packageUnitCode,
    "pkg": purchaseProductModel.packageQuantity,
    "qtyUnitCd": purchaseProductModel.quantityUnitCode,
    "qty": purchaseProductModel.quantity, 
    "prc": purchaseProductModel.price.toDecimalPlaces(2), 
    "splyAmt": purchaseProductModel.supplyAmount.toDecimalPlaces(2),
    "dcRt": discountRate.toDecimalPlaces(2), 
    "dcAmt": purchaseProductModel.discountAmount.toDecimalPlaces(2),
    "taxTyCd": purchaseProductModel.taxType.name.toUpperCase(),
    "taxblAmt":taxableAmount.toDecimalPlaces(2),
    "taxAmt":taxAmount.toDecimalPlaces(2),
    "totAmt": purchaseProductModel.supplyAmount.toDecimalPlaces(2),

    "spplrItemClsCd": purchaseProductModel.supplyerItemClassificationCode,
    "spplrItemCd": purchaseProductModel.supplyerItemCode,
    "spplrItemNm": purchaseProductModel.supplyerItemName,
    "itemExprDt": _formatDate(purchaseProductModel.itemExportDate)
  };
}


String? _formatDate(DateTime? dateTime, [int length = 14]){
    if (dateTime == null) {
      return null;
    } else {
      return dateTime.toString().replaceAll("-", "").replaceAll(':', "").replaceAll(' ', "").replaceAll('.', "").substring(0, length);
    }
  }