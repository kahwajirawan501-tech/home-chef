class AddressModel {
  String ?id;
  String? address;
  String? appartment;
  String? labelAs;



  AddressModel({this.id,this.address, this.appartment,this.labelAs});

  AddressModel.fromJson(Map<String, dynamic> json) {
    id=json["id"];
    address = json['address'];
    appartment = json['appartment'];
    labelAs=json['labelAs'];

  }

}