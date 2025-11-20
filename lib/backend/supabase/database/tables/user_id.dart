import '../database.dart';

class UserIdTable extends SupabaseTable<UserIdRow> {
  @override
  String get tableName => 'user_id';

  @override
  UserIdRow createRow(Map<String, dynamic> data) => UserIdRow(data);
}

class UserIdRow extends SupabaseDataRow {
  UserIdRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UserIdTable();

  int get userId => getField<int>('user_id')!;
  set userId(int value) => setField<int>('user_id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get usuarioId => getField<String>('usuario_id');
  set usuarioId(String? value) => setField<String>('usuario_id', value);
}
