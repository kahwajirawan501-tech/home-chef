class AddressModel {
  String ?id;
  double ?lat;
  double ?lng;
  String? appartment;
  String? labelAs;



  AddressModel({this.id,this.lng,this.lat, this.appartment,this.labelAs});

  AddressModel.fromJson(Map<String, dynamic> json) {
    id=json["_id"];
   lat=json["lat"];
   lng=json["lng"];
    appartment = json['appartment'];
    labelAs=json['labelAs'];

  }

}