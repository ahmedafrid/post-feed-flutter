import '/components/post_shimmer_card/post_shimmer_card_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'loader_widget.dart' show LoaderWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LoaderModel extends FlutterFlowModel<LoaderWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for postShimmerCard component.
  late PostShimmerCardModel postShimmerCardModel1;
  // Model for postShimmerCard component.
  late PostShimmerCardModel postShimmerCardModel2;
  // Model for postShimmerCard component.
  late PostShimmerCardModel postShimmerCardModel3;
  // Model for postShimmerCard component.
  late PostShimmerCardModel postShimmerCardModel4;

  @override
  void initState(BuildContext context) {
    postShimmerCardModel1 = createModel(context, () => PostShimmerCardModel());
    postShimmerCardModel2 = createModel(context, () => PostShimmerCardModel());
    postShimmerCardModel3 = createModel(context, () => PostShimmerCardModel());
    postShimmerCardModel4 = createModel(context, () => PostShimmerCardModel());
  }

  @override
  void dispose() {
    postShimmerCardModel1.dispose();
    postShimmerCardModel2.dispose();
    postShimmerCardModel3.dispose();
    postShimmerCardModel4.dispose();
  }
}
