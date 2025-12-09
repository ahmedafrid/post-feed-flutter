import '/components/post_shimmer_card/post_shimmer_card_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'loader_model.dart';
export 'loader_model.dart';

class LoaderWidget extends StatefulWidget {
  const LoaderWidget({super.key});

  @override
  State<LoaderWidget> createState() => _LoaderWidgetState();
}

class _LoaderWidgetState extends State<LoaderWidget> {
  late LoaderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LoaderModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 6.0),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          wrapWithModel(
            model: _model.postShimmerCardModel1,
            updateCallback: () => safeSetState(() {}),
            child: PostShimmerCardWidget(),
          ),
          wrapWithModel(
            model: _model.postShimmerCardModel2,
            updateCallback: () => safeSetState(() {}),
            child: PostShimmerCardWidget(),
          ),
          wrapWithModel(
            model: _model.postShimmerCardModel3,
            updateCallback: () => safeSetState(() {}),
            child: PostShimmerCardWidget(),
          ),
          wrapWithModel(
            model: _model.postShimmerCardModel4,
            updateCallback: () => safeSetState(() {}),
            child: PostShimmerCardWidget(),
          ),
        ].divide(SizedBox(height: 12.0)),
      ),
    );
  }
}
