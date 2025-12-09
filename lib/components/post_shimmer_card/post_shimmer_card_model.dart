import '/components/shimmer/shimmer_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'post_shimmer_card_widget.dart' show PostShimmerCardWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PostShimmerCardModel extends FlutterFlowModel<PostShimmerCardWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for shimmer component.
  late ShimmerModel shimmerModel1;
  // Model for shimmer component.
  late ShimmerModel shimmerModel2;
  // Model for shimmer component.
  late ShimmerModel shimmerModel3;
  // Model for shimmer component.
  late ShimmerModel shimmerModel4;

  @override
  void initState(BuildContext context) {
    shimmerModel1 = createModel(context, () => ShimmerModel());
    shimmerModel2 = createModel(context, () => ShimmerModel());
    shimmerModel3 = createModel(context, () => ShimmerModel());
    shimmerModel4 = createModel(context, () => ShimmerModel());
  }

  @override
  void dispose() {
    shimmerModel1.dispose();
    shimmerModel2.dispose();
    shimmerModel3.dispose();
    shimmerModel4.dispose();
  }
}
