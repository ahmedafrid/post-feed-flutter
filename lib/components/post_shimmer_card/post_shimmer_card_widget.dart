import '/components/shimmer/shimmer_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'post_shimmer_card_model.dart';
export 'post_shimmer_card_model.dart';

class PostShimmerCardWidget extends StatefulWidget {
  const PostShimmerCardWidget({super.key});

  @override
  State<PostShimmerCardWidget> createState() => _PostShimmerCardWidgetState();
}

class _PostShimmerCardWidgetState extends State<PostShimmerCardWidget> {
  late PostShimmerCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PostShimmerCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        boxShadow: [
          BoxShadow(
            blurRadius: 3.0,
            color: Color(0x411D2429),
            offset: Offset(
              0.0,
              1.0,
            ),
          )
        ],
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).secondary,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
              child: wrapWithModel(
                model: _model.shimmerModel1,
                updateCallback: () => safeSetState(() {}),
                child: ShimmerWidget(
                  height: 200.0,
                  width: MediaQuery.sizeOf(context).width,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
              child: wrapWithModel(
                model: _model.shimmerModel2,
                updateCallback: () => safeSetState(() {}),
                child: ShimmerWidget(
                  height: 22.0,
                  width: MediaQuery.sizeOf(context).width * 0.3,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
              child: wrapWithModel(
                model: _model.shimmerModel3,
                updateCallback: () => safeSetState(() {}),
                child: ShimmerWidget(
                  height: 14.0,
                  width: MediaQuery.sizeOf(context).width * 0.7,
                ),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                wrapWithModel(
                  model: _model.shimmerModel4,
                  updateCallback: () => safeSetState(() {}),
                  child: ShimmerWidget(
                    height: 34.0,
                    width: MediaQuery.sizeOf(context).width * 0.3,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
