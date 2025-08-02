
import 'package:etims_tax_service/etims_tax_service.dart';

Future<void> main() async {
  final EtimsTaxService etimsTaxService = EtimsTaxService(
    baseUrl: 'http://etims.saharafcs.com:8088',
    companyTaxPin: 'P052364069I',
    branchId: '01',
    deviceSerialNumber: 'MXL9193L4F-1'
  );


  // lastReqDt: DateTime(2024,01,20)
  final res = await etimsTaxService.saveItems(
    itemCd: 'KE1NTXU0000006', 
    itemClsCd: '5059690800', 
    itemTyCd: '1', 
    itemNm: 'Test', 
    orgnNatCd: 'KE', 
    pkgUnitCd: 'NET', 
    qtyUnitCd: 'U', 
    taxTyCd: 'B', 
    dftPrc: 2000, 
    isrcAplcbYn: 'N', 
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
