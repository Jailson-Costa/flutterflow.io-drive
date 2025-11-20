import '../database.dart';

class GerarCodigoViagemTable extends SupabaseTable<GerarCodigoViagemRow> {
  @override
  String get tableName => 'gerarCodigoViagem';

  @override
  GerarCodigoViagemRow createRow(Map<String, dynamic> data) =>
      GerarCodigoViagemRow(data);
}

class GerarCodigoViagemRow extends SupabaseDataRow {
  GerarCodigoViagemRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => GerarCodigoViagemTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get gerarCodigoViagem => getField<String>('gerar_Codigo_Viagem');
  set gerarCodigoViagem(String? value) =>
      setField<String>('gerar_Codigo_Viagem', value);
}
