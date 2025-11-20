import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'criar_conta_passageiro_widget.dart' show CriarContaPassageiroWidget;
import 'package:flutter/material.dart';

class CriarContaPassageiroModel
    extends FlutterFlowModel<CriarContaPassageiroWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Seunome widget.
  FocusNode? seunomeFocusNode;
  TextEditingController? seunomeTextController;
  String? Function(BuildContext, String?)? seunomeTextControllerValidator;
  String? _seunomeTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'O nome é obrigatório';
    }

    return null;
  }

  // State field(s) for Seutelefone widget.
  FocusNode? seutelefoneFocusNode;
  TextEditingController? seutelefoneTextController;
  String? Function(BuildContext, String?)? seutelefoneTextControllerValidator;
  String? _seutelefoneTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Telefone é obrigatório';
    }

    if (!RegExp('').hasMatch(val)) {
      return 'Telefone é obrigatório';
    }
    return null;
  }

  // State field(s) for Email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  String? _emailTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'O e-mail é obrigatório';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Has to be a valid email address.';
    }
    return null;
  }

  // State field(s) for Senha widget.
  FocusNode? senhaFocusNode;
  TextEditingController? senhaTextController;
  late bool senhaVisibility;
  String? Function(BuildContext, String?)? senhaTextControllerValidator;
  String? _senhaTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Senha é obrigatória';
    }

    if (val.length < 6) {
      return 'Digite no minimo 6 caracteres';
    }

    if (!RegExp('').hasMatch(val)) {
      return 'Invalid text';
    }
    return null;
  }

  @override
  void initState(BuildContext context) {
    seunomeTextControllerValidator = _seunomeTextControllerValidator;
    seutelefoneTextControllerValidator = _seutelefoneTextControllerValidator;
    emailTextControllerValidator = _emailTextControllerValidator;
    senhaVisibility = false;
    senhaTextControllerValidator = _senhaTextControllerValidator;
  }

  @override
  void dispose() {
    seunomeFocusNode?.dispose();
    seunomeTextController?.dispose();

    seutelefoneFocusNode?.dispose();
    seutelefoneTextController?.dispose();

    emailFocusNode?.dispose();
    emailTextController?.dispose();

    senhaFocusNode?.dispose();
    senhaTextController?.dispose();
  }
}
