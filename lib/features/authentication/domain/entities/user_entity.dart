/// User entity — domain layer representation of an authenticated user.
class UserEntity {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? profileImage;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.profileImage,
  });
}
