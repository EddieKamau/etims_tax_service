import 'dart:convert';

import 'package:etims_tax_service/src/codes/credit_note_reason_code.dart';
import 'package:etims_tax_service/src/codes/payment_method_code.dart';
import 'package:etims_tax_service/src/codes/registration_type.dart';
import 'package:etims_tax_service/src/codes/sale_reciept_code.dart';
import 'package:etims_tax_service/src/codes/tax_type.dart';
import 'package:etims_tax_service/src/codes/transaction_progres_code.dart';
import 'package:etims_tax_service/src/codes/transaction_type.dart';
import 'package:etims_tax_service/src/models/purchase_product_model.dart';
import 'package:etims_tax_service/src/models/sale_product_model.dart';
import 'package:etims_tax_service/src/models/sale_response_model.dart';
import 'package:etims_tax_service/src/models/stock_product_model.dart';
import 'package:etims_tax_service/src/models/tax_response_model.dart';
import 'package:etims_tax_service/src/models/vscu_branches_response_model.dart';
import 'package:etims_tax_service/src/models/vscu_codes_response_model.dart';
import 'package:etims_tax_service/src/models/vscu_customer_response_model.dart';
import 'package:etims_tax_service/src/models/vscu_imported_items_response_model.dart';
import 'package:etims_tax_service/src/models/vscu_init_response_model.dart';
import 'package:etims_tax_service/src/models/vscu_item_class_response_model.dart';
import 'package:etims_tax_service/src/models/vscu_notices_response_model.dart';
import 'package:etims_tax_service/src/models/vscu_products_response_model.dart';
import 'package:etims_tax_service/src/models/vscu_sales_purchases_response_model.dart';
import 'package:etims_tax_service/src/models/vscu_stock_response_model.dart';
import 'package:etims_tax_service/src/utils/double_formater.dart';
import 'package:etims_tax_service/src/utils/kra_pin_validator.dart';
import 'package:http/http.dart' as http;

class EtimsTaxService {
  EtimsTaxService({
    required this.baseUrl,
    required this.companyTaxPin,
    required this.branchId,
    required this.deviceSerialNumber,
  });

  final String baseUrl;
  final String companyTaxPin;
  final String branchId;
  final String deviceSerialNumber;

  final Map<String, String> _headers = {'Content-Type': 'application/json'};

  String? _formatDate(DateTime? dateTime, [int length = 14]){
    if (dateTime == null) {
      return null;
    } else {
      return dateTime.toString().replaceAll("-", "").replaceAll(':', "").replaceAll(' ', "").replaceAll('.', "").substring(0, length);
    }
  }

  Future<http.Response> _lookupRequests({required String path, required DateTime lastReqDt})async{
    try {
      Uri uri = Uri.parse(baseUrl);
      uri = uri.resolve(path);
      final res = await http.post(
        uri,
        headers: _headers,
        body: json.encode({
          "tin": companyTaxPin,
          "bhfId": branchId,
          "lastReqDt": _formatDate(lastReqDt)
        })
      );
      return res;
    } catch (_) {
     rethrow; 
    }
  }

  Future<VscuInitResponseModel> initializeVSCU()async{
    Uri uri = Uri.parse(baseUrl);
    uri = uri.resolve('initializer/selectInitInfo');
    try {
      final res = await http.post(
        uri,
        headers: _headers,
        body: json.encode({
          "tin": companyTaxPin,
          "bhfId": branchId,
          "dvcSrlNo": deviceSerialNumber
        })
      );
      final taxRes = VscuInitResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }

  Future<VscuCodesResponseModel> selectCodes({required DateTime lastReqDt})async{
    try {
      final res = await _lookupRequests(lastReqDt: lastReqDt, path: 'code/selectCodes');
      final taxRes = VscuCodesResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }


  Future<VscuItemClassResponseModel> selectItemsClass({required DateTime lastReqDt})async{
    try {
      final res = await _lookupRequests(lastReqDt: lastReqDt, path: 'itemClass/selectItemsClass');
      final taxRes = VscuItemClassResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }

  Future<VscuBranchesResponseModel> selectBranches({required DateTime lastReqDt})async{
    try {
      final res = await _lookupRequests(lastReqDt: lastReqDt, path: 'branches/selectBranches');
      final taxRes = VscuBranchesResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }

  Future<VscuNoticesResponseModel> selectNotices({required DateTime lastReqDt})async{
    try {
      final res = await _lookupRequests(lastReqDt: lastReqDt, path: 'notices/selectNotices');
      final taxRes = VscuNoticesResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }

  Future<VscuProductsResponseModel> selectItems({required DateTime lastReqDt})async{
    try {
      final res = await _lookupRequests(lastReqDt: lastReqDt, path: 'items/selectItems');
      final taxRes = VscuProductsResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }

  Future<VscuImportedItemsResponseModel> selectImportItems({required DateTime lastReqDt})async{
    try {
      final res = await _lookupRequests(lastReqDt: lastReqDt, path: 'imports/selectImportItems');
      final taxRes = VscuImportedItemsResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }

  Future<VscuPurchaseSalesResponseModel> selectTrnsPurchaseSales({required DateTime lastReqDt})async{
    try {
      final res = await _lookupRequests(lastReqDt: lastReqDt, path: 'trnsPurchase/selectTrnsPurchaseSales');
      final taxRes = VscuPurchaseSalesResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }

  Future<VscuStockResponseModel> lookupStockMovement({required DateTime lastReqDt})async{
    try {
      final res = await _lookupRequests(lastReqDt: lastReqDt, path: 'stock/selectStockItems');
      final taxRes = VscuStockResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }


  Future<VscuCustomerResponseModel> selectCustomer({required String custmTin})async{
    Uri uri = Uri.parse(baseUrl);
    uri = uri.resolve('customers/selectCustomer');
    try {
      final res = await http.post(
        uri,
        headers: _headers,
        body: json.encode({
          "tin": companyTaxPin,
          "bhfId": branchId,
          "custmTin": custmTin
        })
      );
      final taxRes = VscuCustomerResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }

  Future<TaxResponseModel> saveBrancheCustomers({
    required String custNo,
    required String custTin,
    required String custNm,
    String? adrs,
    String? telNo,
    String? email,
    String? faxNo,
    required String useYn,
    String? remark,
    required String regrNm,
    required String regrId,
    required String modrNm,
    required String modrId,
  })async{
    Uri uri = Uri.parse(baseUrl);
    uri = uri.resolve('branches/saveBrancheCustomers');
    try {
      final res = await http.post(
        uri,
        headers: _headers,
        body: json.encode({
          "tin": companyTaxPin,
          "bhfId": branchId,
          "custNo": custNo,
          "custTin": custTin,
          "custNm": custNm, 
          "adrs": adrs,
          "telNo": telNo,
          "email": email,
          "faxNo": faxNo,
          "useYn": useYn, 
          "remark":remark,
          "regrNm":regrNm, 
          "regrId":regrId,
          "modrNm": modrNm,
          "modrId": modrId
        })
      );
      final taxRes = TaxResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }

  Future<TaxResponseModel> saveBrancheUsers({
    required String userId,
    required String userNm,
    required String pwd,
    String? adrs,
    String? cntc,
    String? authCd,
    required String useYn,
    String? remark,
    required String regrNm,
    required String regrId,
    required String modrNm,
    required String modrId,
  })async{
    Uri uri = Uri.parse(baseUrl);
    uri = uri.resolve('branches/saveBrancheUsers');
    try {
      final res = await http.post(
        uri,
        headers: _headers,
        body: json.encode({
          "tin": companyTaxPin,
          "bhfId": branchId,
          "userId":userId,
          "userNm":userNm,
          "pwd":pwd,
          "adrs":adrs,
          "cntc":cntc,
          "authCd":authCd,
          "useYn": useYn, 
          "remark":remark,
          "regrNm":regrNm, 
          "regrId":regrId,
          "modrNm": modrNm,
          "modrId": modrId
        })
      );
      final taxRes = TaxResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }

  Future<TaxResponseModel> saveBrancheInsurances({
    required String isrccCd,
    required String isrccNm,
    required double isrcRt,
    required String useYn,
    required String regrNm,
    required String regrId,
    required String modrNm,
    required String modrId,
  })async{
    Uri uri = Uri.parse(baseUrl);
    uri = uri.resolve('branches/saveBrancheInsurances');
    try {
      final res = await http.post(
        uri,
        headers: _headers,
        body: json.encode({
          "tin": companyTaxPin,
          "bhfId": branchId,
          "isrccCd":isrccCd,
          "isrccNm":isrccNm,
          "isrcRt":isrcRt,
          "useYn": useYn, 
          "regrNm":regrNm, 
          "regrId":regrId,
          "modrNm": modrNm,
          "modrId": modrId
        })
      );
      final taxRes = TaxResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }

  Future<TaxResponseModel> saveStockMaster({
    required String itemCode,
    required double remainingQuantity,
    required String regrNm,
    required String regrId,
    required String modrNm,
    required String modrId,
  })async{
    Uri uri = Uri.parse(baseUrl);
    uri = uri.resolve('stockMaster/saveStockMaster');
    try {
      final res = await http.post(
        uri,
        headers: _headers,
        body: json.encode({
          "tin": companyTaxPin,
          "bhfId": branchId,
          "itemCd": itemCode,
          "rsdQty": remainingQuantity.toDecimalPlaces(2),
          "regrNm":regrNm, 
          "regrId":regrId,
          "modrNm": modrNm,
          "modrId": modrId,

        })
      );
      final taxRes = TaxResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }


  Future<TaxResponseModel> updateImportItems({
    required String taskCd,
    required DateTime dclDe,
    required int itemSeq,
    required String hsCd,
    required String itemClsCd,
    required String itemCd,
    required String imptItemSttsCd,
    String? remark,
    required String modrNm,
    required String modrId,
  })async{
    Uri uri = Uri.parse(baseUrl);
    uri = uri.resolve('imports/updateImportItems');
    try {
      final res = await http.post(
        uri,
        headers: _headers,
        body: json.encode({
          "tin": companyTaxPin,
          "bhfId": branchId,
          "taskCd": taskCd,
          "dclDe": _formatDate(dclDe, 8),
          "itemSeq": itemSeq,
          "hsCd": hsCd,
          "itemClsCd": itemClsCd,
          "itemCd": itemCd,
          "imptItemSttsCd": imptItemSttsCd,
          "remark": remark,
          "modrNm": modrNm,
          "modrId": modrId
        })
      );
      final taxRes = TaxResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }


  Future<TaxResponseModel> saveItemComposition({
    required String itemCode,
    required String compositionItemItemCode,
    required double compositionItemQuantity,
    required String regrId,
    required String regrNm,
  })async{
    Uri uri = Uri.parse(baseUrl);
    uri = uri.resolve('items/saveItemComposition');
    try {
      final res = await http.post(
        uri,
        headers: _headers,
        body: json.encode({
          "tin": companyTaxPin,
          "bhfId": branchId,
          "itemCd": itemCode,
          "cpstItemCd": compositionItemItemCode,
          "cpstQty": compositionItemQuantity.toDecimalPlaces(2),
          "regrId": regrId,
          "regrNm": regrNm
        })
      );
      final taxRes = TaxResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }

  

  Future<TaxResponseModel> saveItems({
    required String itemCd,
    required String itemClsCd,
    required String itemTyCd,
    required String itemNm,
    String? itemStdNm,
    required String orgnNatCd,
    required String pkgUnitCd,
    required String qtyUnitCd,
    required String taxTyCd,
    String? btchNo,
    String? bcd,
    required double dftPrc,
    double? grpPrcL1,
    double? grpPrcL2,
    double? grpPrcL3,
    double? grpPrcL4,
    double? grpPrcL5,
    String? addInfo,
    double? sftyQty,
    required String isrcAplcbYn,
    required String useYn,
    required String regrNm,
    required String regrId,
    required String modrNm,
    required String modrId,
  })async{
    Uri uri = Uri.parse(baseUrl);
    uri = uri.resolve('items/saveItems');
    try {
      final res = await http.post(
        uri,
        headers: _headers,
        body: json.encode({
          "tin": companyTaxPin,
          "bhfId": branchId,
          "itemCd": itemCd,
          "itemClsCd": itemClsCd,
          "itemTyCd": itemTyCd,
          "itemNm": itemNm,
          "itemStdNm": itemStdNm,
          "orgnNatCd": orgnNatCd,
          "pkgUnitCd": pkgUnitCd,
          "qtyUnitCd": qtyUnitCd,
          "taxTyCd": taxTyCd,
          "btchNo": btchNo,
          "bcd": bcd,
          "dftPrc": dftPrc,
          "grpPrcL1": grpPrcL1,
          "grpPrcL2": grpPrcL2,
          "grpPrcL3": grpPrcL3,
          "grpPrcL4": grpPrcL4,
          "grpPrcL5": grpPrcL5,
          "addInfo": addInfo,
          "sftyQty": sftyQty,
          "isrcAplcbYn": isrcAplcbYn,
          "useYn": useYn, 
          "regrNm":regrNm, 
          "regrId":regrId,
          "modrNm": modrNm,
          "modrId": modrId
        })
      );
      final taxRes = TaxResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }

  Future<({SaleResponseModel taxRes, String invoice})> postSale({
    required String traderInvoiceNumber,
    required int invoiceNumber,
    required int originalInvoiceNumber,
    String? customerTaxPin,
    String? customerName,
    String customerPhoneNumber = '',
    SaleRecieptCode saleRecieptCode = SaleRecieptCode.sale,
    PaymentMethod paymentMethod = PaymentMethod.cash,
    TransactionProgresCode transactionProgresCode = TransactionProgresCode.approved,
    required DateTime saleDate,
    DateTime? validatedDate,
    DateTime? stockReleaseDate,
    DateTime? cancelRequestDate,
    DateTime? canceledDate,
    DateTime? creditNoteDate,
    CreditNoteReasonCode? creditNoteReasonCode,
    List<SaleProductModel> saleProducts = const [],
    String? remarks,
    String registrantId = '',
    String registrantName = '',
    String modifierId = '',
    String modifierName = '',
  })async{
    Uri uri = Uri.parse(baseUrl);
    uri = uri.resolve('trnsSales/saveSales');

    double taxableAmountA = 0;
    double taxableAmountB = 0;
    double taxableAmountC = 0;
    double taxableAmountD = 0;
    double taxableAmountE = 0;
    double taxableAmountF = 0;

    double totalTaxableAmount = 0;
    double totalAmount = 0;
    double totalDiscountAmount = 0;

    double taxAmountA = 0;
    double taxAmountB = 0;
    double taxAmountC = 0;
    double taxAmountD = 0;
    double taxAmountE = 0;
    double taxAmountF = 0;

    for (var item in saleProducts) {
      totalAmount += item.supplyAmount;
      double taxAmountRaw = (item.supplyAmount * item.taxType.value / (1+ item.taxType.value)).toDouble();
      double taxAmount = (taxAmountRaw * 100).ceil() / 100;
      double tm = ((item.supplyAmount - taxAmount) * 100).ceil() / 100;
      totalDiscountAmount += item.discountAmount;
      switch (item.taxType) {
        case TaxType.a:
          taxableAmountA += tm;
          taxAmountA += taxAmount;
          totalTaxableAmount += tm;
          break;
        case TaxType.b:
          taxableAmountB += tm;
          totalTaxableAmount += tm;
          taxAmountB += taxAmount;
        case TaxType.f:
          taxableAmountF += tm;
          totalTaxableAmount += tm;
          taxAmountF += taxAmount;

          break;
        case TaxType.c:
          taxableAmountC += tm;
          taxAmountC += taxAmount;
          totalTaxableAmount += tm;
          break;
        case TaxType.d:
          taxableAmountD += tm;
          taxAmountD += taxAmount;
          totalTaxableAmount += tm;
          break;
        case TaxType.e:
          taxableAmountE += tm;
          taxAmountE += taxAmount;
          totalTaxableAmount += tm;
          break;
      }
    }

    String cName = (customerName == null|| customerName.isEmpty) ? "" : customerName;
    if(customerTaxPin != null && cName.isEmpty){
      cName = "Customer";
    }

    if(totalTaxableAmount <= 0){
      throw Exception("Amount should be greater than zero");
    }
    customerTaxPin = customerTaxPin?.toUpperCase();

    
    if(customerTaxPin != null){
      if(!kraPinValidate(customerTaxPin)){
        throw Exception("Invalid Customer TIN");
      }
    }

    

    final String body = json.encode({
          "tin": companyTaxPin,
          "bhfId": branchId,
          "trdInvcNo": traderInvoiceNumber,
          "invcNo": invoiceNumber,
          "orgInvcNo": originalInvoiceNumber,
          "custTin": customerTaxPin ?? '',
          "custNm": cName,
          "salesTyCd": saleRecieptCode != SaleRecieptCode.proforma ? "N" : "P",
          "rcptTyCd": saleRecieptCode.code,
          "pmtTyCd": paymentMethod.code,
          "salesSttsCd": transactionProgresCode.code,
          "cfmDt": _formatDate((validatedDate ?? saleDate)),
          "salesDt": _formatDate(saleDate, 8),
          "stockRlsDt": _formatDate(stockReleaseDate),
          "cnclReqDt": _formatDate(cancelRequestDate),
          "cnclDt": _formatDate(canceledDate),
          "rfdDt": _formatDate(creditNoteDate),
          "rfdRsnCd": creditNoteReasonCode?.code,
          "totItemCnt": saleProducts.length,
          "taxblAmtA": taxableAmountA.toDecimalPlaces(2),
          "taxblAmtB": taxableAmountB.toDecimalPlaces(2),
          "taxblAmtC": taxableAmountC.toDecimalPlaces(2),
          "taxblAmtD": taxableAmountD.toDecimalPlaces(2), 
          "taxblAmtE": taxableAmountE.toDecimalPlaces(2),
          "taxblAmtF": taxableAmountF.toDecimalPlaces(2),
          "taxRtA": TaxType.a.value * 100, 
          "taxRtB": TaxType.b.value * 100, 
          "taxRtC":  TaxType.c.value * 100,
          "taxRtD":  TaxType.d.value * 100, 
          "taxRtE":  TaxType.e.value * 100,
          "taxRtF":  TaxType.f.value * 100,
          "taxAmtA": taxAmountA.toDecimalPlaces(2),
          "taxAmtB": taxAmountB.toDecimalPlaces(2),
          "taxAmtC": taxAmountC.toDecimalPlaces(2),
          "taxAmtD": taxAmountD.toDecimalPlaces(2), 
          "taxAmtE": taxAmountE.toDecimalPlaces(2),
          "taxAmtF": taxAmountF.toDecimalPlaces(2),
          "totTaxblAmt": totalTaxableAmount.toDecimalPlaces(2),
          "totTaxAmt": (taxAmountA + taxAmountB + taxAmountC + taxAmountD + taxAmountE + taxAmountF).toDecimalPlaces(2)  ,
          "totAmt": totalAmount.toDecimalPlaces(2), 
          "totalDiscountAmount": totalDiscountAmount.toDecimalPlaces(2), 
          "prchrAcptcYn":"Y",
          "remark": remarks, 
          "regrId": registrantId, 
          "regrNm": registrantName,
          "modrId": modifierId,
          "modrNm": modifierName, 
          "receipt":{
              "custTin": customerTaxPin,
              "custMblNo": customerPhoneNumber,
              "rptNo":invoiceNumber,
              "trdeNm": cName, 
              "adrs":"",
              "topMsg":"Shopwithus",
              "btmMsg":"Welcome", 
              "prchrAcptcYn":"Y"
              }, 
          "itemList": saleProducts.toMap()
      });

    
    try {
      // print(body);
      final res = await http.post(
        uri,
        headers: _headers,
        body: body
      );
      final taxRes = SaleResponseModel.fromMap(json.decode(res.body));
      taxRes.taxableAmountA = taxableAmountA;
      taxRes.taxableAmountB = taxableAmountB;
      taxRes.taxableAmountC = taxableAmountC;
      taxRes.taxableAmountD = taxableAmountD;
      taxRes.taxableAmountE = taxableAmountE;
      taxRes.taxableAmountF = taxableAmountF;

      taxRes.taxAmountA = taxAmountA;
      taxRes.taxAmountB = taxAmountB;
      taxRes.taxAmountC = taxAmountC;
      taxRes.taxAmountD = taxAmountD;
      taxRes.taxAmountE = taxAmountE;
      taxRes.taxAmountF = taxAmountF;
      return (taxRes: taxRes, invoice: body );
    } catch (_) {
      rethrow;
    }
  }



  Future<TaxResponseModel> savePurchases({
    required int invoiceNumber,
    required int originalInvoiceNumber,
    String? supplyerTaxPin,
    String? supplyerBranchId,
    String? supplyerName,
    String? spplrInvcNo,
    String? spplrSdcId,
    String customerPhoneNumber = '',
    PurchaseRecieptCode purchaseRecieptCode = PurchaseRecieptCode.purchase,
    PaymentMethod paymentMethod = PaymentMethod.cash,
    RegistrationType registrationType = RegistrationType.manual,
    TransactionType transactionType = TransactionType.normal,
    TransactionProgresCode transactionProgresCode = TransactionProgresCode.approved,
    required DateTime purchaseDate,
    DateTime? validatedDate,
    DateTime? stockReleaseDate,
    DateTime? cancelRequestDate,
    DateTime? canceledDate,
    DateTime? creditNoteDate,
    DateTime? warehousingDate,
    CreditNoteReasonCode? creditNoteReasonCode,
    List<PurchaseProductModel> purchaseProducts = const [],
    String? remarks,
    required String registrantId,
    required String registrantName,
    required String modifierId,
    required String modifierName,
  })async{
    Uri uri = Uri.parse(baseUrl);
    uri = uri.resolve('trnsPurchase/savePurchases');

    double taxableAmountA = 0;
    double taxableAmountB = 0;
    double taxableAmountC = 0;
    double taxableAmountD = 0;
    double taxableAmountE = 0;
    double taxableAmountF = 0;

    double totalTaxableAmount = 0;
    double totalAmount = 0;

    
    double taxAmountA = 0;
    double taxAmountB = 0;
    double taxAmountC = 0;
    double taxAmountD = 0;
    double taxAmountE = 0;
    double taxAmountF = 0;

    for (var item in purchaseProducts) {
      totalAmount += item.quantity * item.price;
      double taxAmountRaw = (item.supplyAmount * item.taxType.value / (1+ item.taxType.value)).toDouble();
      double taxAmount = (taxAmountRaw * 100).ceil() / 100;
      double tm = ((item.supplyAmount - taxAmount) * 100).ceil() / 100;
      switch (item.taxType) {
        case TaxType.a:
          taxableAmountA += tm;
          taxAmountA += taxAmount;
          break;
        case TaxType.b:
          taxableAmountB += tm;
          totalTaxableAmount += tm;
          taxAmountB += taxAmount;

          break;
        case TaxType.f:
          taxableAmountF += tm;
          totalTaxableAmount += tm;
          taxAmountF += taxAmount;

          break;
        case TaxType.c:
          taxableAmountC += tm;
          taxAmountC += taxAmount;
          totalTaxableAmount += tm;
          break;
        case TaxType.d:
          taxableAmountD += tm;
          taxAmountD += taxAmount;
          totalTaxableAmount += tm;
          break;
        case TaxType.e:
          taxableAmountE += tm;
          taxAmountE += taxAmount;
          totalTaxableAmount += tm;
          break;
      }
    }

    final String body = json.encode({
          "tin": companyTaxPin,
          "bhfId": branchId,
          "invcNo": invoiceNumber,
          "orgInvcNo": originalInvoiceNumber,

          "spplrTin": supplyerTaxPin,
          "spplrBhfId": supplyerBranchId,
          "spplrNm": supplyerName,
          "spplrInvcNo": spplrInvcNo,
          "spplrSdcId": spplrSdcId,

          "regTyCd": registrationType.code,
          "pchsTyCd": transactionType.code,
          "pchsSttsCd": transactionProgresCode.code,
          "rcptTyCd": purchaseRecieptCode.code,

          "pmtTyCd": paymentMethod.code,
          "cfmDt": _formatDate((validatedDate ?? purchaseDate)),
          "pchsDt": _formatDate(purchaseDate, 8),
          "cnclReqDt": _formatDate(cancelRequestDate),
          "cnclDt": _formatDate(canceledDate),
          "rfdDt": _formatDate(creditNoteDate),
          "wrhsDt": _formatDate(warehousingDate),
          "rfdRsnCd": creditNoteReasonCode?.code,
          "totItemCnt": purchaseProducts.length,
          "taxblAmtA": taxableAmountA.toDecimalPlaces(2),
          "taxblAmtB": taxableAmountB.toDecimalPlaces(2),
          "taxblAmtC": taxableAmountC.toDecimalPlaces(2),
          "taxblAmtD": taxableAmountD.toDecimalPlaces(2), 
          "taxblAmtE": taxableAmountE.toDecimalPlaces(2),
          "taxblAmtF": taxableAmountF.toDecimalPlaces(2),
          "taxRtA": TaxType.a.value * 100, 
          "taxRtB": TaxType.b.value * 100, 
          "taxRtC":  TaxType.c.value * 100,
          "taxRtD":  TaxType.d.value * 100, 
          "taxRtE":  TaxType.e.value * 100,
          "taxRtF":  TaxType.f.value * 100,
          "taxAmtA": taxAmountA.toDecimalPlaces(2),
          "taxAmtB": taxAmountB.toDecimalPlaces(2),
          "taxAmtC": taxAmountC.toDecimalPlaces(2),
          "taxAmtD": taxAmountD.toDecimalPlaces(2), 
          "taxAmtE": taxAmountE.toDecimalPlaces(2),
          "taxAmtF": taxAmountF.toDecimalPlaces(2),
          "totTaxblAmt": totalTaxableAmount.toDecimalPlaces(2),
          "totTaxAmt": (taxAmountB.toDecimalPlaces(2) + taxAmountE.toDecimalPlaces(2) + taxAmountF.toDecimalPlaces(2) ),
          "totAmt": totalAmount.toDecimalPlaces(2), 
          "prchrAcptcYn":"Y",
          "remark": remarks, 
          "regrId": registrantId, 
          "regrNm": registrantName,
          "modrId": modifierId,
          "modrNm": modifierName, 
          "itemList": purchaseProducts.toMap()
      });


      // print('.......................');
      // print(body);

    
    try {
      final res = await http.post(
        uri,
        headers: _headers,
        body: body
      );
      final taxRes = SaleResponseModel.fromMap(json.decode(res.body));
      taxRes.taxableAmountA = taxAmountA;
      taxRes.taxableAmountB = taxAmountB;
      taxRes.taxableAmountC = taxAmountC;
      taxRes.taxableAmountD = taxAmountD;
      taxRes.taxableAmountE = taxAmountE;
      taxRes.taxableAmountF = taxAmountF;
      // print(taxRes.resultCd);
      // print(taxRes.resultMsg);
      // print(taxRes.data);
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }

  Future<TaxResponseModel> saveStockIO({
    required int storeAndReleasNumber,
    required int originalStoreAndReleasNumber,
    RegistrationType registrationType = RegistrationType.manual,
    String? customerTin,
    String? customerName,
    String? customerBranchId,
    required String storeAndReleaseTypeCode,
    required DateTime occuredDate,
    List<StockProductModel> stockProducts = const [],
    String? remarks,
    required String registrantId,
    required String registrantName,
    required String modifierId,
    required String modifierName,
  })async{
    List<StockProductModel> _stockProducts = stockProducts.where((x)=>int.tryParse(x.itemTypeCode ?? '0') != 3).toList();
    Uri uri = Uri.parse(baseUrl);
    uri = uri.resolve('stock/saveStockItems');



    double totalTaxableAmount = 0;
    double totalAmount = 0;

    
    double taxAmountA = 0;
    double taxAmountB = 0;
    double taxAmountC = 0;
    double taxAmountD = 0;
    double taxAmountE = 0;
    double taxAmountF = 0;

    for (var item in _stockProducts) {
      totalAmount += item.supplyAmount;
      double taxAmountRaw = (item.supplyAmount * item.taxType.value / (1+ item.taxType.value)).toDouble();
      double taxAmount = (taxAmountRaw * 100).ceil() / 100;
      double tm = ((item.supplyAmount - taxAmount) * 100).ceil() / 100;


      switch (item.taxType) {
        case TaxType.a:
          totalTaxableAmount += tm;
          taxAmountA += taxAmount;
          break;
        case TaxType.b:
          totalTaxableAmount += tm;
          taxAmountB += taxAmount;
        case TaxType.f:
          totalTaxableAmount += tm;
          taxAmountF += taxAmount;

          break;
        case TaxType.c:
          totalTaxableAmount += tm;
          taxAmountC += taxAmount;
          break;
        case TaxType.d:
          totalTaxableAmount += tm;
          taxAmountD += taxAmount;
          break;
        case TaxType.e:
          totalTaxableAmount += tm;
          taxAmountE += taxAmount;
          break;
      }
    }


    final String body = json.encode({
          "tin": companyTaxPin,
          "bhfId": branchId,
          "sarNo": storeAndReleasNumber,
          "orgSarNo": originalStoreAndReleasNumber,
          "regTyCd": registrationType.code,
          "custTin": customerTin ?? '',
          "custNm": customerName ?? '',
          "custBhfId": customerBranchId,
          "sarTyCd": storeAndReleaseTypeCode,
          "ocrnDt": _formatDate(occuredDate, 8),
          "totItemCnt": _stockProducts.length,
          "totTaxblAmt": totalTaxableAmount.toDecimalPlaces(2), 
          "totTaxAmt": ((taxAmountA +taxAmountB + taxAmountC + taxAmountD + taxAmountE + taxAmountF) * 100).ceil() / 100,
          "totAmt": totalAmount.toDecimalPlaces(2),
          "remark": remarks, 
          "regrId": registrantId, 
          "regrNm": registrantName,
          "modrId": modifierId,
          "modrNm": modifierName, 
          "itemList": _stockProducts.toMap()
      });

    
    try {
      // print(body);
      final res = await http.post(
        uri,
        headers: _headers,
        body: body
      );
      final taxRes = TaxResponseModel.fromMap(json.decode(res.body));
      return taxRes;
    } catch (_) {
      rethrow;
    }
  }

}