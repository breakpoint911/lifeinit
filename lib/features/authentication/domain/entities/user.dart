// It is completely independent of Firebase or any other data source.
class User {
  final String uid;
  final String? email;
  final String? name;

  User({required this.uid, this.email, this.name});
}
