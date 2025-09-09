class Customer {
  int? id;
  String name;
  String dob;
  String nationality;
  String photo;


   Customer({
    this.id,
    required this.name,
    required this.dob,
    required this.nationality,
    required this.photo,
  });


  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'dob': dob,
      'nationality': nationality,
      'photo': photo,
    };
  }

   static Customer fromMap(Map<String, dynamic> map) {
    return Customer(
      id: map['id'],
      name: map['name'],
      dob: map['dob'],
      nationality: map['nationality'],
      photo: map['photo'],
    );
  }
}