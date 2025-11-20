import '../database.dart';

class EntrouEmContatoTable extends SupabaseTable<EntrouEmContatoRow> {
  @override
  String get tableName => 'Entrou em contato';

  @override
  EntrouEmContatoRow createRow(Map<String, dynamic> data) =>
      EntrouEmContatoRow(data);
}

class EntrouEmContatoRow extends SupabaseDataRow {
  EntrouEmContatoRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => EntrouEmContatoTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get nomePassageiro => getField<String>('Nome_passageiro');
  set nomePassageiro(String? value) =>
      setField<String>('Nome_passageiro', value);

  String? get dataField => getField<String>('Data');
  set dataField(String? value) => setField<String>('Data', value);

  String? get origem => getField<String>('Origem');
  set origem(String? value) => setField<String>('Origem', value);

  String? get destino => getField<String>('Destino');
  set destino(String? value) => setField<String>('Destino', value);

  String? get userIdPassageiro => getField<String>('user_id_passageiro');
  set userIdPassageiro(String? value) =>
      setField<String>('user_id_passageiro', value);

  String? get motorista => getField<String>('Motorista');
  set motorista(String? value) => setField<String>('Motorista', value);

  String? get userIdMotorista => getField<String>('user_id_motorista');
  set userIdMotorista(String? value) =>
      setField<String>('user_id_motorista', value);
}
