import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'producto_card_widget.dart' show ProductoCardWidget;
import 'package:flutter/material.dart';

class ProductoCardModel extends FlutterFlowModel<ProductoCardWidget> {
  ///  Local state fields for this component.

  ProductosRecord? producto;

  ///  State fields for stateful widgets in this component.

  // State field(s) for CountController widget.
  int? countControllerValue;
  // Stores action output result for [Custom Action - actualizarCarrito] action in CountController widget.
  List<ItemPedidoStruct>? carritoActualizado;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
