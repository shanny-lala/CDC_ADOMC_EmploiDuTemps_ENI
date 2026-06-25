import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/dio_client.dart';
import 'groupe_model.dart';

part 'groupe_repository.g.dart';

@riverpod
class GroupeRepository extends _$GroupeRepository {
  @override
  Future<List<Groupe>> build() async {
    return _fetchGroupes();
  }

  Future<List<Groupe>> _fetchGroupes() async {
    final dio = ref.read(dioClientProvider);
    final response = await dio.get('/groupes');
    return (response.data as List)
        .map((json) => Groupe.fromJson(json))
        .toList();
  }

  Future<void> addGroupe(Groupe groupe) async {
    final dio = ref.read(dioClientProvider);
    await dio.post('/groupes', data: groupe.toJson()..remove('id'));
    ref.invalidateSelf();
  }

  Future<void> updateGroupe(String id, Groupe groupe) async {
    final dio = ref.read(dioClientProvider);
    await dio.put('/groupes/$id', data: groupe.toJson()..remove('id'));
    ref.invalidateSelf();
  }

  Future<void> deleteGroupe(String id) async {
    final dio = ref.read(dioClientProvider);
    await dio.delete('/groupes/$id');
    ref.invalidateSelf();
  }
}
