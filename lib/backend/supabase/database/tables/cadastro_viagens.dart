import '../database.dart';

class CadastroViagensTable extends SupabaseTable<CadastroViagensRow> {
  @override
  String get tableName => 'cadastro_viagens';

  @override
  CadastroViagensRow createRow(Map<String, dynamic> data) =>
      CadastroViagensRow(data);
}

class CadastroViagensRow extends SupabaseDataRow {
  CadastroViagensRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CadastroViagensTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get nome => getField<String>('Nome');
  set nome(String? value) => setField<String>('Nome', value);

  String? get img => getField<String>('img');
  set img(String? value) => setField<String>('img', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get orig => getField<String>('orig');
  set orig(String? value) => setField<String>('orig', value);

  String? get dest => getField<String>('dest');
  set dest(String? value) => setField<String>('dest', value);

  String? get vagas => getField<String>('vagas');
  set vagas(String? value) => setField<String>('vagas', value);

  String? get hora => getField<String>('hora');
  set hora(String? value) => setField<String>('hora', value);

  String? get valorPassagem => getField<String>('valor_passagem');
  set valorPassagem(String? value) => setField<String>('valor_passagem', value);

  DateTime? get dataField => getField<DateTime>('data_');
  set dataField(DateTime? value) => setField<DateTime>('data_', value);

  String? get contato => getField<String>('contato');
  set contato(String? value) => setField<String>('contato', value);

  String? get gerarCodigoViagem => getField<String>('gerarCodigoViagem');
  set gerarCodigoViagem(String? value) =>
      setField<String>('gerarCodigoViagem', value);

  bool? get onOff => getField<bool>('OnOff');
  set onOff(bool? value) => setField<bool>('OnOff', value);

  String? get patrocinad => getField<String>('patrocinad');
  set patrocinad(String? value) => setField<String>('patrocinad', value);
}
