import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'cadastro_veiculos_widget.dart' show CadastroVeiculosWidget;
import 'package:flutter/material.dart';

class CadastroVeiculosModel extends FlutterFlowModel<CadastroVeiculosWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for marca widget.
  String? marcaValue;
  FormFieldController<String>? marcaValueController;
  // State field(s) for modelo widget.
  FocusNode? modeloFocusNode;
  TextEditingController? modeloTextController;
  String? Function(BuildContext, String?)? modeloTextControllerValidator;
  String? _modeloTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ex: Corolla, Civic, Golf is required';
    }

    return null;
  }

  // State field(s) for ano widget.
  FocusNode? anoFocusNode;
  TextEditingController? anoTextController;
  String? Function(BuildContext, String?)? anoTextControllerValidator;
  String? _anoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ex: 2020 is required';
    }

    return null;
  }

  // State field(s) for placa widget.
  FocusNode? placaFocusNode;
  TextEditingController? placaTextController;
  String? Function(BuildContext, String?)? placaTextControllerValidator;
  String? _placaTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ex: ABC-1234 is required';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    modeloTextControllerValidator = _modeloTextControllerValidator;
    anoTextControllerValidator = _anoTextControllerValidator;
    placaTextControllerValidator = _placaTextControllerValidator;
  }

  @override
  void dispose() {
    modeloFocusNode?.dispose();
    modeloTextController?.dispose();

    anoFocusNode?.dispose();
    anoTextController?.dispose();

    placaFocusNode?.dispose();
    placaTextController?.dispose();
  }
}
