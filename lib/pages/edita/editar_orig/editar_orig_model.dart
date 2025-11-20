import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'editar_orig_widget.dart' show EditarOrigWidget;
import 'package:flutter/material.dart';

class EditarOrigModel extends FlutterFlowModel<EditarOrigWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Origem widget.
  String? origemValue;
  FormFieldController<String>? origemValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
