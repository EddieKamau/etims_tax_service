class TaxResponseModel {
  TaxResponseModel.fromMap(Map map){
    resultCd = map['resultCd'].toString();
    resultMsg = map['resultMsg'].toString();
    resultDt = map['resultDt'].toString();
    try {
      data = Map<String, dynamic>.from(map['data'] ?? {});
    } catch (_) {
      data = {};
    }
  }
  late String resultCd;
  late String resultMsg;
  late String resultDt;
  late Map<String, dynamic> data;
}