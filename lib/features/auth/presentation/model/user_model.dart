class UserData {
  final String name;
  final String email;
  final String? phone;
  final UserRole role;

  const UserData({
    required this.name,
    required this.email,
    this.phone,
    required this.role,
  });

  bool get hasPhone => phone != null && phone!.isNotEmpty;
}

enum UserRole { pundit, general }

class AuthRepository {
  static UserData? currentUser;

  static const roles = [
    RoleOption(role: UserRole.pundit, label: 'Pundit', description: 'Access karmakanda, panchanga & professional tools'),
    RoleOption(role: UserRole.general, label: 'General User', description: 'Access festivals, puja guidance & daily rituals'),
  ];
}

class RoleOption {
  final UserRole role;
  final String label;
  final String description;

  const RoleOption({
    required this.role,
    required this.label,
    required this.description,
  });
}