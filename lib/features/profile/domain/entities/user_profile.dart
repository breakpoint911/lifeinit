class UserProfile {
  final String uid;
  final String name;
  final String email;
  final String subscriptionTier; // New field for freemium model

  UserProfile({
    required this.uid,
    required this.name,
    required this.email,
    this.subscriptionTier = 'free', // Default to 'free'
  });
}
