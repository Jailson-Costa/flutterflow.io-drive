import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'editar_hora_widget.dart' show EditarHoraWidget;
import 'package:flutter/material.dart';

class EditarHoraModel extends FlutterFlowModel<EditarHoraWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Hora widget.
  String? horaValue;
  FormFieldController<String>? horaValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
