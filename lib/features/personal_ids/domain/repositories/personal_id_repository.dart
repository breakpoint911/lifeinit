import 'dart:io';
import '../entities/personal_id.dart';

abstract class PersonalIdRepository {
  Stream<List<PersonalId>> getPersonalIds();
  Future<void> addPersonalId(PersonalId personalId, File document);
  Future<void> deletePersonalId(PersonalId personalId);
}
