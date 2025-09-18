enum role {
  PARENT,
  CHILD,
}

abstract class Profile {
  final String uuid;
  final String name;
  final String? profileImageUrl;
  final int age;
  final DateTime birthdate;
  final String? accountNumber;

  const Profile({
    required this.uuid,
    required this.name,
    this.profileImageUrl,
    required this.age,
    required this.birthdate,
    this.accountNumber,
  });

  Map<String, dynamic> toJson();
}

class ChildProfile extends Profile {
  final String? parentUuid;

  const ChildProfile({
    required super.uuid,
    required super.name,
    super.profileImageUrl,
    required super.age,
    required super.birthdate,
    super.accountNumber,
    this.parentUuid,
  });

  factory ChildProfile.fromJson(Map<String, dynamic> json) => ChildProfile(
        uuid: json['uuid'] as String,
        name: json['name'] as String,
        profileImageUrl: json['profileImageUrl'] as String?,
        age: (json['age'] as num).toInt(),
        birthdate: DateTime.parse(json['birthdate'] as String),
        accountNumber: json['accountNumber'] as String?,
        parentUuid: json['parentUuid'] as String?,
      );

  @override
  Map<String, dynamic> toJson() => {
        'uuid': uuid,
        'name': name,
        'profileImageUrl': profileImageUrl,
        'age': age,
        'birthdate': birthdate.toIso8601String(),
        'accountNumber': accountNumber,
        'parentUuid': parentUuid,
      };
}

class ParentProfile extends Profile {
  final List<String>? childUuids;

  const ParentProfile({
    required super.uuid,
    required super.name,
    super.profileImageUrl,
    required super.age,
    required super.birthdate,
    super.accountNumber,
    this.childUuids,
  });

  factory ParentProfile.fromJson(Map<String, dynamic> json) => ParentProfile(
        uuid: json['uuid'] as String,
        name: json['name'] as String,
        profileImageUrl: json['profileImageUrl'] as String?,
        age: (json['age'] as num).toInt(),
        birthdate: DateTime.parse(json['birthdate'] as String),
        accountNumber: json['accountNumber'] as String?,
        childUuids: (json['childUuids'] as List<dynamic>?)?.map((e) => e as String).toList(),
      );

  @override
  Map<String, dynamic> toJson() => {
        'uuid': uuid,
        'name': name,
        'profileImageUrl': profileImageUrl,
        'age': age,
        'birthdate': birthdate.toIso8601String(),
        'accountNumber': accountNumber,
        'childUuids': childUuids,
      };
}
