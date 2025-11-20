import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'editar_vagas_widget.dart' show EditarVagasWidget;
import 'package:flutter/material.dart';

class EditarVagasModel extends FlutterFlowModel<EditarVagasWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Vagas widget.
  String? vagasValue;
  FormFieldController<String>? vagasValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
