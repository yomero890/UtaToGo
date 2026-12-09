import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'administrador_widget.dart' show AdministradorWidget;
import 'package:flutter/material.dart';

class AdministradorModel extends FlutterFlowModel<AdministradorWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for categoriaDropDown widget.
  String? categoriaDropDownValue;
  FormFieldController<String>? categoriaDropDownValueController;
  // State field(s) for nombreProducto widget.
  FocusNode? nombreProductoFocusNode;
  TextEditingController? nombreProductoTextController;
  String? Function(BuildContext, String?)?
      nombreProductoTextControllerValidator;
  // State field(s) for descripcionProducto widget.
  FocusNode? descripcionProductoFocusNode;
  TextEditingController? descripcionProductoTextController;
  String? Function(BuildContext, String?)?
      descripcionProductoTextControllerValidator;
  // State field(s) for precioProducto widget.
  FocusNode? precioProductoFocusNode;
  TextEditingController? precioProductoTextController;
  String? Function(BuildContext, String?)?
      precioProductoTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();
    nombreProductoFocusNode?.dispose();
    nombreProductoTextController?.dispose();

    descripcionProductoFocusNode?.dispose();
    descripcionProductoTextController?.dispose();

    precioProductoFocusNode?.dispose();
    precioProductoTextController?.dispose();
  }
}
