
import 'package:etims_tax_service/etims_tax_service.dart';

Future<void> main() async {
  final EtimsTaxService etimsTaxService = EtimsTaxService(
    baseUrl: 'http://etims.saharafcs.com:8088',
    companyTaxPin: 'P052364069I',
    branchId: '01',
    deviceSerialNumber: 'MXL9193L4F-1'
  );


  // lastReqDt: DateTime(2024,01,20)
  final res = await etimsTaxService.updateImportItems(
    taskCd: '2231943', 
    dclDe: '20191217', 
    itemSeq: 1, 
    hsCd: '1231531231', 
    itemClsCd: '5022110801', 
    itemCd: 'KE1NTXU0000001', 
    imptItemSttsCd: '1', 
    modrNm: 'Admin', 
    modrId: 'Admin'
  );
  print(res.resultCd);
  print(res.resultMsg);
  print(res.data);
}
