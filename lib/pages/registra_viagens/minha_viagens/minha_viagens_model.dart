import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'minha_viagens_widget.dart' show MinhaViagensWidget;
import 'package:flutter/material.dart';

class MinhaViagensModel extends FlutterFlowModel<MinhaViagensWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Origem widget.
  String? origemValue;
  FormFieldController<String>? origemValueController;
  // State field(s) for Destino widget.
  String? destinoValue;
  FormFieldController<String>? destinoValueController;
  // State field(s) for Vagas widget.
  String? vagasValue;
  FormFieldController<String>? vagasValueController;
  // State field(s) for Hora widget.
  String? horaValue;
  FormFieldController<String>? horaValueController;
  DateTime? datePicked;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
