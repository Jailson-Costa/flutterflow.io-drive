import '../database.dart';

class CadastroVeiculoTable extends SupabaseTable<CadastroVeiculoRow> {
  @override
  String get tableName => 'cadastro_veiculo';

  @override
  CadastroVeiculoRow createRow(Map<String, dynamic> data) =>
      CadastroVeiculoRow(data);
}

class CadastroVeiculoRow extends SupabaseDataRow {
  CadastroVeiculoRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CadastroVeiculoTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get nome => getField<String>('nome');
  set nome(String? value) => setField<String>('nome', value);

  String? get veiculo => getField<String>('veiculo');
  set veiculo(String? value) => setField<String>('veiculo', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get marca => getField<String>('marca');
  set marca(String? value) => setField<String>('marca', value);

  String? get modelo => getField<String>('modelo');
  set modelo(String? value) => setField<String>('modelo', value);

  String? get placa => getField<String>('placa');
  set placa(String? value) => setField<String>('placa', value);

  String? get ano => getField<String>('ano');
  set ano(String? value) => setField<String>('ano', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  String? get contato => getField<String>('contato');
  set contato(String? value) => setField<String>('contato', value);
}
