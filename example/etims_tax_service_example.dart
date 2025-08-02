
import 'package:etims_tax_service/etims_tax_service.dart';

Future<void> main() async {
  final EtimsTaxService etimsTaxService = EtimsTaxService(
    baseUrl: 'http://etims.saharafcs.com:8088',
    companyTaxPin: 'P052364069I',
    branchId: '01',
    deviceSerialNumber: 'MXL9193L4F-1'
  );


  // lastReqDt: DateTime(2024,01,20)
  final res = await etimsTaxService.saveBrancheCustomers(
    custNo: '999991113', 
    custTin: 'A123456789Z', 
    custNm: 'MTEJA LIMITED', 
    useYn: 'Y', 
    regrNm: 'Admin', 
    regrId: 'Admin', 
    modrNm: 'Admin', 
    modrId: 'Admin'
  );
  print(res.resultCd);
  print(res.resultMsg);
  print(res.data);
}
