extension DoubleFormater on double{
  double toDecimalPlaces(int decimalPlaces){
    return double.parse(toStringAsFixed(decimalPlaces));
  }
}