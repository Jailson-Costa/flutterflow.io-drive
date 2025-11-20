// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class Teste3Struct extends BaseStruct {
  Teste3Struct({
    Teste3Struct? teste5,
  }) : _teste5 = teste5;

  // "TESTE5" field.
  Teste3Struct? _teste5;
  Teste3Struct get teste5 => _teste5 ?? Teste3Struct();
  set teste5(Teste3Struct? val) => _teste5 = val;

  void updateTeste5(Function(Teste3Struct) updateFn) {
    updateFn(_teste5 ??= Teste3Struct());
  }

  bool hasTeste5() => _teste5 != null;

  static Teste3Struct fromMap(Map<String, dynamic> data) => Teste3Struct(
        teste5: data['TESTE5'] is Teste3Struct
            ? data['TESTE5']
            : Teste3Struct.maybeFromMap(data['TESTE5']),
      );

  static Teste3Struct? maybeFromMap(dynamic data) =>
      data is Map ? Teste3Struct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'TESTE5': _teste5?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'TESTE5': serializeParam(
          _teste5,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static Teste3Struct fromSerializableMap(Map<String, dynamic> data) =>
      Teste3Struct(
        teste5: deserializeStructParam(
          data['TESTE5'],
          ParamType.DataStruct,
          false,
          structBuilder: Teste3Struct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'Teste3Struct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is Teste3Struct && teste5 == other.teste5;
  }

  @override
  int get hashCode => const ListEquality().hash([teste5]);
}

Teste3Struct createTeste3Struct({
  Teste3Struct? teste5,
}) =>
    Teste3Struct(
      teste5: teste5 ?? Teste3Struct(),
    );
