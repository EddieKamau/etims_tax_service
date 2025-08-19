import 'package:etims_tax_service/src/models/tax_response_model.dart';

class VscuInitResponseModel extends TaxResponseModel {
  VscuInitResponseModel.fromMap(Map map) : super.fromMap(map){
    Map m = map['data']?['info'] ?? {};
    companyTaxPin = m['tin']?.toString();
    companyName = m['taxprNm']?.toString();
    companyTelphoneNumber = m['mgrTelNo']?.toString();
    companyEmail = m['mgrEmail']?.toString();
  }

  String? companyTaxPin;
  String? companyName;
  String? companyTelphoneNumber;
  String? companyEmail;

  
}