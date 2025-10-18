
class ProfileModel {
  final String id;
  final String firstName;
  final String picture;
  final int age;
  final String city;
  final String country;

  ProfileModel({
    required this.id,
    required this.firstName,
    required this.picture,
    required this.age,
    required this.city,
    required this.country,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    final login = json['login'] ?? {};
    final name = json['name'] ?? {};
    final picture = json['picture'] ?? {};
    final dob = json['dob'] ?? {};
    final location = json['location'] ?? {};

    return ProfileModel(
      id: login['uuid'] ?? '${json.hashCode}',
      firstName: name['first'] ?? '',
      picture: picture['large'] ?? '',
      age: dob['age'] ?? '',
      city: location['city'] ?? '',
      country: location['country'] ?? ''
    );
  }
}
