import 'package:etims_tax_service/etims_tax_service.dart';

Future<void> main() async {
  final EtimsTaxService etimsTaxService = EtimsTaxService(
    baseUrl: 'http://etims.saharafcs.com:8088',
    companyTaxPin: 'P052364069I',
    branchId: '01',
    deviceSerialNumber: 'MXL9193L4F-1'
  );


  // lastReqDt: DateTime(2024,01,20)
  final res = await etimsTaxService.selectCodes(
    lastReqDt: DateTime(2018,01,01)
  );
  print(res.resultCd);
  print(res.resultMsg);
  print(res.allCodes.length);
  // print(json.encode(res.data));
}
