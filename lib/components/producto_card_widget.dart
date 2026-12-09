import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_count_controller.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'producto_card_model.dart';
export 'producto_card_model.dart';

class ProductoCardWidget extends StatefulWidget {
  const ProductoCardWidget({
    super.key,
    required this.producto,
  });

  final ProductosRecord? producto;

  @override
  State<ProductoCardWidget> createState() => _ProductoCardWidgetState();
}

class _ProductoCardWidgetState extends State<ProductoCardWidget> {
  late ProductoCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProductoCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Text(
          valueOrDefault<String>(
            widget.producto?.nombre,
            'h',
          ),
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                font: GoogleFonts.plusJakartaSans(
                  fontWeight:
                      FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
              ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8.0),
          child: Image.network(
            '',
            width: 200.0,
            height: 200.0,
            fit: BoxFit.cover,
          ),
        ),
        Container(
          width: 120.0,
          height: 40.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(8.0),
            shape: BoxShape.rectangle,
          ),
          child: FlutterFlowCountController(
            decrementIconBuilder: (enabled) => Icon(
              Icons.remove_rounded,
              color: enabled
                  ? FlutterFlowTheme.of(context).secondaryText
                  : FlutterFlowTheme.of(context).alternate,
              size: 24.0,
            ),
            incrementIconBuilder: (enabled) => Icon(
              Icons.add_rounded,
              color: enabled
                  ? FlutterFlowTheme.of(context).primary
                  : FlutterFlowTheme.of(context).alternate,
              size: 24.0,
            ),
            countBuilder: (count) => Text(
              count.toString(),
              style: FlutterFlowTheme.of(context).titleLarge.override(
                    font: GoogleFonts.outfit(
                      fontWeight:
                          FlutterFlowTheme.of(context).titleLarge.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleLarge.fontStyle,
                    ),
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).titleLarge.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleLarge.fontStyle,
                  ),
            ),
            count: _model.countControllerValue ??= functions.cantidadInicial(
                FFAppState().carrito.toList(), widget.producto!.reference)!,
            updateCount: (count) async {
              safeSetState(() => _model.countControllerValue = count);
              _model.carritoActualizado = await actions.actualizarCarrito(
                FFAppState().carrito.toList(),
                widget.producto!.reference,
                widget.producto!.nombre,
                widget.producto!.precio,
                _model.countControllerValue!,
              );
              FFAppState().carrito =
                  _model.carritoActualizado!.toList().cast<ItemPedidoStruct>();
              FFAppState().totalCarrito =
                  functions.calcularTotal(_model.carritoActualizado!.toList());
              FFAppState().update(() {});

              safeSetState(() {});
            },
            stepSize: 1,
            minimum: 0,
            contentPadding:
                EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
          ),
        ),
      ],
    );
  }
}
