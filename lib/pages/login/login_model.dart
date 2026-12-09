import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'login_widget.dart' show LoginWidget;
import 'package:flutter/material.dart';

class LoginModel extends FlutterFlowModel<LoginWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for ingresar_correo widget.
  FocusNode? ingresarCorreoFocusNode;
  TextEditingController? ingresarCorreoTextController;
  String? Function(BuildContext, String?)?
      ingresarCorreoTextControllerValidator;
  // State field(s) for ingresar_contrasena widget.
  late FocusNode ingresarContrasenaPasswordVisibilityFocusNode;
  FocusNode? ingresarContrasenaFocusNode;
  TextEditingController? ingresarContrasenaTextController;
  late bool ingresarContrasenaVisibility;
  String? Function(BuildContext, String?)?
      ingresarContrasenaTextControllerValidator;
  // State field(s) for crear_correo widget.
  FocusNode? crearCorreoFocusNode;
  TextEditingController? crearCorreoTextController;
  String? Function(BuildContext, String?)? crearCorreoTextControllerValidator;
  // State field(s) for crear_contrasena widget.
  late FocusNode crearContrasenaPasswordVisibilityFocusNode;
  FocusNode? crearContrasenaFocusNode;
  TextEditingController? crearContrasenaTextController;
  late bool crearContrasenaVisibility;
  String? Function(BuildContext, String?)?
      crearContrasenaTextControllerValidator;
  // State field(s) for confirmar_contrasena widget.
  late FocusNode confirmarContrasenaPasswordVisibilityFocusNode;
  FocusNode? confirmarContrasenaFocusNode;
  TextEditingController? confirmarContrasenaTextController;
  late bool confirmarContrasenaVisibility;
  String? Function(BuildContext, String?)?
      confirmarContrasenaTextControllerValidator;

  @override
  void initState(BuildContext context) {
    ingresarContrasenaPasswordVisibilityFocusNode = FocusNode();
    ingresarContrasenaVisibility = false;
    crearContrasenaPasswordVisibilityFocusNode = FocusNode();
    crearContrasenaVisibility = false;
    confirmarContrasenaPasswordVisibilityFocusNode = FocusNode();
    confirmarContrasenaVisibility = false;
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    ingresarCorreoFocusNode?.dispose();
    ingresarCorreoTextController?.dispose();

    ingresarContrasenaFocusNode?.dispose();
    ingresarContrasenaTextController?.dispose();
    ingresarContrasenaPasswordVisibilityFocusNode.dispose();
    crearCorreoFocusNode?.dispose();
    crearCorreoTextController?.dispose();

    crearContrasenaFocusNode?.dispose();
    crearContrasenaTextController?.dispose();
    crearContrasenaPasswordVisibilityFocusNode.dispose();
    confirmarContrasenaFocusNode?.dispose();
    confirmarContrasenaTextController?.dispose();
    confirmarContrasenaPasswordVisibilityFocusNode.dispose();
  }
}
