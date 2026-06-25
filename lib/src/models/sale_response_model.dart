import 'package:etims_tax_service/src/models/tax_response_model.dart';

class SaleResponseModel extends TaxResponseModel {
  SaleResponseModel.fromMap(Map map) : super.fromMap(map){
    Map m = map['data'] ?? {};
    rcptNo = int.tryParse(m['rcptNo'].toString());
    intrlData = m['intrlData']?.toString();
    rcptSign = m['rcptSign']?.toString();
    totRcptNo = int.tryParse(m['totRcptNo'].toString());
    vsdcRcptPbctDate = m['vsdcRcptPbctDate']?.toString();
    sdcId = m['sdcId']?.toString();
    mrcNo = m['mrcNo']?.toString();
  }

  int? rcptNo;
  String? intrlData;
  String? rcptSign;
  int? totRcptNo;
  String? vsdcRcptPbctDate;
  String? sdcId;
  String? mrcNo;

  double taxableAmountA = 0;
  double taxableAmountB = 0;
  double taxableAmountC = 0;
  double taxableAmountD = 0;
  double taxableAmountE = 0;
  double taxableAmountF = 0;

  double taxAmountA = 0;
  double taxAmountB = 0;
  double taxAmountC = 0;
  double taxAmountD = 0;
  double taxAmountE = 0;
  double taxAmountF = 0;
}