import 'package:etims_tax_service/src/codes/codes_model.dart';
import 'package:etims_tax_service/src/models/tax_response_model.dart';

class VscuCodesResponseModel extends TaxResponseModel {
  VscuCodesResponseModel.fromMap(Map map) : super.fromMap(map){
    rawCodeList = map['data']?['clsList'] == null ? null : List.from(map['data']?['clsList']);

    if (rawCodeList != null) {
      for (var item in rawCodeList!) {
        if(item['useYn'] == 'N'){
          continue;
        }
        // String codeClassName = item['cdClsNm'].toString();
        String codeClassCode = item['cdCls'].toString();
        switch (codeClassCode) {
          case '04': // Taxation Type
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.taxType);
            taxTypes = codeModel;
            allCodes.add(codeModel);
            break;
          case '05': // Country
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.country);
            countries = codeModel;
            allCodes.add(codeModel);
            break;
          case '07': // Payment Type
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.paymentType);
            paymentTypes = codeModel;
            allCodes.add(codeModel);
            break;
          case '09': // Branch Status
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.branchStatus);
            branchStatus = codeModel;
            allCodes.add(codeModel);
            break;
          case '10': // Quantity Unit
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.quantityUnit);
            quantityUnits = codeModel;
            allCodes.add(codeModel);
            break;
          case '11': // Sale Status
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.saleStatus);
            saleStatus = codeModel;
            allCodes.add(codeModel);
            break;
          case '12': // Stock I/O Type
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.stockIOType);
            stockIOType = codeModel;
            allCodes.add(codeModel);
            break;
          case '14': // Transaction Type
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.transactionType);
            transactionTypes = codeModel;
            allCodes.add(codeModel);
            break;
          case '17': // Packing Unit
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.packagingUnit);
            packagingUnits = codeModel;
            allCodes.add(codeModel);
            break;
          case '24': // Item Type
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.itemType);
            itemTypes = codeModel;
            allCodes.add(codeModel);
            break;
          case '26': // Import Item Status
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.importItemStatus);
            importItemStatus = codeModel;
            allCodes.add(codeModel);
            break;
          case '32': // Refund Reason
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.reasonForInventoryAdjustment);
            refundReasons = codeModel;
            allCodes.add(codeModel);
            break;
          case '33': // Currency
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.currency);
            currencies = codeModel;
            allCodes.add(codeModel);
            break;
          case '34': // Purchase Status
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.purchaseStatus);
            purchaseStatus = codeModel;
            allCodes.add(codeModel);
            break;
          case '35': // Reason of Inventory Adjustment
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.reasonForInventoryAdjustment);
            reasonForInventoryAdjustment = codeModel;
            allCodes.add(codeModel);
            break;
          case '36': //Bank
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.bank);
            banks = codeModel;
            allCodes.add(codeModel);
            break;
          case '37': // Sales Receipt Type
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.saleReceiptType);
            saleReceiptType = codeModel;
            allCodes.add(codeModel);
            break;
          case '38': // Purchase Receipt Type
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.purchaseReceiptType);
            purchaseReceiptType = codeModel;
            allCodes.add(codeModel);
            break;
          case '45': // Tax Office
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.taxOffice);
            taxOffice = codeModel;
            allCodes.add(codeModel);
            break;
          case '48': // LOCALE
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.language);
            languages = codeModel;
            allCodes.add(codeModel);
            break;
          case '49': // Category Level
            final codeModel = CodeResponseModel.fromMap(Map.from(item), taxCodeType: TaxCodeType.categoryLevel);
            categoryLevels = codeModel;
            allCodes.add(codeModel);
            break;
          default:
        }
      }
    }
  }

  List? rawCodeList;
  CodeResponseModel? taxTypes;
  CodeResponseModel? countries;
  CodeResponseModel? paymentTypes;
  CodeResponseModel? branchStatus;
  CodeResponseModel? quantityUnits;
  CodeResponseModel? saleStatus;
  CodeResponseModel? stockIOType;
  CodeResponseModel? transactionTypes;
  CodeResponseModel? packagingUnits;
  CodeResponseModel? itemTypes;
  CodeResponseModel? importItemStatus;
  CodeResponseModel? refundReasons;
  CodeResponseModel? currencies;
  CodeResponseModel? purchaseStatus;
  CodeResponseModel? reasonForInventoryAdjustment;
  CodeResponseModel? banks;
  CodeResponseModel? saleReceiptType;
  CodeResponseModel? purchaseReceiptType;
  CodeResponseModel? taxOffice;
  CodeResponseModel? languages;
  CodeResponseModel? categoryLevels;

  List<CodeResponseModel> allCodes = [];

  
}

enum TaxCodeType{
  taxType, country, paymentType, branchStatus, quantityUnit, saleStatus, stockIOType, transactionType, packagingUnit, itemType, importItemStatus,
  refundReason, currency, purchaseStatus, reasonForInventoryAdjustment, bank, saleReceiptType, purchaseReceiptType, taxOffice, language, categoryLevel
}

class CodeResponseModel {
  CodeResponseModel({required this.codeClassName, required this.codes, this.taxCodeType});
  CodeResponseModel.fromMap(Map map, {required this.taxCodeType}){
    codeClassName = map['cdClsNm'];
    try {
      List<Map> items = List<Map>.from(map['dtlList']);
      for (var item in items) {
        if(item['useYn'] == 'N'){
          continue;
        }
        codes.add(CodesModel(
          code: item['cd']?.toString() ?? '', 
          codeName: item['cdNm']?.toString() ?? '', 
          codeDescription: item['cdDesc']?.toString() ?? ''
        ));
      }
    } catch (_) {
    }
  }

  String codeClassName = '';
  List<CodesModel> codes = [];
  TaxCodeType? taxCodeType;

  Map<String, dynamic> asMap()=>{
    (taxCodeType?.name ?? ''): {
      'codeClassName': codeClassName,
      'codes': codes.map((code)=> code.asMap()).toList()
    }
  };
}