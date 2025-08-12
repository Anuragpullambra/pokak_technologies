
class UserModel{

  final int id;
  final String title;
  final String image;
  final double price;
  final String description;

  UserModel({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
    required this.description,

  });

  factory UserModel.fromJson(Map<String,dynamic>json){
    return UserModel(
      id: json['id'],
      title: json['title'],
      image: json['image'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
    );
  }

}