import 'dart:io';
import '../../domain/entities/personal_id.dart';
import '../../domain/repositories/personal_id_repository.dart';
import '../datasource/personal_id_remote_datasource.dart';
import '../model/personal_id_model.dart';

class PersonalIdRepositoryImpl implements PersonalIdRepository {
  final PersonalIdRemoteDataSource remoteDataSource;

  PersonalIdRepositoryImpl(this.remoteDataSource);

  @override
  Stream<List<PersonalId>> getPersonalIds() =>
      remoteDataSource.getPersonalIds();

  @override
  Future<void> addPersonalId(PersonalId personalId, File document) {
    final model = PersonalIdModel(
      id: personalId.id,
      idType: personalId.idType,
      idNumber: personalId.idNumber,
    );
    return remoteDataSource.addPersonalId(model, document);
  }
}
