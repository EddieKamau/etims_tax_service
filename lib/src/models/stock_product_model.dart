import 'package:etims_tax_service/src/codes/tax_type.dart';
import 'package:etims_tax_service/src/utils/double_formater.dart';

class StockProductModel {
  StockProductModel({
    required this.itemCode,
    required this.itemName,
    required this.itemClassCode,
    this.itemTypeCode,
    this.barcode,
    this.packageUnitCode = 'NT', // defaults to Net
    this.quantityUnitCode = 'U', // defaults to pieces/ item[number],
    this.packageQuantity = 1,
    required this.quantity,
    required this.price,
    this.discountAmount = 0,
    this.taxType = TaxType.b,
    
    this.supplyerItemClassificationCode,
    this.supplyerItemCode,
    this.supplyerItemName,
    this.itemExportDate,
    this.providedSupplyAmount
  }){
    if(providedSupplyAmount != null){
      if (quantity == 0) {
        quantity = (providedSupplyAmount!/price).toDecimalPlaces(2);
      }
    }
  }

  StockProductModel.fromMap(Map map):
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
  String? itemTypeCode;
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
    'barcode': barcode,
    'packageUnitCode': packageUnitCode,
    'quantityUnitCode': quantityUnitCode,
    'packageQuantity': packageQuantity,
    'quantity': quantity,
    'price': price.toDecimalPlaces(2),
    'supplyAmount': supplyAmount.toDecimalPlaces(2),
    'discountAmount': discountAmount.toDecimalPlaces(2),
    'taxType': taxType.name.toUpperCase(),
    'supplyerItemClassificationCode': supplyerItemClassificationCode,
    'supplyerItemCode': supplyerItemCode,
    'supplyerItemName': supplyerItemName,
    'itemExportDate': itemExportDate,
    };
  }
}


extension StockModelList on List<StockProductModel>{
  List<Map<String, dynamic>> toMap(){
    List<Map<String, dynamic>> items = [];
    for (var i = 0; i < length; i++) {
      items.add(StockProductPostModel(i+1, this[i]).asMap());
    }

    return items;
  }
}

class StockProductPostModel {
  StockProductPostModel(this.index, this.stockProductModel);
  int index;
  StockProductModel stockProductModel;

  double get taxableAmount => ((stockProductModel.supplyAmount - taxAmount) * 100).round() / 100;
  double get taxAmountRaw => (stockProductModel.supplyAmount * stockProductModel.taxType.value / (1+ stockProductModel.taxType.value)).toDouble();
  double get taxAmount => (taxAmountRaw * 100).round() / 100;
  double get discountRate {
    if(stockProductModel.discountAmount == 0){
      return 0;
    }
    return 100 * stockProductModel.discountAmount/(stockProductModel.quantity * stockProductModel.price);
  }

  Map<String, dynamic> asMap()=>{
    "itemSeq": index,
    "itemCd": stockProductModel.itemCode,
    "itemClsCd": stockProductModel.itemClassCode,
    "itemNm": stockProductModel.itemName,
    "bcd": stockProductModel.barcode,
    "pkgUnitCd": stockProductModel.packageUnitCode,
    "pkg": stockProductModel.packageQuantity,
    "qtyUnitCd": stockProductModel.quantityUnitCode,
    "qty": stockProductModel.quantity, 
    "itemExprDt": _formatDate(stockProductModel.itemExportDate),
    "prc": stockProductModel.price.toDecimalPlaces(2), 
    "splyAmt": stockProductModel.supplyAmount.toDecimalPlaces(2),
    "totDcAmt": stockProductModel.discountAmount.toDecimalPlaces(2),
    "taxblAmt": taxableAmount.toDecimalPlaces(2),
    "taxTyCd": stockProductModel.taxType.name.toUpperCase(),
    "taxAmt":taxAmount.toDecimalPlaces(2),
    "totAmt": stockProductModel.supplyAmount.toDecimalPlaces(2),
  };
}


String? _formatDate(DateTime? dateTime, [int length = 14]){
    if (dateTime == null) {
      return null;
    } else {
      return dateTime.toString().replaceAll("-", "").replaceAll(':', "").replaceAll(' ', "").replaceAll('.', "").substring(0, length);
    }
  }