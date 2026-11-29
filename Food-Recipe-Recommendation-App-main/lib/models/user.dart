class User {
  final String id;
  final String name;
  final String email;
  final String? profileImage;
  final String? bio;
  final List<String> favoriteRecipeIds;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.profileImage,
    this.bio,
    this.favoriteRecipeIds = const [],
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      profileImage: json['profileImage'] as String?,
      bio: json['bio'] as String?,
      favoriteRecipeIds: List<String>.from(json['favoriteRecipeIds'] as List? ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'profileImage': profileImage,
      'bio': bio,
      'favoriteRecipeIds': favoriteRecipeIds,
    };
  }

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? profileImage,
    String? bio,
    List<String>? favoriteRecipeIds,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImage: profileImage ?? this.profileImage,
      bio: bio ?? this.bio,
      favoriteRecipeIds: favoriteRecipeIds ?? this.favoriteRecipeIds,
    );
  }
}
