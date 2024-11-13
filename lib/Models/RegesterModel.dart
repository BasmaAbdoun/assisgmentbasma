class Regestermodel
{
  bool Token;
  Regestermodel({required this.Token});
  factory Regestermodel.fromtoken(Map<String,dynamic>json)
  {
    return Regestermodel(Token: json['status']);
  }
}
