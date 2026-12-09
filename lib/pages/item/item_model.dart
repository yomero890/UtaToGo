import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'item_widget.dart' show ItemWidget;
import 'package:flutter/material.dart';

class ItemModel extends FlutterFlowModel<ItemWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for editarNombre widget.
  FocusNode? editarNombreFocusNode;
  TextEditingController? editarNombreTextController;
  String? Function(BuildContext, String?)? editarNombreTextControllerValidator;
  // State field(s) for editarDescripcion widget.
  FocusNode? editarDescripcionFocusNode;
  TextEditingController? editarDescripcionTextController;
  String? Function(BuildContext, String?)?
      editarDescripcionTextControllerValidator;
  // State field(s) for editarPrecio widget.
  FocusNode? editarPrecioFocusNode;
  TextEditingController? editarPrecioTextController;
  String? Function(BuildContext, String?)? editarPrecioTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    editarNombreFocusNode?.dispose();
    editarNombreTextController?.dispose();

    editarDescripcionFocusNode?.dispose();
    editarDescripcionTextController?.dispose();

    editarPrecioFocusNode?.dispose();
    editarPrecioTextController?.dispose();
  }
}
