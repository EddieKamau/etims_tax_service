
import 'package:etims_tax_service/etims_tax_service.dart';
import 'package:etims_tax_service/src/models/stock_product_model.dart';

Future<void> main() async {
  final EtimsTaxService etimsTaxService = EtimsTaxService(
    baseUrl: 'http://etims.saharafcs.com:8088',
    companyTaxPin: 'P052364069I',
    branchId: '01',
    deviceSerialNumber: 'MXL9193L4F-1'
  );


  // lastReqDt: DateTime(2024,01,20)
  final res = await etimsTaxService.saveStockIO(
    storeAndReleasNumber: 2,
    originalStoreAndReleasNumber: 2,
    occuredDate: DateTime.now(),
    registrantId: 'Admin',
    registrantName: 'Admin',
    modifierId: 'Admin',
    modifierName: 'Admin',
    storeAndReleaseTypeCode: '11',
    stockProducts: [
      StockProductModel(itemCode: 'KE1NTXU0000001', itemName: 'TEST', quantity: 1, price: 1000, itemClassCode: '5059690800'),
      StockProductModel(itemCode: 'KE1NTXU0000002', itemName: 'TEST 2', quantity: 1, price: 1000, itemClassCode: '5059690800'),
    ]
  );
  print(res.resultCd);
  print(res.resultMsg);
  print(res.data);
}
