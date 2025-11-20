import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'editar_destino_widget.dart' show EditarDestinoWidget;
import 'package:flutter/material.dart';

class EditarDestinoModel extends FlutterFlowModel<EditarDestinoWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Destino widget.
  String? destinoValue;
  FormFieldController<String>? destinoValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
